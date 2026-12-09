# -*- coding: utf-8 -*-
"""LexProof local web system (ADR-0039). UNTRUSTED driver: it calls the existing tools and shows what they say.

    python pipeline/web.py [--port 8765]

Then open http://127.0.0.1:8765. Only 127.0.0.1 is served. Work files go to eval/web/<id>/ (ignored by git).

Steps: upload a law (PDF with a text layer, .docx or .txt) -> extract text -> segment (`segment.segment`, generic
patterns) -> translate each article (paste the answer of an LLM chat, or ask a local model through Ollama) ->
`translate.check` -> Lean on the draft (`run.run`, result Evaluated, DRAFT). Nothing here writes into `LexProof/Laws/`.
"""
import argparse
import datetime
import email.parser
import email.policy
import hashlib
import html
import json
import os
import re
import shutil
import subprocess
import sys
import threading
import traceback
import urllib.parse
import uuid
import xml.etree.ElementTree as ET
import zipfile
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import segment as SEG       # noqa: E402
import translate as T       # noqa: E402
import run as RUN           # noqa: E402
import localmodel as LM     # noqa: E402

ROOT = T.ROOT
WORK = os.path.join(ROOT, "eval", "web")
REPO_DOCS = set(T.SEGMENTED)          # documents the repo itself owns: an upload may not take their doc_id
DOC_TYPES = {"law": "Luật", "decree": "Nghị định", "circular": "Thông tư", "decision": "Quyết định"}
MIN_LETTERS = 500                     # fewer letters than this in the extracted text: a scanned PDF, refused


# ------------------------------------------------------------------ text extraction

def find_pdftotext():
    p = shutil.which("pdftotext")
    if p:
        return p
    git = shutil.which("git")
    if git:   # Git for Windows ships pdftotext in mingw64/bin
        for c in (os.path.join(os.path.dirname(os.path.dirname(git)), "mingw64", "bin", "pdftotext.exe"),):
            if os.path.exists(c):
                return c
    return None


W = "{http://schemas.openxmlformats.org/wordprocessingml/2006/main}"


def docx_lines(data):
    """One line per paragraph of word/document.xml. Auto-numbering (w:numPr) is not rendered: reported to the caller."""
    with zipfile.ZipFile(_bytes_io(data)) as z:
        root = ET.fromstring(z.read("word/document.xml"))
    lines, autonum = [], 0
    for p in root.iter(W + "p"):
        if p.find(".//" + W + "numPr") is not None:
            autonum += 1
        parts = []
        for el in p.iter():
            if el.tag == W + "t" and el.text:
                parts.append(el.text)
            elif el.tag == W + "tab":
                parts.append("\t")
        lines.append("".join(parts))
    return lines, autonum


def _bytes_io(b):
    import io
    return io.BytesIO(b)


def extract(name, data, out_txt):
    """Writes the text to `out_txt`. Returns (kind, notes). Raises ValueError with a reason in Vietnamese."""
    ext = os.path.splitext(name.lower())[1]
    notes = []
    if ext == ".pdf":
        exe = find_pdftotext()
        if not exe:
            raise ValueError("không tìm thấy pdftotext (Xpdf/poppler) trên máy")
        src = out_txt + ".pdf.tmp"
        with open(src, "wb") as f:
            f.write(data)
        r = subprocess.run([exe, "-enc", "UTF-8", "-layout", src, out_txt], capture_output=True)
        os.remove(src)
        if r.returncode != 0:
            raise ValueError("pdftotext lỗi: %s" % r.stderr.decode("utf-8", "replace")[:300])
        kind = "pdf"
    elif ext == ".docx":
        lines, autonum = docx_lines(data)
        if autonum:
            notes.append("%d đoạn dùng đánh số tự động của Word: số khoản/điểm có thể bị mất khi trích" % autonum)
        # one paragraph per line, indented like a new paragraph in a `pdftotext -layout` file
        with open(out_txt, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(("    " + l.strip()) if l.strip() else "" for l in lines) + "\n")
        kind = "docx"
    elif ext == ".txt":
        text = data.decode("utf-8-sig")
        with open(out_txt, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(("    " + l.strip()) if l.strip() and not l.startswith((" ", "\t")) else l
                              for l in text.splitlines()) + "\n")
        kind = "txt"
    else:
        raise ValueError("chỉ nhận .pdf (có lớp chữ), .docx, .txt")
    text = open(out_txt, encoding="utf-8").read()
    letters = sum(ch.isalpha() for ch in text)
    if letters < MIN_LETTERS:
        raise ValueError("chỉ trích được %d chữ cái: có lẽ là PDF ảnh quét. Hệ thống không OCR (OCR tiếng Việt dễ sai dấu); "
                         "hãy tải bản có lớp chữ (Công báo) hoặc .docx" % letters)
    return kind, notes


# ------------------------------------------------------------------ documents

def slug_of(doc_id):
    s = re.sub(r"[^0-9A-Za-z]+", "-", doc_id).strip("-")
    return s or "van-ban"


def doc_dir(slug):
    return os.path.join(WORK, slug)


def rel(p):
    return os.path.relpath(p, ROOT).replace("\\", "/")


def load_meta(slug):
    with open(os.path.join(doc_dir(slug), "meta.json"), encoding="utf-8") as f:
        return json.load(f)


def save_json(path, obj):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        json.dump(obj, f, ensure_ascii=False, indent=1)
        f.write("\n")


def register(slug):
    """Make the uploaded document known to translate.py and run.py for this process."""
    m = load_meta(slug)
    T.SEGMENTED[m["doc_id"]] = rel(os.path.join(doc_dir(slug), "segmented.json"))
    RUN.DOC_FILES[m["doc_id"]] = {"title": m["title"], "extracted": rel(os.path.join(doc_dir(slug), "extracted.txt")),
                                  "stem": slug}
    return m


def all_docs():
    if not os.path.isdir(WORK):
        return []
    out = []
    for s in sorted(os.listdir(WORK)):
        if os.path.exists(os.path.join(doc_dir(s), "meta.json")):
            out.append(register(s))
    return out


def segment_doc(slug):
    d = doc_dir(slug)
    path = os.path.join(d, "extracted.txt")
    sha, lines = SEG.read_lines(path)
    doc = SEG.segment(lines, running=SEG.RUNNING_PAGE_GENERIC, closing_pat=SEG.CLOSING_GENERIC, chapterless=True, sections=True)
    seg = json.loads(SEG.to_json(doc, sha, len(lines), rel(path)))
    s2 = SEG.check_S2(doc, lines)
    s2.pop("running_page_pattern", None)
    s2["unclassified_text"] = [lines[i - 1].strip()[:120] for i in s2["unclassified"][:20]]
    checks = {"S1": check_S1_generic(doc), "S2": s2, "S3": SEG.check_S3(doc), "S5": SEG.check_S5(doc, lines)}
    save_json(os.path.join(d, "segmented.json"), seg)
    save_json(os.path.join(d, "segment-checks.json"), checks)
    return seg, checks


def check_S1_generic(doc):
    """S1 without the counts pinned for Luật 44: at least one article, articles numbered 1..n in file order, real
    chapters numbered 1..k."""
    chs = [c for c in doc["chapters"] if c["id"]]
    nums = [a["number"] for a in doc["articles"]]
    problems = []
    if not nums:
        problems.append("không tìm thấy điều nào («Điều N. …»)")
    elif nums != list(range(1, len(nums) + 1)):
        problems.append("điều không liên tục từ 1: %s" % nums[:60])
    if [c["number"] for c in chs] != list(range(1, len(chs) + 1)):
        problems.append("chương không liên tục: %s" % [c["id"] for c in chs])
    return {"ok": not problems, "chapters": len(chs), "articles": len(nums), "problems": problems}


def create_doc(form):
    f = form.get("file")
    if not f or not f["data"]:
        raise ValueError("chưa chọn tệp")
    doc_id = form.get("doc_id", "").strip()
    title = form.get("title", "").strip()
    doc_type = form.get("doc_type", "law")
    effective = form.get("effective", "").strip()
    if not doc_id or not title:
        raise ValueError("cần số hiệu (doc_id) và tên văn bản")
    if doc_id in REPO_DOCS:
        raise ValueError("số hiệu «%s» là văn bản repo đã có (đường dẫn đã duyệt); dùng số hiệu khác cho bản thử" % doc_id)
    if doc_type not in DOC_TYPES:
        raise ValueError("loại văn bản không hợp lệ")
    if not re.match(r"^\d{4}-\d{2}-\d{2}$", effective):
        raise ValueError("ngày hiệu lực phải có dạng YYYY-MM-DD")
    slug = slug_of(doc_id)
    d = doc_dir(slug)
    if os.path.exists(d):
        raise ValueError("đã có văn bản cùng số hiệu (%s); xóa thư mục %s nếu muốn tải lại" % (doc_id, rel(d)))
    os.makedirs(os.path.join(d, "translations"))
    try:
        ext = os.path.splitext(f["filename"].lower())[1]
        with open(os.path.join(d, "source" + ext), "wb") as out:
            out.write(f["data"])
        kind, notes = extract(f["filename"], f["data"], os.path.join(d, "extracted.txt"))
        meta = {"doc_id": doc_id, "title": title, "doc_type": doc_type, "effective": effective, "slug": slug,
                "source_name": f["filename"], "source_sha256": hashlib.sha256(f["data"]).hexdigest(), "kind": kind,
                "notes": notes, "created": datetime.datetime.now().isoformat(timespec="seconds")}
        save_json(os.path.join(d, "meta.json"), meta)
        segment_doc(slug)
        register(slug)
    except Exception:
        shutil.rmtree(d, ignore_errors=True)
        raise
    return slug


def translation_path(slug, n):
    return os.path.join(doc_dir(slug), "translations", "article%d.json" % n)


def log_event(slug, ev):
    ev = dict(ev, at=datetime.datetime.now().isoformat(timespec="seconds"))
    with open(os.path.join(doc_dir(slug), "log.jsonl"), "a", encoding="utf-8", newline="\n") as f:
        f.write(json.dumps(ev, ensure_ascii=False) + "\n")


def save_translation(slug, n, text, origin):
    """Parse, fix the fields the web form owns, check. Returns (findings, path or None)."""
    meta = load_meta(slug)
    text = text.strip()
    m = re.search(r"\{.*\}", text, re.S)          # tolerate ``` fences or a sentence around the JSON
    try:
        data = json.loads(m.group(0) if m else text)
    except ValueError as e:
        log_event(slug, {"article": n, "origin": origin, "event": "invalid-json"})
        return ["không đọc được JSON: %s" % e], None
    if not isinstance(data, dict):
        return ["JSON phải là một đối tượng"], None
    findings = []
    for k, v in (("doc_id", meta["doc_id"]), ("article", n), ("doc_type", meta["doc_type"]), ("effective", meta["effective"])):
        if data.get(k) != v:
            findings.append("«%s» là %r, phải là %r" % (k, data.get(k), v))
    if not findings:
        try:
            findings = T.check(data)
        except (AttributeError, KeyError, TypeError) as e:
            findings = ["tệp không đúng lược đồ: %r" % e]
    raw = json.dumps(data, ensure_ascii=False, indent=1) + "\n"
    sha = hashlib.sha256(raw.encode("utf-8")).hexdigest()
    p = translation_path(slug, n)
    with open(p, "w", encoding="utf-8", newline="\n") as f:
        f.write(raw)
    save_json(p + ".status", {"findings": findings, "origin": origin, "sha256": sha})
    log_event(slug, {"article": n, "origin": origin, "event": "saved", "sha256": sha, "findings": len(findings)})
    return findings, p


def article_status(slug, n):
    p = translation_path(slug, n)
    if not os.path.exists(p + ".status"):
        return None
    with open(p + ".status", encoding="utf-8") as f:
        return json.load(f)


# ------------------------------------------------------------------ background jobs

JOBS = {}
JOBS_LOCK = threading.Lock()


def start_job(label, fn):
    jid = uuid.uuid4().hex[:10]
    with JOBS_LOCK:
        JOBS[jid] = {"label": label, "status": "running", "result": None, "error": None,
                     "started": datetime.datetime.now().isoformat(timespec="seconds")}

    def work():
        try:
            res = fn()
            with JOBS_LOCK:
                JOBS[jid].update(status="done", result=res)
        except Exception as e:   # noqa: BLE001 - shown to the user, never swallowed
            with JOBS_LOCK:
                JOBS[jid].update(status="failed", error="%s\n%s" % (e, traceback.format_exc()[-2000:]))
    threading.Thread(target=work, daemon=True).start()
    return jid


def run_lean_job(slug):
    meta = load_meta(slug)
    files = [translation_path(slug, a["number"]) for a in load_seg(slug)["articles"]
             if (article_status(slug, a["number"]) or {}).get("findings") == []]
    if not files:
        raise ValueError("chưa có bản dịch nào qua kiểm tra")
    out = os.path.join(doc_dir(slug), "runs")
    rep, text, head = RUN.run(meta["doc_id"], files, out)
    log_event(slug, {"event": "lean", "report": rel(rep), "headline": head, "articles": len(files)})
    return {"report": rel(rep), "headline": head}


def model_job(slug, n, model):
    answer = LM.generate(model, prompt_for(slug, n))
    findings, _ = save_translation(slug, n, answer, "ollama:" + model)
    return {"findings": findings}


def prompt_for(slug, n):
    """The prompt of `translate.make_prompt`, with the document type and effective date of the upload form."""
    m = load_meta(slug)
    p = T.make_prompt(load_seg(slug), n, title=m["title"], doc_id=m["doc_id"])
    return p.replace('"doc_type": "law", "effective": "YYYY-MM-DD"',
                     '"doc_type": "%s", "effective": "%s"' % (m["doc_type"], m["effective"]))


def load_seg(slug):
    with open(os.path.join(doc_dir(slug), "segmented.json"), encoding="utf-8") as f:
        return json.load(f)


# ------------------------------------------------------------------ HTML

CSS = """body{font-family:system-ui,Segoe UI,sans-serif;max-width:1100px;margin:24px auto;padding:0 16px;color:#1d1d1f;line-height:1.5}
h1{font-size:1.5em}h2{font-size:1.2em;margin-top:1.6em}a{color:#0b57d0}
table{border-collapse:collapse;width:100%;margin:8px 0}td,th{border:1px solid #d0d0d0;padding:4px 8px;text-align:left;vertical-align:top}
th{background:#f3f3f3}.ok{color:#137333}.bad{color:#b3261e}.warn{color:#a05a00}.muted{color:#666}
.banner{background:#fff4e5;border:1px solid #f0c36d;padding:8px 12px;margin:12px 0}
pre,textarea{font-family:Consolas,monospace;font-size:13px}pre{background:#f7f7f7;padding:8px;overflow:auto;white-space:pre-wrap}
textarea{width:100%;box-sizing:border-box}form.inline{display:inline}button{padding:4px 12px}
.law{background:#fafafa;border-left:3px solid #999;padding:6px 12px;white-space:pre-wrap}"""

E = html.escape


def page(title, body, refresh=None):
    head = '<meta http-equiv="refresh" content="%d">' % refresh if refresh else ""
    return ("<!DOCTYPE html><html lang=vi><head><meta charset=utf-8>%s<title>%s</title><style>%s</style></head><body>"
            '<p class=muted><a href="/">LexProof</a> · hệ thống thử trên máy · mọi kết quả trước khi duyệt là BẢN NHÁP</p>%s'
            "</body></html>") % (head, E(title), CSS, body)


def md_to_html(md):
    """Small Markdown subset (headings, tables, lists, block quotes, code spans) for the reports run.py writes."""
    out, table, lst = [], [], False

    def inline(s):
        s = E(s)
        s = re.sub(r"`([^`]+)`", r"<code>\1</code>", s)
        return re.sub(r"\*\*([^*]+)\*\*", r"<b>\1</b>", s)

    def flush():
        nonlocal table, lst
        if table:
            rows = [r for r in table if not re.match(r"^\|[\s\-:|]+\|$", r)]
            out.append("<table>" + "".join("<tr>" + "".join("<td>%s</td>" % inline(c.strip()) for c in r.strip().strip("|").split("|"))
                                            + "</tr>" for r in rows) + "</table>")
            table = []
        if lst:
            out.append("</ul>")
            lst = False
    for line in md.splitlines():
        if line.startswith("|"):
            table.append(line)
            continue
        if re.match(r"^\s*[-*] ", line):
            if table:
                flush()
            if not lst:
                out.append("<ul>")
                lst = True
            out.append("<li>%s</li>" % inline(re.sub(r"^\s*[-*] ", "", line)))
            continue
        flush()
        m = re.match(r"^(#{1,4}) (.*)$", line)
        if m:
            out.append("<h%d>%s</h%d>" % (len(m.group(1)) + 1, inline(m.group(2)), len(m.group(1)) + 1))
        elif line.startswith(">"):
            out.append('<div class=banner>%s</div>' % inline(line.lstrip("> ").lstrip("#").strip()))
        elif line.startswith("```"):
            continue
        elif line.strip():
            out.append("<p>%s</p>" % inline(line))
    flush()
    return "\n".join(out)


def home_page(msg=""):
    rows = "".join('<tr><td><a href="/d/%s">%s</a></td><td>%s</td><td>%s</td><td>%s</td></tr>'
                   % (E(m["slug"]), E(m["doc_id"]), E(m["title"]), E(DOC_TYPES.get(m["doc_type"], m["doc_type"])), E(m["created"]))
                   for m in all_docs())
    lm = LM.status()
    body = "<h1>LexProof: kiểm tra nhất quán trong một văn bản luật</h1>%s" % msg
    body += ("<h2>Văn bản đã tải</h2><table><tr><th>Số hiệu</th><th>Tên</th><th>Loại</th><th>Tải lúc</th></tr>%s</table>"
             % (rows or '<tr><td colspan=4 class=muted>chưa có</td></tr>'))
    body += """<h2>Tải văn bản mới</h2>
<form method=post action=/upload enctype=multipart/form-data>
<p>Tệp: <input type=file name=file accept=".pdf,.docx,.txt" required> <span class=muted>PDF có lớp chữ (bản Công báo), .docx hoặc .txt; PDF ảnh quét bị từ chối</span></p>
<p>Số hiệu: <input name=doc_id placeholder="ví dụ 52/2014/QH13" required>
 Loại: <select name=doc_type>%s</select>
 Ngày hiệu lực: <input name=effective placeholder="YYYY-MM-DD" required></p>
<p>Tên văn bản: <input name=title size=70 placeholder="ví dụ Luật Hôn nhân và gia đình" required></p>
<p><button>Tải lên và tách điều khoản</button></p></form>""" % "".join('<option value=%s>%s</option>' % (k, v) for k, v in DOC_TYPES.items())
    body += "<h2>Model dịch chạy trên máy</h2><p>%s</p>" % E(lm)
    return page("LexProof", body)


def doc_page(slug):
    m = register(slug)
    seg = load_seg(slug)
    with open(os.path.join(doc_dir(slug), "segment-checks.json"), encoding="utf-8") as f:
        checks = json.load(f)
    body = "<h1>%s %s</h1>" % (E(m["doc_id"]), E(m["title"]))
    body += "<p class=muted>Tệp gốc %s (sha256 %s…), trích bằng %s, tải %s</p>" % (E(m["source_name"]), m["source_sha256"][:16], m["kind"], m["created"])
    for n in m.get("notes", []):
        body += "<p class=warn>Lưu ý: %s</p>" % E(n)
    ck = " · ".join('<span class=%s>%s %s</span>' % ("ok" if v["ok"] else "bad", k, "đạt" if v["ok"] else "KHÔNG ĐẠT")
                    for k, v in checks.items())
    body += "<p>Tách điều khoản: %d chương, %d điều. Kiểm tách: %s</p>" % (
        len([c for c in seg["chapters"] if c["id"]]), len(seg["articles"]), ck)
    bad = {k: v for k, v in checks.items() if not v["ok"]}
    if bad:
        body += "<details><summary>Chi tiết kiểm tách chưa đạt</summary><pre>%s</pre></details>" % E(json.dumps(bad, ensure_ascii=False, indent=1)[:6000])
    rows = []
    ok_count = 0
    for a in seg["articles"]:
        st = article_status(slug, a["number"])
        if st is None:
            s = '<span class=muted>chưa dịch</span>'
        elif st["findings"]:
            s = '<span class=bad>bị từ chối (%d lỗi)</span>' % len(st["findings"])
        else:
            ok_count += 1
            s = '<span class=ok>qua kiểm tra</span> <span class=muted>(%s)</span>' % E(st["origin"])
        ncl = len(a["clauses"])
        rows.append('<tr><td><a href="/d/%s/a/%d">%s</a></td><td>%s</td><td>%d</td><td>%s</td></tr>'
                    % (slug, a["number"], E(a["id"]), E(a["title"]), ncl, s))
    body += "<h2>Các điều</h2><table><tr><th>Điều</th><th>Tên</th><th>Khoản</th><th>Bản dịch</th></tr>%s</table>" % "".join(rows)
    body += ('<h2>Kiểm bằng Lean</h2><p>%d điều qua kiểm tra. <form class=inline method=post action="/d/%s/lean">'
             '<button %s>Chạy Lean trên các điều đã qua kiểm tra</button></form></p>') % (ok_count, slug, "" if ok_count else "disabled")
    runs = os.path.join(doc_dir(slug), "runs")
    if os.path.isdir(runs):
        reps = sorted(f for f in os.listdir(runs) if f.endswith(".md"))
        if reps:
            body += "<p>Báo cáo: %s</p>" % " · ".join('<a href="/d/%s/report/%s">%s</a>' % (slug, E(r), E(r)) for r in reps)
    return page(m["title"], body)


def article_page(slug, n, msg=""):
    m = register(slug)
    seg = load_seg(slug)
    art = next((a for a in seg["articles"] if a["number"] == n), None)
    if art is None:
        return None
    body = '<p><a href="/d/%s">← %s</a></p><h1>%s. %s</h1>%s' % (slug, E(m["doc_id"]), E(art["id"]), E(art["title"]), msg)
    text = []
    if art["lead_in"]:
        text.append(art["lead_in"]["text"])
    for c in art["clauses"]:
        text.append(c["text"])
        text += [p["text"] for p in c["points"]]
    body += '<h2>Chữ của điều (sau khi tách)</h2><div class=law>%s</div>' % E("\n".join(T.norm_ws(t) for t in text))
    st = article_status(slug, n)
    if st is not None:
        body += "<h2>Bản dịch hiện tại</h2><p>Nguồn: %s · sha256 %s…</p>" % (E(st["origin"]), st["sha256"][:16])
        if st["findings"]:
            body += "<p class=bad>Bị từ chối: %d lỗi. Bản dịch này sẽ không được dùng.</p><ul>%s</ul>" % (
                len(st["findings"]), "".join("<li>%s</li>" % E(f) for f in st["findings"]))
        else:
            body += "<p class=ok>Qua kiểm tra cấu trúc (không có nghĩa là đúng luật; còn chờ người duyệt).</p>"
        with open(translation_path(slug, n), encoding="utf-8") as f:
            body += "<details><summary>Xem JSON</summary><pre>%s</pre></details>" % E(f.read())
    prompt = prompt_for(slug, n)
    body += ("<h2>Cách 1: dán tay</h2><p>Chép câu lệnh dưới đây vào một cửa sổ chat LLM mới, rồi dán nguyên câu trả lời vào ô thứ hai.</p>"
             '<textarea rows=10 readonly onclick="this.select()">%s</textarea>'
             '<form method=post action="/d/%s/a/%d/paste"><textarea name=answer rows=12 placeholder="Dán câu trả lời JSON vào đây" required></textarea>'
             '<p>Model đã dùng: <input name=origin placeholder="ví dụ Claude, ChatGPT" required> <button>Lưu và kiểm tra</button></p></form>') % (E(prompt), slug, n)
    models = LM.models()
    if models:
        opts = "".join("<option>%s</option>" % E(x) for x in models)
        body += ('<h2>Cách 2: model chạy trên máy (Ollama)</h2><form method=post action="/d/%s/a/%d/model">'
                 '<select name=model>%s</select> <button>Dịch điều này</button></form>'
                 '<p class=muted>Chạy trên GPU của máy, mất từ vài chục giây tới vài phút.</p>') % (slug, n, opts)
    else:
        body += "<h2>Cách 2: model chạy trên máy</h2><p class=muted>%s</p>" % E(LM.status())
    return page(art["id"], body)


def job_page(jid, back):
    with JOBS_LOCK:
        j = dict(JOBS.get(jid) or {})
    if not j:
        return page("Không có việc", "<p>Không có việc này (máy chủ đã khởi động lại?). <a href='%s'>Quay lại</a></p>" % E(back))
    if j["status"] == "running":
        return page("Đang chạy", "<h1>Đang chạy: %s</h1><p>Bắt đầu %s. Trang tự tải lại mỗi 3 giây.</p>" % (E(j["label"]), j["started"]), refresh=3)
    if j["status"] == "failed":
        return page("Lỗi", "<h1 class=bad>Lỗi: %s</h1><pre>%s</pre><p><a href='%s'>Quay lại</a></p>" % (E(j["label"]), E(j["error"]), E(back)))
    return None


# ------------------------------------------------------------------ HTTP

def parse_multipart(ctype, body):
    msg = email.parser.BytesParser(policy=email.policy.default).parsebytes(
        b"Content-Type: " + ctype.encode("latin-1") + b"\r\nMIME-Version: 1.0\r\n\r\n" + body)
    form = {}
    for part in msg.iter_parts():
        name = part.get_param("name", header="content-disposition")
        fn = part.get_filename()
        data = part.get_payload(decode=True) or b""
        form[name] = {"filename": fn, "data": data} if fn is not None else data.decode("utf-8")
    return form


class Handler(BaseHTTPRequestHandler):
    def send_html(self, text, code=200):
        b = text.encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def redirect(self, to):
        self.send_response(303)
        self.send_header("Location", to)
        self.end_headers()

    def form(self):
        n = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(n)
        ctype = self.headers.get("Content-Type", "")
        if ctype.startswith("multipart/form-data"):
            return parse_multipart(ctype, body)
        return {k: v[0] for k, v in urllib.parse.parse_qs(body.decode("utf-8")).items()}

    def log_message(self, fmt, *args):   # keep the console quiet
        pass

    def do_GET(self):
        try:
            self.route_get(urllib.parse.urlparse(self.path))
        except Exception as e:   # noqa: BLE001
            self.send_html(page("Lỗi", "<pre class=bad>%s</pre>" % E(traceback.format_exc())), 500)

    def do_POST(self):
        try:
            self.route_post(urllib.parse.urlparse(self.path).path)
        except Exception:   # noqa: BLE001
            self.send_html(page("Lỗi", "<pre class=bad>%s</pre>" % E(traceback.format_exc())), 500)

    def route_get(self, u):
        p, q = u.path, urllib.parse.parse_qs(u.query)
        if p == "/":
            return self.send_html(home_page())
        m = re.match(r"^/d/([\w-]+)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            return self.send_html(doc_page(m.group(1)))
        m = re.match(r"^/d/([\w-]+)/a/(\d+)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug, n = m.group(1), int(m.group(2))
            if "job" in q:
                jp = job_page(q["job"][0], "/d/%s/a/%d" % (slug, n))
                if jp:
                    return self.send_html(jp)
            r = article_page(slug, n)
            return self.send_html(r) if r else self.send_html(page("Không có", "<p>Không có điều này</p>"), 404)
        m = re.match(r"^/d/([\w-]+)/lean$", p)
        if m and "job" in q:
            slug = m.group(1)
            jp = job_page(q["job"][0], "/d/%s" % slug)
            if jp:
                return self.send_html(jp)
            with JOBS_LOCK:
                res = JOBS[q["job"][0]]["result"]
            return self.redirect("/d/%s/report/%s" % (slug, os.path.basename(res["report"])))
        m = re.match(r"^/d/([\w-]+)/report/([\w.-]+\.md)$", p)
        if m:
            path = os.path.join(doc_dir(m.group(1)), "runs", m.group(2))
            if os.path.exists(path):
                with open(path, encoding="utf-8") as f:
                    md = f.read()
                return self.send_html(page(m.group(2), '<p><a href="/d/%s">← quay lại văn bản</a></p>%s' % (m.group(1), md_to_html(md))))
        self.send_html(page("Không có", "<p>Không có trang này. <a href='/'>Trang chủ</a></p>"), 404)

    def route_post(self, p):
        if p == "/upload":
            try:
                slug = create_doc(self.form())
            except ValueError as e:
                return self.send_html(home_page('<p class=bad>Không nhận tệp: %s</p>' % E(str(e))), 400)
            return self.redirect("/d/%s" % slug)
        m = re.match(r"^/d/([\w-]+)/a/(\d+)/(paste|model)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug, n, how = m.group(1), int(m.group(2)), m.group(3)
            f = self.form()
            if how == "paste":
                save_translation(slug, n, f.get("answer", ""), "dán tay: " + f.get("origin", "?").strip())
                return self.redirect("/d/%s/a/%d" % (slug, n))
            jid = start_job("dịch Điều %d bằng %s" % (n, f.get("model")), lambda: model_job(slug, n, f.get("model")))
            return self.redirect("/d/%s/a/%d?job=%s" % (slug, n, jid))
        m = re.match(r"^/d/([\w-]+)/lean$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug = m.group(1)
            jid = start_job("Lean trên bản nháp %s" % slug, lambda: run_lean_job(slug))
            return self.redirect("/d/%s/lean?job=%s" % (slug, jid))
        self.send_html(page("Không có", "<p>Không có trang này</p>"), 404)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--port", type=int, default=8765)
    a = ap.parse_args(argv)
    sys.stdout.reconfigure(encoding="utf-8")
    os.makedirs(WORK, exist_ok=True)
    srv = ThreadingHTTPServer(("127.0.0.1", a.port), Handler)
    print("LexProof web: http://127.0.0.1:%d (Ctrl+C để dừng)" % a.port)
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
