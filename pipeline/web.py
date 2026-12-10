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
import outschema as OS      # noqa: E402
import promote as P         # noqa: E402
import ask as ASK           # noqa: E402
import readout as RO        # noqa: E402
import askwords as AW       # noqa: E402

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


def answer_findings(meta, n, text):
    """(data or None, findings) of an answer: the JSON read leniently, the fields the web form owns, then `check`.
    The same list is shown to the reviewer and fed back to the model in the repair loop."""
    text = text.strip()
    m = re.search(r"\{.*\}", text, re.S)          # tolerate ``` fences or a sentence around the JSON
    try:
        data = json.loads(m.group(0) if m else text)
    except ValueError as e:
        return None, ["không đọc được JSON (có thể bị cắt): %s" % e]
    if not isinstance(data, dict):
        return None, ["JSON phải là một đối tượng"]
    findings = []
    for k, v in (("doc_id", meta["doc_id"]), ("article", n), ("doc_type", meta["doc_type"]), ("effective", meta["effective"])):
        if data.get(k) != v:
            findings.append("«%s» là %r, phải là %r" % (k, data.get(k), v))
    if not findings:
        try:
            findings = T.check(data)
        except (AttributeError, KeyError, TypeError) as e:
            findings = ["tệp không đúng lược đồ: %r" % e]
    return data, findings


def save_translation(slug, n, text, origin):
    """Parse, fix the fields the web form owns, check. Returns (findings, path or None)."""
    data, findings = answer_findings(load_meta(slug), n, text)
    if data is None:
        log_event(slug, {"article": n, "origin": origin, "event": "invalid-json"})
        return findings, None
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


MODEL_REPAIR_ROUNDS = 2   # run 4 (eval/localmodel/README.md): no answer improved after the 2nd round


def model_job(slug, n, model):
    """Local model with the setting of run 4: JSON Schema v3 (constrained decoding), thinking off, and the repair loop
    that shows the model the findings of `answer_findings`. The answer is still a draft for review (ADR-0039)."""
    meta = load_meta(slug)
    fmt = OS.schema(load_seg(slug), n, meta["doc_id"], meta["doc_type"])
    answer, history = LM.translate_with_repair(model, prompt_for(slug, n), lambda a: answer_findings(meta, n, a)[1],
                                               rounds=MODEL_REPAIR_ROUNDS, think=False, fmt=fmt)
    log_event(slug, {"article": n, "event": "model-rounds", "model": model,
                     "findings_per_round": [len(fs) for _, fs in history]})
    findings, _ = save_translation(slug, n, answer, "ollama:%s+schema-v3+repair%d" % (model, MODEL_REPAIR_ROUNDS))
    return {"findings": findings, "rounds": len(history)}


def prompt_for(slug, n):
    """The prompt of `translate.make_prompt`, with the document type and effective date of the upload form."""
    m = load_meta(slug)
    p = T.make_prompt(load_seg(slug), n, title=m["title"], doc_id=m["doc_id"])
    return p.replace('"doc_type": "law", "effective": "YYYY-MM-DD"',
                     '"doc_type": "%s", "effective": "%s"' % (m["doc_type"], m["effective"]))


def load_seg(slug):
    with open(os.path.join(doc_dir(slug), "segmented.json"), encoding="utf-8") as f:
        return json.load(f)


# ------------------------------------------------------------------ review (ADR-0039 part iii)

def review_path(slug, n):
    return os.path.join(doc_dir(slug), "review", "article%d.md" % n)


def fill_sheet(sheet, data, form):
    """The sheet of `promote.make_sheet` with the boxes ticked from the web form. Rows the form left open stay open, so
    `promote.sheet_problems` reports them."""
    lines = sheet.split("\n")
    for i, line in enumerate(lines):
        m = re.match(r"^\| ([NAX]):(.+?) \|", line)
        if line.startswith("Người duyệt:"):
            lines[i] = "Người duyệt: " + P.esc(form.get("reviewer", "").strip())
        elif line.startswith("Ngày duyệt (YYYY-MM-DD):"):
            lines[i] = "Ngày duyệt (YYYY-MM-DD): " + form.get("date", "").strip()
        elif m:
            kind, key = m.group(1), m.group(2).replace("\\|", "|")
            choice = form.get("%s:%s" % (kind, key))
            reason = P.esc(form.get("why:%s:%s" % (kind, key), "").strip())
            if kind == "N" and choice in ("0", "1"):
                ticks = "☒ Chấp nhận<br>☐ Bác" if choice == "0" else "☐ Chấp nhận<br>☒ Bác"
                lines[i] = line.replace("☐ Chấp nhận<br>☐ Bác |  |", "%s | %s |" % (ticks, reason if choice == "1" else ""))
            elif kind == "A" and choice in ("0", "1"):
                lines[i] = line.replace("☐ Chấp nhận<br>☐ Bác |", ("☒ Chấp nhận<br>☐ Bác |" if choice == "0" else "☐ Chấp nhận<br>☒ Bác |"))
            elif kind == "X" and choice in ("0", "1"):
                lines[i] = line.replace("☐ Đồng ý để ngoài<br>☐ Không đồng ý |",
                                        ("☒ Đồng ý để ngoài<br>☐ Không đồng ý |" if choice == "0" else "☐ Đồng ý để ngoài<br>☒ Không đồng ý |"))
    return "\n".join(lines)


def save_review(slug, n, form):
    """Writes the filled sheet; returns the problems `promote.sheet_problems` finds (empty: ready to promote)."""
    tr = translation_path(slug, n)
    with open(tr, encoding="utf-8") as f:
        data = json.load(f)
    text = fill_sheet(P.make_sheet(tr, data), data, form)
    rp = review_path(slug, n)
    os.makedirs(os.path.dirname(rp), exist_ok=True)
    with open(rp, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    problems, dec = P.sheet_problems(data, tr, P.parse_sheet(text))
    st = article_status(slug, n) or {}
    save_json(rp + ".status", {"problems": problems, "sha256": P.sha_lf(rp)})
    # every decision is kept: the data for a later fine-tune and for «acceptance rate by translation source»
    log_event(slug, {"article": n, "event": "review", "origin": st.get("origin"), "translation_sha256": st.get("sha256"),
                     "reviewer": form.get("reviewer", "").strip(), "accepted": [i for i, _ in dec["accepted"]],
                     "rejected": dec["rejected"], "problems": len(problems)})
    return problems


def review_status(slug, n):
    rp = review_path(slug, n)
    if not os.path.exists(rp + ".status"):
        return None
    with open(rp + ".status", encoding="utf-8") as f:
        st = json.load(f)
    # a sheet about an older translation is void (sha256 check of promote.py)
    return st if os.path.exists(translation_path(slug, n)) else None


def module_name(slug):
    return "Web" + "".join(x[:1].upper() + x[1:].lower() for x in slug.split("-") if x)


def promote_job(slug):
    seg = load_seg(slug)
    pairs = [(translation_path(slug, a["number"]), review_path(slug, a["number"])) for a in seg["articles"]
             if (review_status(slug, a["number"]) or {}).get("problems") == []]
    if not pairs:
        raise ValueError("chưa có phiếu duyệt nào hoàn chỉnh")
    name = module_name(slug)
    try:
        target, _ = P.promote(name, pairs)
    except SystemExit as e:
        raise ValueError(str(e))
    tmp = os.path.join(doc_dir(slug), "runs", "_report_%s.lean" % name)
    os.makedirs(os.path.dirname(tmp), exist_ok=True)
    with open(tmp, "w", encoding="utf-8", newline="\n") as f:
        f.write("import LexProof.Laws.%s\n#eval LexProof.Laws.%s.report.forM IO.println\n" % (name, name))
    r = subprocess.run(["lake", "env", "lean", tmp], cwd=ROOT, capture_output=True, text=True, encoding="utf-8")
    out = os.path.join(doc_dir(slug), "runs", "da-duyet-%s.txt" % datetime.date.today().isoformat())
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write(r.stdout + r.stderr)
    log_event(slug, {"event": "promote", "module": rel(target), "articles": len(pairs)})
    return {"module": rel(target), "report": rel(out), "articles": len(pairs)}


# ------------------------------------------------------------------ HTML

CSS = """body{font-family:system-ui,Segoe UI,sans-serif;max-width:1100px;margin:24px auto;padding:0 16px;color:#1d1d1f;line-height:1.5}
h1{font-size:1.5em}h2{font-size:1.2em;margin-top:1.6em}a{color:#0b57d0}
table{border-collapse:collapse;width:100%;margin:8px 0}td,th{border:1px solid #d0d0d0;padding:4px 8px;text-align:left;vertical-align:top}
th{background:#f3f3f3}.ok{color:#137333}.bad{color:#b3261e}.warn{color:#a05a00}.muted{color:#666}
.banner{background:#fff4e5;border:1px solid #f0c36d;padding:8px 12px;margin:12px 0}
pre,textarea{font-family:Consolas,monospace;font-size:13px}pre{background:#f7f7f7;padding:8px;overflow:auto;white-space:pre-wrap}
textarea{width:100%;box-sizing:border-box}form.inline{display:inline}button{padding:4px 12px}
.law{background:#fafafa;border-left:3px solid #999;padding:6px 12px;white-space:pre-wrap}
.box{background:#f4f8ff;border:1px solid #a8c7fa;padding:4px 14px}"""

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
    body += ('<p><a href="/read"><b>Đọc kết quả</b></a> của các văn bản đã duyệt (kernel đã kiểm gì, từng điều nói gì) · '
             '<a href="/ask"><b>Hỏi một tình huống</b></a>: cấm, bắt buộc hay được phép?</p>')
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
    ok_count = reviewed = 0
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
        rv = review_status(slug, a["number"]) if st and not st["findings"] else None
        if st is None or st["findings"]:
            r = ""
        elif rv is None:
            r = '<a href="/d/%s/r/%d">duyệt</a>' % (slug, a["number"])
        elif rv["problems"]:
            r = '<a href="/d/%s/r/%d" class=warn>phiếu chưa xong (%d)</a>' % (slug, a["number"], len(rv["problems"]))
        else:
            reviewed += 1
            r = '<a href="/d/%s/r/%d" class=ok>đã duyệt</a>' % (slug, a["number"])
        rows.append('<tr><td><a href="/d/%s/a/%d">%s</a></td><td>%s</td><td>%d</td><td>%s</td><td>%s</td></tr>'
                    % (slug, a["number"], E(a["id"]), E(a["title"]), ncl, s, r))
    body += ("<h2>Các điều</h2><table><tr><th>Điều</th><th>Tên</th><th>Khoản</th><th>Bản dịch</th><th>Duyệt</th></tr>%s</table>"
             % "".join(rows))
    body += ('<h2>Kiểm bằng Lean</h2><p>%d điều qua kiểm tra. <form class=inline method=post action="/d/%s/lean">'
             '<button %s>Chạy Lean trên các điều đã qua kiểm tra</button></form></p>') % (ok_count, slug, "" if ok_count else "disabled")
    name = module_name(slug)
    if os.path.exists(os.path.join(P.LAWS, name + ".lean")):
        body += "<h2>Đã vào thư viện</h2><p class=ok>Module <code>LexProof/Laws/%s.lean</code>: kernel đã kiểm khi build.</p>" % E(name)
    else:
        body += ('<h2>Đưa vào thư viện</h2><p>%d điều có phiếu duyệt hoàn chỉnh. Bước này ghi <code>LexProof/Laws/%s.lean</code>, '
                 'thêm import, chạy <code>lake build</code> (kernel kiểm định lý; vài phút); lỗi thì hoàn tác. Commit là việc của bạn.</p>'
                 '<form method=post action="/d/%s/promote"><button %s>Đưa các điều đã duyệt vào thư viện</button></form>') % (
            reviewed, E(name), slug, "" if reviewed else "disabled")
    runs = os.path.join(doc_dir(slug), "runs")
    if os.path.isdir(runs):
        reps = sorted(f for f in os.listdir(runs) if f.endswith(".md") or f.startswith("da-duyet-"))
        if reps:
            body += "<h2>Báo cáo</h2><p>%s</p>" % " · ".join('<a href="/d/%s/report/%s">%s</a>' % (slug, E(r), E(r)) for r in reps)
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
                 '<p class=muted>Lược đồ JSON v3 và tối đa %d vòng sửa theo phát hiện của bộ kiểm (cách của lần đo 4). '
                 'Trên máy GPU 6 GB mất từ 2 tới 40 phút mỗi điều. Kết quả chỉ là bản nháp: phải duyệt từng norm.</p>'
                 ) % (slug, n, opts, MODEL_REPAIR_ROUNDS)
    else:
        body += "<h2>Cách 2: model chạy trên máy</h2><p class=muted>%s</p>" % E(LM.status())
    return page(art["id"], body)


def unit_text(seg, ref):
    try:
        r = T.parse_ref(ref)
        return T.norm_ws(T.unit_text(seg, r) or "") if r else ""
    except Exception:   # noqa: BLE001 - a reference the segmenter does not know: shown as missing
        return ""


def review_page(slug, n, msg=""):
    m = register(slug)
    st = article_status(slug, n)
    if st is None or st["findings"]:
        return page("Chưa duyệt được", '<p>Điều %d chưa có bản dịch qua kiểm tra. <a href="/d/%s/a/%d">Quay lại</a></p>' % (n, slug, n))
    with open(translation_path(slug, n), encoding="utf-8") as f:
        data = json.load(f)
    seg = load_seg(slug)
    rv = review_status(slug, n)
    body = '<p><a href="/d/%s">← %s</a></p><h1>Duyệt Điều %d</h1>%s' % (slug, E(m["doc_id"]), n, msg)
    body += ("<p>Bản dịch do <b>%s</b> làm (sha256 %s…). Đọc từng norm cạnh chữ của luật. Bác thì phải ghi lý do: norm bị bác "
             "được ghi là «không mã hóa» kèm lý do. Bác một giả định hay một khoản để ngoài thì bản dịch phải làm lại.</p>") % (
        E(st["origin"]), st["sha256"][:16])
    if rv and rv["problems"]:
        body += "<div class=banner>Phiếu lần trước chưa xong:<ul>%s</ul></div>" % "".join("<li>%s</li>" % E(x) for x in rv["problems"])
    elif rv:
        body += "<p class=ok>Phiếu đã hoàn chỉnh. Gửi lại sẽ thay phiếu cũ.</p>"
    radio = lambda key, labels: " ".join('<label><input type=radio name="%s" value=%d required> %s</label>' % (E(key), i, lab)
                                         for i, lab in enumerate(labels))
    body += '<form method=post action="/d/%s/r/%d">' % (slug, n)
    body += ('<p>Người duyệt: <input name=reviewer required> Ngày duyệt: <input name=date value="%s" required></p>'
             % datetime.date.today().isoformat())
    body += "<h2>Norm</h2><table><tr><th>Norm</th><th>Chữ của luật</th><th>Bản dịch nói</th><th>Quyết định</th></tr>"
    for x in data["norms"]:
        ex = "; ".join(P.words(e) for e in x["exceptions"]) or "không"
        body += ("<tr><td>%s<br><span class=muted>%s</span></td><td class=law>%s<br><b>Trích:</b> «%s»</td>"
                 "<td><b>%s</b> hành vi <code>%s</code><br>áp dụng khi: %s<br>ngoại lệ: %s</td><td>%s<br>"
                 '<input name="why:N:%s" placeholder="lý do nếu bác" size=28></td></tr>') % (
            E(x["id"]), E(x["source"]), E(unit_text(seg, x["source"])), E(x["quote"]), P.MOD[x["modality"]], E(x["act"]),
            E(P.words(x["condition"])), E(ex), radio("N:" + x["id"], ["Chấp nhận", "Bác"]), E(x["id"]))
    body += "</table>"
    atoms = data["atoms"].get("situation", []) + data["atoms"].get("parameters", [])
    if atoms:
        body += "<details><summary>Atom bản dịch dùng (%d)</summary><ul>%s</ul></details>" % (
            len(atoms), "".join("<li><code>%s</code> (%s): %s</li>" % (E(a["name"]), E(a["source"]),
                                "đúng/sai" if a["domain"] == "bool" else E(" | ".join(b["label"] for b in a["domain"])))
                                for a in atoms))
    body += "<h2>Giả định</h2><table>"
    for i, a in enumerate(data["assumptions"], 1):
        body += "<tr><td>A:%d</td><td>%s</td><td>%s</td></tr>" % (i, E(a), radio("A:%d" % i, ["Chấp nhận", "Bác"]))
    body += "</table><h2>Khoản để ngoài</h2><table>"
    for i, e in enumerate(data["not_encoded"], 1):
        body += "<tr><td>%s</td><td>%s</td><td>%s</td></tr>" % (E(e["clause"]), E(e["reason"]), radio("X:%d" % i, ["Đồng ý để ngoài", "Không đồng ý"]))
    body += "</table><p><button>Lưu phiếu duyệt</button></p></form>"
    return page("Duyệt Điều %d" % n, body)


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


# ------------------------------------------------------------------ ask one situation (B1 on the web)

ASK_MENUS = {}
ASK_GLOSS = {"law44": "data/glossary/44-2019-QH14.json"}


def ask_menu(mod):
    if mod not in ASK_MENUS:
        ASK_MENUS[mod] = ASK.menu(mod)
    return ASK_MENUS[mod]


def ask_glosses(mod):
    rel_ = ASK_GLOSS.get(mod)
    if not rel_:
        return {}
    with open(os.path.join(ROOT, *rel_.split("/")), encoding="utf-8") as f:
        g = json.load(f)
    return {e["id"]: e["gloss"] for e in g["acts"] + g["atoms"]}


def ask_home():
    rows = "".join('<li><a href="/ask/%s">%s</a></li>' % (k, E(v["title"])) for k, v in sorted(ASK.all_modules().items()))
    return page("Hỏi một tình huống", "<h1>Hỏi một tình huống</h1><p>Chọn hành vi và các sự kiện; công cụ trả lời bản mã hóa "
                "nói gì (cấm, bắt buộc, được phép, xung đột, không norm nào áp dụng, không biết, ngoài phạm vi), kèm norm và "
                "nguồn. Không dùng LLM. Kết quả là của <b>bản mã hóa</b>, không phải kết luận về luật.</p><ul>%s</ul>" % rows)


def ask_page(mod, act=None, q=None, result=None, proof=None, note="", question=""):
    mn = ask_menu(mod)
    gl = ask_glosses(mod)
    body = '<p><a href="/ask">← các văn bản</a></p><h1>%s</h1><p class=muted>Trạng thái duyệt: %s</p>' % (
        E(ASK.all_modules()[mod]["title"]), E(mn["status"]))
    opts = "".join('<option value="%s"%s>%s</option>' % (E(e["act"]), " selected" if e["act"] == act else "",
                                                          E(e["act"] + (" — " + gl[e["act"]] if e["act"] in gl else "")))
                   for e in mn["acts"])
    models = [m for m in LM.models() if not m.startswith("openrouter:")]
    if models:
        body += ('<h2>Hỏi bằng lời</h2><form method=post action="/ask/%s/words"><textarea name=question rows=3 '
                 'placeholder="Ví dụ: Em tôi 16 tuổi uống bia ở nhà vào tối thứ Bảy thì có vi phạm không?">%s</textarea>'
                 '<p>Model: <select name=model>%s</select> <button>Đọc câu hỏi</button> <span class=muted>Model chỉ đọc câu hỏi '
                 'thành hành vi và sự kiện để bạn kiểm; nó không trả lời. Mất khoảng 1–2 phút.</span></p></form>') % (
            mod, E(question), "".join("<option>%s</option>" % E(m) for m in models))
    else:
        body += "<p class=muted>Hỏi bằng lời cần model chạy trên máy: %s</p>" % E(LM.status())
    body += '<h2>Hoặc chọn trực tiếp</h2><form method=get action="/ask/%s"><p>Hành vi: <select name=act>%s</select> <button>Chọn</button></p></form>' % (mod, opts)
    body += note
    entry = next((e for e in mn["acts"] if e["act"] == act), None)
    if entry is None:
        return page("Hỏi", body)
    q = q or {"situation": {}, "params": {}, "clause": ""}
    if result:
        body += "<h2>Kết quả</h2><div class=box>%s</div>" % "".join("<p>%s</p>" % E(x) for x in result.split("\n"))
    if proof:
        body += "<p class=ok>%s</p>" % E(proof)
    body += ("<h2>Tình huống</h2><p>Norm của hành vi này: %s</p>" %
             E("; ".join("%s (%s, %s)" % (n["id"], ASK.MOD[n["modality"]], n["source"]) for n in entry["norms"])))
    rows = []
    for a in entry["atoms"]:
        bucket = q["situation"] if a["kind"] == "situation" else q["params"]
        sel = "".join('<option%s>%s</option>' % (" selected" if bucket.get(a["name"]) == lab else "", E(lab)) for lab in a["labels"])
        rows.append('<tr><td><code>%s</code>%s</td><td>%s</td><td><select name="%s:%s"><option value="">(chưa chọn)</option>%s</select></td><td>%s</td></tr>'
                    % (E(a["name"]), " <b>[khái niệm mở: bạn quyết]</b>" if a["kind"] == "parameter" else "",
                       E(gl.get(a["name"], "")), "s" if a["kind"] == "situation" else "p", E(a["name"]), sel, E(a["source"])))
    normal = ('<p><label><input type=checkbox name=assume_normal value=1> Sự kiện chưa chọn lấy giá trị «bình thường» của bộ ca '
              '(mọi giả định dùng sẽ được in ra)</label></p>') if mod == "law44" else ""
    body += ('<form method=post action="/ask/%s"><input type=hidden name=act value="%s"><table><tr><th>Sự kiện</th><th>Nghĩa</th>'
             '<th>Giá trị</th><th>Nguồn</th></tr>%s</table>%s<p>Khoản đang hỏi (để kiểm phạm vi, có thể bỏ trống): '
             '<input name=clause value="%s" placeholder="ví dụ Điều 5 khoản 2"></p>'
             '<p><label><input type=checkbox name=proof value=1> Xuất chứng minh và cho Lean kernel kiểm</label></p>'
             '<p><button>Hỏi</button></p></form>') % (mod, E(act), "".join(rows), normal, E(q.get("clause") or ""))
    body += ("<p class=muted>Sự kiện để trống mà norm của hành vi cần đọc thì kết quả là «không biết»: hệ thống không tự "
             "đoán. «Không norm nào áp dụng» không có nghĩa là hợp pháp.</p>")
    return page("Hỏi: " + act, body)


def ask_words(mod, form):
    """ADR-0040: the model reads the question into an act and facts; the form is filled for the user to check."""
    question = (form.get("question") or "").strip()
    if not question:
        return ask_page(mod)
    mn = ask_menu(mod)
    gl = ask_glosses(mod)
    ex = AW.extract(mn, question, gl, model=form.get("model") or "qwen3.5:9b")
    if ex["act"] is None:
        note = ("<div class=box><p>Model không tìm được hành vi nào trong văn bản này khớp với câu hỏi. Hãy chọn trực tiếp "
                "ở trên, hoặc hỏi lại rõ hơn.</p></div>")
        return ask_page(mod, None, None, note=note, question=question)
    items = "".join("<li><code>%s</code> = <b>%s</b> <span class=muted>(căn cứ: «%s»)</span></li>" % (
        E(k), E(v["value"]), E(v["evidence"])) for k, v in ex["facts"].items())
    dropped = ("<p class=warn>Model đưa giá trị cho %s nhưng căn cứ không có trong câu hỏi, nên đã bỏ (để trống).</p>"
               % E(", ".join(ex["dropped"]))) if ex["dropped"] else ""
    note = ("<div class=box><p><b>Model đọc câu hỏi như sau. Hãy kiểm rồi bấm «Hỏi» ở cuối trang.</b></p>"
            "<p>Hành vi: <code>%s</code> <span class=muted>(căn cứ: «%s»%s)</span></p><ul>%s</ul>%s"
            "<p class=muted>Sự kiện câu hỏi không nói thì để trống: kết quả sẽ là «không biết», trừ khi bạn tự chọn hoặc đánh "
            "dấu «giá trị bình thường». Câu trả lời do bộ chạy ca của Lean tính, không phải do model.</p></div>") % (
        E(ex["act"]), E(ex["act_evidence"]), "" if ex.get("act_grounded") else "; KHÔNG có trong câu hỏi",
        items or "<li class=muted>(không có sự kiện nào câu hỏi nói rõ)</li>", dropped)
    q = {"situation": {}, "params": {}, "clause": ""}
    entry = next(e for e in mn["acts"] if e["act"] == ex["act"])
    kinds = {a["name"]: a["kind"] for a in entry["atoms"]}
    for k, v in ex["facts"].items():
        (q["situation"] if kinds.get(k) == "situation" else q["params"])[k] = v["value"]
    return ask_page(mod, ex["act"], q, note=note, question=question)


def ask_post(mod, form):
    act = form.get("act", "")
    mn = ask_menu(mod)
    entry = next((e for e in mn["acts"] if e["act"] == act), None)
    if entry is None:
        raise ValueError("không có hành vi «%s»" % act)
    q = {"id": "Q", "act": act, "clause": (form.get("clause") or "").strip() or None,
         "situation": {k[2:]: v for k, v in form.items() if k.startswith("s:") and v},
         "params": {k[2:]: v for k, v in form.items() if k.startswith("p:") and v}}
    assumed = ASK.assume_normal(mod, entry, q) if form.get("assume_normal") and mod == "law44" else []
    res = ASK.ask_many(mod, [q])[0]
    text = ASK.render(mod, mn, q, res)
    if assumed:
        text += "\nGIẢ ĐỊNH ĐÃ DÙNG (không phải sự kiện bạn chọn): " + "; ".join(assumed)
    proof = None
    if form.get("proof"):
        if res["answer"]["kind"] != "status" or res["scope"]["kind"] == "outOfScope":
            proof = "Không xuất chứng minh: chỉ làm được khi có kết quả trong phạm vi (không phải «không biết» hay «ngoài phạm vi»)."
        else:
            path = os.path.join(ASK.WORK, "proof-%s.lean" % datetime.datetime.now().strftime("%Y%m%d-%H%M%S"))
            ax = ASK.proof(mod, q, res["answer"]["status"], path)
            proof = "Lean kernel đã kiểm tệp %s. %s" % (rel(path), ax)
    if assumed:   # the form shows what the user chose, not the filled defaults
        for kv in assumed:
            k = kv.split(" = ", 1)[0]
            q["situation"].pop(k, None)
            q["params"].pop(k, None)
    return ask_page(mod, act, q, text, proof)


# ------------------------------------------------------------------ read what the kernel checked (readout.py)

MOD_WORDS = {"prohibition": "CẤM", "obligation": "BẮT BUỘC", "permission": "ĐƯỢC PHÉP"}


def readable_modules():
    """{module name: ask key} for the modules that have a reading page."""
    return {v["module"]: k for k, v in ASK.all_modules().items() if v.get("module")}


def read_home():
    rows = "".join('<li><a href="/read/%s">%s</a></li>' % (E(m), E(ASK.all_modules()[k]["title"])) for m, k in sorted(readable_modules().items()))
    return page("Đọc kết quả", "<h1>Đọc kết quả đã kiểm bằng Lean</h1><p>Các văn bản đã dịch, đã duyệt và đã đưa vào thư viện. "
                "Mỗi trang cho biết bản mã hóa nói gì, kernel đã kiểm được điều gì, và phần nào chưa mã hóa.</p><ul>%s</ul>" % rows)


def read_page(name, article=None):
    d = RO.readout(name)
    key = readable_modules()[name]
    body = '<p><a href="/read">← các văn bản</a> · <a href="/ask/%s">Hỏi một tình huống trên văn bản này</a></p>' % E(key)
    body += "<h1>%s</h1>" % E(ASK.all_modules()[key]["title"])
    body += '<div class=banner><b>%s</b><br>Mọi điều dưới đây là về <b>bản mã hóa</b> của văn bản: kernel kiểm đúng các norm này, ' \
            'còn việc norm có đúng nghĩa luật hay không chỉ dựa vào người duyệt.</div>' % E(d["status"])
    if d["gate"]:
        body += "<p class=bad>Cổng duyệt có phát hiện: %s</p>" % E("; ".join(d["gate"]))
    acts = [l for l in d["report"] if l.startswith("  · ")]
    clash = [l for l in acts if l.endswith("có cặp khắc nhau: có")]
    body += "<h2>Kết luận</h2><p>%s</p>" % "<br>".join(E(l) for l in d["headline"])
    body += ("<p class=warn>Độ rỗng: trong %d hành vi, chỉ %d hành vi có cả norm cấm lẫn norm được phép hoặc bắt buộc, tức là chỉ "
             "ở đó hai norm <i>có thể</i> khắc nhau. Với %d hành vi còn lại, «nhất quán» đúng mà không phụ thuộc điều kiện nào.</p>"
             % (len(acts), len(clash), len(acts) - len(clash)))
    rows = []
    for t in d["theorems"]:
        ax = "chưa đọc được" if t["axioms"] is None else (", ".join(t["axioms"]) or "không dùng tiên đề nào")
        rows.append("<tr><td><code>%s</code></td><td>%s<details><summary>phát biểu</summary><pre>%s</pre></details></td><td class=%s>%s</td></tr>"
                    % (E(t["name"]), E(t["meaning"]) or '<span class=muted>(xem phát biểu)</span>', E(t["statement"]),
                       "ok" if t["allowed"] else "bad", E(ax)))
    body += ("<h2>Kernel đã kiểm</h2><p>Mỗi định lý dưới đây được Lean kernel kiểm khi build. Cột cuối là các tiên đề nó dùng "
             "(chỉ được phép: propext, Classical.choice, Quot.sound; không sorry, không native_decide).</p>"
             "<table><tr><th>Định lý</th><th>Nghĩa</th><th>Tiên đề</th></tr>%s</table>") % "".join(rows)
    arts = sorted({n["article"] for n in d["norms"]} | {RO.article_of(x["clause"]) for x in d["not_encoded"]})
    links = " · ".join('<a href="/read/%s?article=%d">Điều %d</a>' % (E(name), a, a) for a in arts)
    body += "<h2>Từng điều</h2><p>%s · <a href=\"/read/%s\">tất cả</a></p>" % (links, E(name))
    show = [a for a in arts if article in (None, str(a))]
    for a in show:
        ns = [n for n in d["norms"] if n["article"] == a]
        ne = [x for x in d["not_encoded"] if RO.article_of(x["clause"]) == a]
        body += "<h3>Điều %d</h3>" % a
        if ns:
            body += "<table><tr><th>Khoản</th><th>Bản mã hóa nói</th><th>Chữ luật</th></tr>%s</table>" % "".join(
                "<tr><td>%s</td><td>%s%s</td><td class=muted>«%s»</td></tr>" % (
                    E(n["source"]), E(n["sentence"]),
                    "" if n["accepted"] else " <span class=bad>[người duyệt BÁC: %s]</span>" % E(n["reason"]), E(n["quote"]))
                for n in ns)
        for x in ne:
            body += "<p class=muted>Không mã hóa <b>%s</b>: %s</p>" % (E(x["clause"]), E(x["reason"]))
    body += "<details><summary>Báo cáo đầy đủ của Lean (analyzeReport)</summary><pre>%s</pre></details>" % E("\n".join(d["report"]))
    return page("Đọc: " + name, body)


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
        if p == "/ask":
            return self.send_html(ask_home())
        m = re.match(r"^/ask/([\w-]+)$", p)
        if m and m.group(1) in ASK.all_modules():
            return self.send_html(ask_page(m.group(1), q.get("act", [None])[0]))
        if p == "/read":
            return self.send_html(read_home())
        m = re.match(r"^/read/(\w+)$", p)
        if m and m.group(1) in readable_modules():
            return self.send_html(read_page(m.group(1), q.get("article", [None])[0]))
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
        m = re.match(r"^/d/([\w-]+)/r/(\d+)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            return self.send_html(review_page(m.group(1), int(m.group(2))))
        m = re.match(r"^/d/([\w-]+)/promote$", p)
        if m and "job" in q:
            slug = m.group(1)
            jp = job_page(q["job"][0], "/d/%s" % slug)
            if jp:
                return self.send_html(jp)
            return self.redirect("/d/%s" % slug)
        m = re.match(r"^/d/([\w-]+)/lean$", p)
        if m and "job" in q:
            slug = m.group(1)
            jp = job_page(q["job"][0], "/d/%s" % slug)
            if jp:
                return self.send_html(jp)
            with JOBS_LOCK:
                res = JOBS[q["job"][0]]["result"]
            return self.redirect("/d/%s/report/%s" % (slug, os.path.basename(res["report"])))
        m = re.match(r"^/d/([\w-]+)/report/([\w.-]+\.(?:md|txt))$", p)
        if m:
            path = os.path.join(doc_dir(m.group(1)), "runs", m.group(2))
            if os.path.exists(path):
                with open(path, encoding="utf-8") as f:
                    md = f.read()
                shown = md_to_html(md) if path.endswith(".md") else "<pre>%s</pre>" % E(md)
                return self.send_html(page(m.group(2), '<p><a href="/d/%s">← quay lại văn bản</a></p>%s' % (m.group(1), shown)))
        self.send_html(page("Không có", "<p>Không có trang này. <a href='/'>Trang chủ</a></p>"), 404)

    def route_post(self, p):
        m = re.match(r"^/ask/([\w-]+)/words$", p)
        if m and m.group(1) in ASK.all_modules():
            return self.send_html(ask_words(m.group(1), self.form()))
        m = re.match(r"^/ask/([\w-]+)$", p)
        if m and m.group(1) in ASK.all_modules():
            return self.send_html(ask_post(m.group(1), self.form()))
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
        m = re.match(r"^/d/([\w-]+)/r/(\d+)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug, n = m.group(1), int(m.group(2))
            problems = save_review(slug, n, self.form())
            if problems:
                return self.send_html(review_page(slug, n, '<p class=bad>Phiếu chưa xong (%d vấn đề), xem bên dưới.</p>' % len(problems)))
            return self.redirect("/d/%s" % slug)
        m = re.match(r"^/d/([\w-]+)/promote$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug = m.group(1)
            jid = start_job("đưa %s vào thư viện (lake build)" % slug, lambda: promote_job(slug))
            return self.redirect("/d/%s/promote?job=%s" % (slug, jid))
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
