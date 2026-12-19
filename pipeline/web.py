# -*- coding: utf-8 -*-
"""LexProof local web system (ADR-0039, ADR-0041). UNTRUSTED driver: it calls the existing tools and shows what they say.

    python pipeline/web.py [--port 8765] [--data-dir eval/web] [--workers 1] [--max-queue 8]

Then open http://127.0.0.1:8765. By default only 127.0.0.1 is served; another address needs --allow-remote and an
--allow-host for each name the server answers to (ADR-0041). Work files, the SQLite store (lexproof.db) and the log
(logs/web.log) go to the data directory, eval/web/ by default (ignored by git). Health: GET /healthz (JSON).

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
import logging
import logging.handlers
import os
import re
import shutil
import subprocess
import sys
import signal
import threading
import time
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
import store as ST          # noqa: E402
import auth as AU           # noqa: E402

ROOT = T.ROOT
WORK = os.path.join(ROOT, "eval", "web")
REPO_DOCS = set(T.SEGMENTED)          # documents the repo itself owns: an upload may not take their doc_id
DOC_TYPES = {"law": "Luật", "decree": "Nghị định", "circular": "Thông tư", "decision": "Quyết định"}
MAX_BODY = 30 * 1024 * 1024           # largest request body accepted (an upload included); larger: 413
LOCAL_HOSTS = ("127.0.0.1", "localhost", "::1")
ALLOWED_HOSTS = set(LOCAL_HOSTS)      # names this server answers to; main() adds --allow-host values
STORE = None                          # ST.Store, opened by main() or by get_store() on first use
LOG = logging.getLogger("lexproof.web")
STARTED = time.time()
LEAN_SLOTS = threading.BoundedSemaphore(2)    # questions computed by Lean at once (main: --lean-slots)
MODEL_SLOTS = threading.BoundedSemaphore(1)   # questions read by the model at once (one GPU)
SLOT_WAIT = 60                                # seconds a request waits for a slot before "busy" (503)
AUTH_REQUIRED = False                 # login needed (ADR-0042): --require-login, or any non-loopback --host
SECURE_COOKIES = False                # add «Secure» to the session cookie (set when HTTPS is in front)
SESSION_HOURS = 12
RETENTION_DAYS = 90                   # questions older than this are deleted
LIMITER = AU.LoginLimiter()
CTX = threading.local()                # CTX.user: the account of the request being served (page() shows it)
LOCAL_USER = {"name": "local", "display": "", "role": "admin"}   # without login the person at the machine is the admin
SECURITY_HEADERS = {
    "X-Content-Type-Options": "nosniff", "X-Frame-Options": "DENY", "Referrer-Policy": "same-origin",
    "Content-Security-Policy": "default-src 'self'; style-src 'self' 'unsafe-inline'; script-src 'self' 'unsafe-inline'; "
                               "img-src 'self' data:; frame-ancestors 'none'; form-action 'self'"}
MAX_CONNECTIONS = 64                  # HTTP connections served at once; more get 503 at once (main: --max-connections)
CONN_TIMEOUT = 30                     # seconds a client may take to send its request (slow clients, «slowloris»)
ASK_RATE = 20                         # new questions (not from the cache) per account per minute, when login is on
ASK_LIMITER = AU.LoginLimiter(max_fails=ASK_RATE, window=60)
CLAUSE_RE = re.compile(r"^Điều \d+[^\n]{0,80}$")
MAX_DOCX_XML = 50 * 1024 * 1024               # uncompressed word/document.xml larger than this: refused (zip bomb)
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
    try:
        with zipfile.ZipFile(_bytes_io(data)) as z:
            info = z.getinfo("word/document.xml")
            if info.file_size > MAX_DOCX_XML:
                raise ValueError("nội dung .docx quá lớn khi giải nén (%d MB)" % (info.file_size // 2**20))
            root = ET.fromstring(z.read(info))
    except (zipfile.BadZipFile, KeyError, ET.ParseError):
        raise ValueError("tệp .docx hỏng hoặc không có word/document.xml") from None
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
    if ext == ".pdf" and not data.startswith(b"%PDF-"):
        raise ValueError("tệp .pdf không phải PDF (thiếu chữ ký %PDF-)")
    if ext == ".docx" and not data.startswith(b"PK\x03\x04"):
        raise ValueError("tệp .docx không phải tệp Word (không phải zip)")
    if ext == ".pdf":
        exe = find_pdftotext()
        if not exe:
            raise ValueError("không tìm thấy pdftotext (Xpdf/poppler) trên máy")
        src = out_txt + ".pdf.tmp"
        with open(src, "wb") as f:
            f.write(data)
        try:
            r = subprocess.run([exe, "-enc", "UTF-8", "-layout", src, out_txt], capture_output=True, timeout=120)
        except subprocess.TimeoutExpired:
            raise ValueError("pdftotext không xong trong 120 giây") from None
        finally:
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
        try:
            text = data.decode("utf-8-sig")
        except UnicodeDecodeError:
            raise ValueError("tệp .txt phải là UTF-8") from None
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
    doc = SEG.segment(lines, running=SEG.RUNNING_PAGE_GENERIC, closing_pat=SEG.CLOSING_GENERIC, chapterless=True, sections=True,
                      generic=True)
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

def get_store():
    global STORE
    if STORE is None:
        STORE = ST.Store(os.path.join(WORK, "lexproof.db"))
    return STORE


def start_job(label, fn):
    """Queue a background job (bounded pool, persisted in SQLite). Raises ST.QueueFull when the queue is full."""
    jid = get_store().submit(label, fn)
    LOG.info("job %s queued: %s", jid, label)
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

CSS = """:root{--bg:#f5f6f8;--card:#fff;--ink:#1d2330;--muted:#667085;--line:#e3e6ec;--brand:#2b55c9;--brand2:#e9efff;
--red:#b42318;--redbg:#fef3f2;--blue:#1d4ed8;--bluebg:#eff4ff;--green:#067647;--greenbg:#ecfdf3;--amber:#b54708;--amberbg:#fffaeb;
--violet:#6941c6;--violetbg:#f4f3ff;--grey:#475467;--greybg:#f2f4f7}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font:15px/1.55 "Segoe UI",system-ui,sans-serif}
a{color:var(--brand);text-decoration:none}a:hover{text-decoration:underline}
.nav{background:#fff;border-bottom:1px solid var(--line);position:sticky;top:0;z-index:5}
.nav .in{max-width:1120px;margin:auto;display:flex;align-items:center;gap:22px;padding:10px 20px}
.brand{font-weight:700;font-size:18px;color:var(--ink)}.brand span{color:var(--brand)}
.nav a.item{color:var(--muted);font-weight:500;padding:6px 2px;border-bottom:2px solid transparent}
.nav a.item.on,.nav a.item:hover{color:var(--ink);border-bottom-color:var(--brand);text-decoration:none}
.main{max-width:1120px;margin:auto;padding:24px 20px 40px}
h1{font-size:26px;margin:4px 0 8px}h2{font-size:19px;margin:0 0 10px}h3{font-size:16px;margin:18px 0 8px}
.lead{color:var(--muted);font-size:16px;margin:0 0 20px}
.card{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:18px 20px;margin:0 0 16px;box-shadow:0 1px 2px rgba(16,24,40,.04)}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px;margin-bottom:16px}
.tile{display:block;background:var(--card);border:1px solid var(--line);border-radius:12px;padding:18px 20px;color:var(--ink)}
.tile:hover{border-color:var(--brand);text-decoration:none;box-shadow:0 2px 8px rgba(43,85,201,.12)}
.tile b{display:block;font-size:17px;margin-bottom:4px}.tile .ico{font-size:24px}
.muted{color:var(--muted)}.small{font-size:13px}.ok{color:var(--green)}.bad{color:var(--red)}.warn{color:var(--amber)}
table{border-collapse:collapse;width:100%}td,th{border-bottom:1px solid var(--line);padding:8px 10px;text-align:left;vertical-align:top}
th{font-size:13px;color:var(--muted);font-weight:600;background:#fafbfc}
input,select,textarea{font:inherit;border:1px solid #cfd4dc;border-radius:8px;padding:7px 10px;background:#fff;max-width:100%}
textarea{width:100%}input:focus,select:focus,textarea:focus{outline:2px solid var(--brand2);border-color:var(--brand)}
button,.btn{font:inherit;font-weight:600;background:var(--brand);color:#fff;border:0;border-radius:8px;padding:9px 18px;cursor:pointer}
button:hover{filter:brightness(1.08)}button:disabled{background:#98a2b3;cursor:wait}
button.ghost{background:#fff;color:var(--brand);border:1px solid var(--brand)}
.badge{display:inline-block;border-radius:999px;padding:2px 10px;font-size:13px;font-weight:600;white-space:nowrap}
.b-pro{background:var(--redbg);color:var(--red)}.b-obl{background:var(--bluebg);color:var(--blue)}.b-per{background:var(--greenbg);color:var(--green)}
.b-clash{background:var(--amberbg);color:var(--amber)}.b-none{background:var(--greybg);color:var(--grey)}
.b-unk{background:var(--violetbg);color:var(--violet)}.b-out{background:var(--amberbg);color:var(--amber)}.b-ok{background:var(--greenbg);color:var(--green)}
.verdict{border-radius:12px;padding:16px 20px;margin-bottom:14px;border:1px solid}
.verdict .big{font-size:24px;font-weight:700}.v-pro{background:var(--redbg);border-color:#fecdca;color:var(--red)}
.v-obl{background:var(--bluebg);border-color:#c7d7fe;color:var(--blue)}.v-per{background:var(--greenbg);border-color:#abefc6;color:var(--green)}
.v-clash,.v-out{background:var(--amberbg);border-color:#fedf89;color:var(--amber)}.v-none{background:var(--greybg);border-color:#d0d5dd;color:var(--grey)}
.v-unk{background:var(--violetbg);border-color:#d9d6fe;color:var(--violet)}.verdict p{color:var(--ink);margin:6px 0 0}
.note{background:var(--amberbg);border:1px solid #fedf89;border-radius:10px;padding:10px 14px;margin:12px 0}
.info{background:var(--bluebg);border:1px solid #c7d7fe;border-radius:10px;padding:10px 14px;margin:12px 0}
.chips a{display:inline-block;border:1px solid var(--line);border-radius:999px;padding:3px 12px;margin:0 6px 6px 0;background:#fff;color:var(--ink)}
.chips a.on{background:var(--brand);color:#fff;border-color:var(--brand)}
.law{color:var(--muted);font-size:13.5px;border-left:3px solid var(--line);padding-left:10px;margin-top:4px}
.fact td:first-child{width:46%}.fact .id{font-family:Consolas,monospace;font-size:12px;color:var(--muted)}
.fact tr.read td{background:#f6f9ff}.ev{font-size:12.5px;color:var(--brand)}
.steps{display:flex;gap:8px;flex-wrap:wrap;margin:6px 0 18px}.steps div{flex:1;min-width:140px;background:#fff;border:1px solid var(--line);
border-radius:10px;padding:8px 12px;font-size:13.5px}.steps b{display:block;font-size:15px}.steps .done{border-color:#abefc6;background:var(--greenbg)}
pre{background:#f8f9fb;border:1px solid var(--line);border-radius:8px;padding:10px;overflow:auto;white-space:pre-wrap;font:12.5px/1.5 Consolas,monospace}
details summary{cursor:pointer;color:var(--brand);margin:6px 0}code{font:12.5px Consolas,monospace;background:#f2f4f7;border-radius:4px;padding:1px 5px}
.foot{max-width:1120px;margin:auto;padding:0 20px 30px;color:var(--muted);font-size:12.5px}
.err{background:#fef3f2;border:1px solid #fda29b;color:#b42318;border-radius:10px;padding:10px 14px;margin:12px 0;font-weight:600}
form.inline{display:inline}.banner{background:var(--amberbg);border:1px solid #fedf89;border-radius:10px;padding:10px 14px;margin:12px 0}
.box{background:var(--bluebg);border:1px solid #c7d7fe;border-radius:10px;padding:10px 16px;margin:12px 0}
.row{display:flex;gap:16px;flex-wrap:wrap;margin:10px 0}.row label{display:flex;flex-direction:column;gap:4px;font-size:14px;color:var(--muted)}
.row label input,.row label select{color:var(--ink)}"""

E = html.escape

NAV = [("/ask", "Hỏi tình huống"), ("/read", "Đọc kết quả"), ("/docs", "Văn bản & dịch"), ("/help", "Cách đọc kết quả"), ("/history", "Lịch sử")]
WAIT_JS = """<script>document.querySelectorAll('form[data-wait]').forEach(function(f){f.addEventListener('submit',function(){
var b=f.querySelector('button[type=submit],button:not([type])');if(b){b.disabled=true;b.textContent=f.getAttribute('data-wait');}});});</script>"""


def current():
    return getattr(CTX, "user", None) or LOCAL_USER


def actor():
    return current()["name"]


def audit(action, target=None, detail=None):
    get_store().audit(actor(), action, target, detail)


def page(title, body, refresh=None, active=None):
    head = '<meta http-equiv="refresh" content="%d">' % refresh if refresh else ""
    u = current()
    items = [(h, l) for h, l in NAV if AU.has_role(u, "review" if h == "/docs" else "ask")]
    if AU.has_role(u, "admin") and AUTH_REQUIRED:
        items.append(("/admin", "Quản trị"))
    nav = "".join('<a class="item%s" href="%s">%s</a>' % (" on" if href == active else "", href, label) for href, label in items)
    if AUTH_REQUIRED and u is not LOCAL_USER:
        nav += ('<form method=post action="/logout" style="margin:0 0 0 auto;display:inline"><a href="/account"><span class=small>%s (%s)</span></a> '
                '<button class=ghost>Đăng xuất</button></form>') % (E(u["display"] or u["name"]), E(AU.ROLE_VI[u["role"]]))
    return ("<!DOCTYPE html><html lang=vi><head><meta charset=utf-8><meta name=viewport content='width=device-width,initial-scale=1'>"
            "%s<title>%s · LexProof</title><style>%s</style></head><body>"
            '<div class=nav><div class=in><a class=brand href="/">Lex<span>Proof</span></a>%s</div></div>'
            "<div class=main>%s</div><div class=foot>LexProof chạy trên máy của bạn. Kết quả nói về <b>bản mã hóa</b> của văn bản "
            "(kernel Lean kiểm), không phải ý kiến pháp lý. Mọi bản dịch chưa duyệt là BẢN NHÁP.</div>%s</body></html>") % (
        head, E(title), CSS, nav, body, WAIT_JS)


VERDICT = {  # status → (css, big words, one-line meaning)
    "forbidden": ("pro", "BỊ CẤM", "Có norm cấm áp dụng cho tình huống này và không bị norm nào khác thắng."),
    "required": ("obl", "BẮT BUỘC", "Có norm buộc phải làm việc này trong tình huống này."),
    "explicitlyPermitted": ("per", "ĐƯỢC PHÉP", "Có norm cho phép rõ ràng, và không có norm cấm nào cùng áp dụng."),
    "clash": ("clash", "MÂU THUẪN", "Hai norm khắc nhau (ví dụ cấm và cho phép) cùng áp dụng mà không có quy tắc ưu tiên: văn bản tự mâu thuẫn ở đây."),
    "noNormApplies": ("none", "KHÔNG NORM NÀO ÁP DỤNG", "Không norm nào đã mã hóa nói về tình huống này. Điều đó KHÔNG có nghĩa là hợp pháp."),
}
MOD_BADGE = {"prohibition": ("pro", "Cấm"), "obligation": ("obl", "Bắt buộc"), "permission": ("per", "Được phép")}


def status_vi(s):
    """The review status `ReviewStatus.label` prints, in Vietnamese."""
    import re as _re
    s = s.replace("TRẠNG THÁI DUYỆT: ", "")
    m = _re.match(r"reviewed by (.*) on (\d{4}-\d{2}-\d{2})", s)
    if m:
        return "Đã duyệt: %s, %s" % (m.group(1), "/".join(reversed(m.group(2).split("-"))))
    return "BẢN NHÁP, chưa có người duyệt" if "DRAFT" in s.upper() else s


def mod_badge(m):
    c, w = MOD_BADGE[m]
    return '<span class="badge b-%s">%s</span>' % (c, w)


def help_page():
    rows = [("pro", "Bị cấm", "Có norm cấm áp dụng."), ("obl", "Bắt buộc", "Có norm buộc phải làm."),
            ("per", "Được phép", "Có norm cho phép rõ ràng, không norm cấm nào cùng áp dụng."),
            ("clash", "Mâu thuẫn", "Hai norm khắc nhau cùng áp dụng, không có ưu tiên: đây là thứ LexProof đi tìm."),
            ("none", "Không norm nào áp dụng", "Phần đã mã hóa không nói gì về tình huống. Không có nghĩa là hợp pháp."),
            ("unk", "Không biết", "Thiếu sự kiện mà norm cần đọc. Hệ thống không tự đoán; hãy chọn thêm sự kiện."),
            ("out", "Ngoài phạm vi", "Khoản bạn hỏi không được mã hóa (có lý do), nên công cụ không trả lời về nó.")]
    body = "<h1>Cách đọc kết quả</h1><p class=lead>LexProof đổi từng điều luật thành dữ liệu (norm), rồi để Lean kernel kiểm bằng " \
           "chứng minh toán học. Mỗi câu trả lời có một trong bảy dạng:</p><div class=card><table>%s</table></div>" % "".join(
               '<tr><td style="width:220px"><span class="badge b-%s">%s</span></td><td>%s</td></tr>' % r for r in rows)
    body += """<div class=card><h2>Ba điều cần nhớ</h2><ol>
<li><b>Kết quả là của bản mã hóa.</b> Kernel chứng minh rằng các norm nói như vậy; việc norm có đúng nghĩa luật hay không là do
người duyệt kiểm. Mỗi trang ghi ai đã duyệt và ngày nào.</li>
<li><b>Không đoán.</b> Thiếu sự kiện thì trả «không biết»; khái niệm mở («hợp lý», «dành cho trẻ em») là do bạn chọn.</li>
<li><b>Model chỉ đọc câu hỏi.</b> Khi hỏi bằng lời, Qwen chỉ đổi câu hỏi thành sự kiện để bạn kiểm; câu trả lời luôn do Lean tính.</li>
</ol></div>"""
    return page("Cách đọc kết quả", body, active="/help")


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
    body = ('<h1>Văn bản luật có tự mâu thuẫn không?</h1><p class=lead>LexProof đổi từng điều luật thành dữ liệu, rồi để '
            '<b>Lean kernel</b> kiểm bằng chứng minh toán học: điều nào cấm, bắt buộc hay cho phép, có chỗ nào hai điều khắc nhau. '
            'Mọi thứ chạy trên máy này.</p>%s<div class=grid>'
            '<a class=tile href="/ask"><span class=ico>💬</span><b>Hỏi một tình huống</b><span class=muted>Gõ câu hỏi bằng lời '
            'thường. Model đọc câu hỏi thành sự kiện để bạn kiểm; câu trả lời do Lean tính, kèm điều khoản và chứng minh.</span></a>'
            '<a class=tile href="/read"><span class=ico>📖</span><b>Đọc kết quả</b><span class=muted>Văn bản đã duyệt: kernel đã '
            'kiểm được gì, từng điều nói gì, khoản nào chưa mã hóa và vì sao.</span></a>'
            '<a class=tile href="/docs"><span class=ico>📄</span><b>Thêm văn bản mới</b><span class=muted>Tải PDF/.docx lên, '
            'tách điều khoản, dịch (dán tay hoặc model trên máy), kiểm bằng Lean, duyệt, rồi đưa vào thư viện.</span></a>'
            '</div>') % msg
    mods = ASK.all_modules()
    rows = "".join('<tr><td><b>%s</b></td><td><a href="/read/%s">Đọc kết quả</a> · <a href="/ask/%s">Hỏi tình huống</a></td></tr>'
                   % (E(v["title"]), E(v["module"]), E(k)) for k, v in sorted(mods.items()) if v.get("module"))
    body += "<div class=card><h2>Văn bản đã duyệt</h2><table>%s</table></div>" % (rows or "<tr><td class=muted>chưa có</td></tr>")
    body += '<p class=small><a href="/help">Cách đọc kết quả →</a> · Model trên máy: %s</p>' % E(LM.status())
    return page("Trang chủ", body)


def docs_page(msg=""):
    rows = "".join('<tr><td><a href="/d/%s"><b>%s</b></a></td><td>%s</td><td>%s</td><td class=muted>%s</td></tr>'
                   % (E(m["slug"]), E(m["doc_id"]), E(m["title"]), E(DOC_TYPES.get(m["doc_type"], m["doc_type"])), E(m["created"]))
                   for m in all_docs())
    body = ('<h1>Văn bản & dịch</h1><p class=lead>Đưa một văn bản mới qua cả quy trình: tải lên → tách điều khoản → dịch → '
            'kiểm bằng Lean → duyệt từng norm → đưa vào thư viện.</p>%s') % msg
    body += ("<div class=card><h2>Văn bản đã tải</h2><table><tr><th>Số hiệu</th><th>Tên</th><th>Loại</th><th>Tải lúc</th></tr>%s</table></div>"
             % (rows or '<tr><td colspan=4 class=muted>Chưa có văn bản nào. Tải một văn bản ở dưới.</td></tr>'))
    body += """<div class=card id=upload><h2>Tải văn bản mới</h2>
<form method=post action=/upload enctype=multipart/form-data data-wait="Đang tách điều khoản…">
<p><input type=file name=file accept=".pdf,.docx,.txt" required><br><span class="muted small">PDF có lớp chữ (bản Công báo), .docx hoặc .txt. PDF ảnh quét sẽ bị từ chối.</span></p>
<div class=row><label>Số hiệu<input name=doc_id placeholder="ví dụ 52/2014/QH13" required></label>
<label>Loại<select name=doc_type>%s</select></label>
<label>Ngày hiệu lực<input name=effective type=date required></label></div>
<div class=row><label style="flex:1">Tên văn bản<input name=title placeholder="ví dụ Luật Hôn nhân và gia đình" required></label></div>
<p><button>Tải lên và tách điều khoản</button></p></form></div>""" % "".join('<option value=%s>%s</option>' % (k, v) for k, v in DOC_TYPES.items())
    body += "<p class=small>Model dịch trên máy: %s</p>" % E(LM.status())
    return page("Văn bản & dịch", body, active="/docs")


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
    name_ = module_name(slug)
    steps = [("1. Tách điều khoản", "%d điều" % len(seg["articles"]), True),
             ("2. Dịch", "%d điều qua kiểm tra" % ok_count, ok_count > 0),
             ("3. Kiểm bằng Lean", "bản nháp", os.path.isdir(os.path.join(doc_dir(slug), "runs"))),
             ("4. Duyệt", "%d điều đã duyệt" % reviewed, reviewed > 0),
             ("5. Vào thư viện", "xong" if os.path.exists(os.path.join(P.LAWS, name_ + ".lean")) else "chưa",
              os.path.exists(os.path.join(P.LAWS, name_ + ".lean")))]
    bar = "<div class=steps>%s</div>" % "".join('<div class="%s"><b>%s</b>%s</div>' % ("done" if ok else "", E(t), E(x))
                                                for t, x, ok in steps)
    i = body.find("</h1>") + len("</h1>")
    body = '<p class=small><a href="/docs">← văn bản</a></p>' + body[:i] + bar + body[i:]
    return page(m["title"], body, active="/docs")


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
    who = ('<input name=reviewer value="%s" readonly title="lấy từ tài khoản đăng nhập">' % E(current()["display"] or current()["name"])
           if AUTH_REQUIRED else "<input name=reviewer required>")
    body += ('<p>Người duyệt: %s Ngày duyệt: <input name=date value="%s" required></p>'
             % (who, datetime.date.today().isoformat()))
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
    j = get_store().job(jid)
    if not j:
        return page("Không có việc", "<p>Không có việc này. <a href='%s'>Quay lại</a></p>" % E(back))
    if j["status"] == "queued":
        return page("Đang chờ", "<h1>Đang chờ: %s</h1><p>Xếp hàng lúc %s, sẽ chạy khi việc trước xong. Trang tự tải lại mỗi 3 giây.</p>"
                    % (E(j["label"]), j["created"]), refresh=3)
    if j["status"] == "running":
        return page("Đang chạy", "<h1>Đang chạy: %s</h1><p>Bắt đầu %s. Trang tự tải lại mỗi 3 giây.</p>" % (E(j["label"]), j["started"]), refresh=3)
    if j["status"] == "interrupted":
        return page("Bị ngắt", "<h1 class=bad>Bị ngắt: %s</h1><p>Máy chủ dừng khi việc này chưa xong, nên không có kết quả. "
                    "Chạy lại từ trang trước.</p><p><a href='%s'>Quay lại</a></p>" % (E(j["label"]), E(back)))
    if j["status"] == "failed":
        return page("Lỗi", "<h1 class=bad>Lỗi: %s</h1><pre>%s</pre><p><a href='%s'>Quay lại</a></p>" % (E(j["label"]), E(j["error"]), E(back)))
    return None


# ------------------------------------------------------------------ operations: history, health

def git_commit():
    try:
        return subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=ROOT, capture_output=True, text=True,
                              timeout=5).stdout.strip() or None
    except (OSError, subprocess.SubprocessError):
        return None


def health():
    """What /healthz returns. `ok` is false when the store cannot be read or Lean (lake) is not on PATH."""
    st = get_store()
    db_ok = st.ok()
    lake = shutil.which("lake")
    return {"ok": bool(db_ok and lake), "commit": git_commit(), "uptime_s": int(time.time() - STARTED),
            "store": {"ok": db_ok, "path": os.path.abspath(st.path), "interrupted_at_start": st.interrupted_at_start},
            "jobs": st.counts(), "workers": st.workers, "max_queue": st.max_queue,
            "last_backup": st.last_backup and os.path.basename(st.last_backup),
            "lean": {"lake": bool(lake)}, "model": LM.status()}


def history_page():
    st = get_store()
    u = current()
    admin = AU.has_role(u, "admin")
    asks = st.recent_asks(user=None if admin else u["name"])
    show_user = admin and AUTH_REQUIRED
    rows = "".join("<tr><td class=small>%s</td>%s<td>%s</td><td>%s</td><td>%s</td><td>%s</td></tr>" % (
        E(a["at"]), ("<td>%s</td>" % E(a["user"] or "")) if show_user else "", E(a["module"]),
        E((a["act"] or "").replace("_", " ")), E(a["question"] or "(chọn trực tiếp)"),
        E(" · ".join(x for x in (a["answer_kind"], a["status"], a["scope"]) if x))) for a in asks)
    head = "<th>Lúc</th>%s<th>Module</th><th>Hành vi</th><th>Câu hỏi</th><th>Kết quả</th>" % ("<th>Người hỏi</th>" if show_user else "")
    body = ("<h1>Lịch sử</h1><p class=small>%s Câu hỏi tự xóa sau %d ngày. Câu trả lời luôn được bộ chạy ca tính lại, "
            "không đọc từ đây.</p>" % ("Mọi người dùng." if show_user else "Chỉ câu hỏi của bạn.", RETENTION_DAYS))
    body += "<div class=card><h2>Câu hỏi gần đây (%d)</h2><table><tr>%s</tr>%s</table></div>" % (len(asks), head, rows)
    if AU.has_role(u, "review"):
        jobs = "".join("<tr><td class=small>%s</td><td>%s</td><td>%s</td><td class=small>%s</td></tr>" % (
            E(j["created"]), E(j["label"]), E(j["status"]), E(j["finished"] or "")) for j in st.recent_jobs())
        body += ("<div class=card><h2>Việc chạy nền</h2><table><tr><th>Tạo lúc</th><th>Việc</th><th>Trạng thái</th>"
                 "<th>Xong lúc</th></tr>%s</table></div>" % jobs)
    return page("Lịch sử", body, active="/history")


def login_page(nxt="/", msg="", name=""):
    body = ('<h1>Đăng nhập</h1>%s<div class=card><form method=post action="/login" data-wait="Đang kiểm tra…">'
            '<input type=hidden name=next value="%s"><p><label>Tên đăng nhập<br><input name=name value="%s" autocomplete=username required %s></label></p>'
            '<p><label>Mật khẩu<br><input name=password type=password autocomplete=current-password required %s></label></p>'
            '<p><button>Đăng nhập</button> &nbsp; <a href="/forgot">Quên mật khẩu?</a></p></form></div>') % (
        msg, E(nxt), E(name), "" if name else "autofocus", "autofocus" if name else "")
    return page("Đăng nhập", body)


def forgot_page(msg=""):
    body = ('<h1>Quên mật khẩu</h1>%s<div class=card><p>Nhập tên đăng nhập. Quản trị sẽ thấy yêu cầu của bạn và gửi liên kết đặt lại '
            'mật khẩu (dùng một lần, hết hạn sau 60 phút). Hệ thống này không gửi thư điện tử.</p>'
            '<form method=post action="/forgot"><p><label>Tên đăng nhập<br><input name=name autocomplete=username required autofocus></label></p>'
            '<p><button>Gửi yêu cầu</button> &nbsp; <a href="/login">Quay lại đăng nhập</a></p></form></div>') % msg
    return page("Quên mật khẩu", body)


def reset_link_page(name, url):
    body = ('<h1>Liên kết đặt lại mật khẩu</h1><div class=card><p>Gửi liên kết này cho <b>%s</b> (qua kênh bạn tin cậy). Liên kết dùng một '
            'lần, hết hạn sau 60 phút, và <b>chỉ hiện một lần này</b>.</p><p><input value="%s" readonly style="width:100%%" onclick="this.select()"></p>'
            '<p><a href="/admin">← Quay lại Quản trị</a></p></div>') % (E(name), E(url))
    return page("Liên kết đặt lại", body, active="/admin")


def password_form(action, hidden, extra_top, msg, button):
    return ('<div class=card><form method=post action="%s" data-wait="Đang lưu…">%s%s'
            '<p><label>Mật khẩu mới (ít nhất %d ký tự)<br><input name=password type=password autocomplete=new-password required></label></p>'
            '<p><label>Nhập lại mật khẩu mới<br><input name=password2 type=password autocomplete=new-password required></label></p>'
            '<p><button>%s</button></p></form></div>') % (action, hidden, extra_top, AU.MIN_PASSWORD, button)


def reset_page(token, msg=""):
    body = "<h1>Đặt lại mật khẩu</h1>%s" % msg + password_form(
        "/reset", '<input type=hidden name=token value="%s">' % E(token), "", msg, "Đặt mật khẩu mới")
    return page("Đặt lại mật khẩu", body)


def account_page(msg=""):
    u = current()
    body = ("<h1>Tài khoản</h1><p>%s · vai «%s»</p>%s" % (E(u["display"] or u["name"]), E(AU.ROLE_VI[u["role"]]), msg)
            + password_form("/account", "", '<p><label>Mật khẩu hiện tại<br><input name=current type=password '
                            'autocomplete=current-password required></label></p>', msg, "Đổi mật khẩu"))
    return page("Tài khoản", body, active="/account")


def admin_page():
    st = get_store()
    users = "".join("<tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td class=small>%s</td></tr>" % (
        E(x["name"]), E(x["display"]), E(AU.ROLE_VI[x["role"]]), "khóa" if x["disabled"] else "đang dùng", E(x["created"]))
        for x in st.users())
    logs = "".join("<tr><td class=small>%s</td><td>%s</td><td>%s</td><td>%s</td><td class=small>%s</td></tr>" % (
        E(a["at"]), E(a["user"] or ""), E(a["action"]), E(a["target"] or ""), E(a["detail"] or "")) for a in st.recent_audit())
    reqs = "".join('<tr><td>%s</td><td class=small>%s</td><td><form method=post action="/admin/reset" class=inline>'
                   '<input type=hidden name=name value="%s"><button>Tạo liên kết đặt lại</button></form></td></tr>' % (E(r["user"]), E(r["at"]), E(r["user"]))
                   for r in st.open_reset_requests())
    body = ("<h1>Quản trị</h1>" + ('<div class=banner><b>Yêu cầu đặt lại mật khẩu đang chờ</b><table><tr><th>Tài khoản</th><th>Lúc</th><th></th></tr>%s</table></div>' % reqs if reqs else "")
            + "<div class=card><h2>Tài khoản</h2><table><tr><th>Tên đăng nhập</th><th>Tên hiển thị</th><th>Vai</th>"
            "<th>Trạng thái</th><th>Tạo lúc</th></tr>%s</table><p class=small>Tạo, đổi mật khẩu, khóa tài khoản: "
            "<code>python pipeline/auth.py</code> trên máy chủ (không làm qua web).</p></div>"
            "<div class=card><h2>Nhật ký thao tác (100 gần nhất)</h2><table><tr><th>Lúc</th><th>Ai</th><th>Việc</th><th>Đối tượng</th>"
            "<th>Chi tiết</th></tr>%s</table></div>") % (users, logs)
    return page("Quản trị", body, active="/admin")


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


# ------------------------------------------------------------------ ask one situation (B1 on the web, ADR-0040)

ASK_MENUS = {}
ASK_GLOSS = {"law44": "data/glossary/44-2019-QH14.json"}


class slot:
    """Waits up to SLOT_WAIT seconds for a place on `sem`; otherwise refuses with QueueFull (shown as 503 «busy»)."""
    def __init__(self, sem, what):
        self.sem, self.what = sem, what

    def __enter__(self):
        if not self.sem.acquire(timeout=SLOT_WAIT):
            raise ST.QueueFull("mọi chỗ chạy %s đều bận quá %d giây" % (self.what, SLOT_WAIT))

    def __exit__(self, *exc):
        self.sem.release()


_FP = {"sig": None, "hash": None}


def lean_fingerprint():
    """sha256 of every input the case runner's answer depends on: all Lean sources, the toolchain, pipeline/ask.py.
    Recomputed when any of those files changes (size or modification time)."""
    files = [os.path.join(ROOT, "lean-toolchain"), os.path.join(HERE, "ask.py")]
    for d, _, fs in os.walk(os.path.join(ROOT, "LexProof")):
        files += [os.path.join(d, f) for f in fs if f.endswith(".lean")]
    files.sort()
    sig = tuple((f, os.path.getmtime(f), os.path.getsize(f)) for f in files)
    if sig != _FP["sig"]:
        h = hashlib.sha256()
        for f in files:
            h.update(os.path.relpath(f, ROOT).replace("\\", "/").encode() + b"\0")
            with open(f, "rb") as fh:
                h.update(fh.read())
        _FP.update(sig=sig, hash=h.hexdigest())
    return _FP["hash"]


def answer(mod, q):
    """The case runner's output for one question, and the short fingerprint it was taken from when it came from the
    cache (None when computed now). Same Lean sources + same question => same output (the runner is deterministic)."""
    fp = lean_fingerprint()
    key = hashlib.sha256(json.dumps([fp, mod, q["act"], q.get("situation", {}), q.get("params", {}), q.get("clause")],
                                    sort_keys=True, ensure_ascii=False).encode("utf-8")).hexdigest()
    st = get_store()
    hit = st.cached_answer(key)
    if hit is not None:
        return hit, fp[:12]
    if AUTH_REQUIRED and ASK_RATE:   # fairness: one account cannot take every Lean slot with new questions
        k = "ask:" + actor()
        if ASK_LIMITER.blocked(k):
            raise RateLimited("tài khoản này đã hỏi %d câu mới trong một phút; câu đã hỏi rồi vẫn trả lời ngay" % ASK_RATE)
        ASK_LIMITER.fail(k)
    with slot(LEAN_SLOTS, "Lean"):
        res = ASK.ask_many(mod, [q])[0]
    st.save_answer(key, mod, res)
    return res, None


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


def norm_words(mod):
    """{module norm id: readout entry (sentence, quote, source)} for a module with a reading page; {} otherwise."""
    name = ASK.all_modules()[mod].get("module")
    if not name:
        return {}
    try:
        d = RO.readout(name)
    except (ValueError, RuntimeError):
        return {}
    out = {}
    for n in d["norms"]:
        out["Điều %d:%s" % (n["article"], n["id"])] = n
        out[n["id"]] = n
    return out


def ask_home():
    tiles = "".join('<a class=tile href="/ask/%s"><b>%s</b><span class=muted>Hỏi bằng lời hoặc chọn sự kiện</span></a>'
                    % (k, E(v["title"])) for k, v in sorted(ASK.all_modules().items()))
    return page("Hỏi tình huống", "<h1>Hỏi một tình huống</h1><p class=lead>Chọn văn bản. Bạn mô tả tình huống; công cụ cho biết "
                "bản mã hóa của văn bản nói gì: cấm, bắt buộc, được phép, mâu thuẫn, không norm nào áp dụng, không biết hay "
                "ngoài phạm vi, kèm điều khoản. <a href='/help'>Cách đọc kết quả</a></p><div class=grid>%s</div>" % tiles,
                active="/ask")


def verdict_html(mod, act, out, gl):
    res, sc, a = out["res"], out["res"]["scope"], out["res"]["answer"]
    words = norm_words(mod)
    h = ""
    if sc["kind"] == "outOfScope":
        why = sc.get("reason") or "Điều này không có norm nào trong bản mã hóa."
        h += ('<div class="verdict v-out"><div class=big>NGOÀI PHẠM VI</div><p>Khoản <b>%s</b> không được mã hóa nên công cụ không '
              'trả lời về nó. Lý do: %s</p><p class=small>Đây không phải câu trả lời về luật.</p></div>') % (E(sc["clause"]), E(why))
    elif a["kind"] == "unknown":
        miss = "".join("<li><b>%s</b> <span class=id>%s</span></li>" % (E(P.short(gl.get(m, m.replace("_", " ")))), E(m))
                       for m in a["missing"])
        hidden = "".join('<input type=hidden name="%s:%s" value="%s">' % (kind, E(k), E(v))
                         for kind, bucket in (("s", out["q"]["situation"]), ("p", out["q"]["params"])) for k, v in bucket.items())
        again = ('<form method=post action="/ask/%s" data-wait="Lean đang tính…"><input type=hidden name=act value="%s">%s'
                 '<input type=hidden name=clause value="%s"><input type=hidden name=assume_normal value=1>'
                 '<button>Dùng giá trị bình thường cho các sự kiện còn trống</button></form>') % (
            mod, E(act), hidden, E(out["q"].get("clause") or "")) if mod == "law44" else ""
        h += ('<div class="verdict v-unk"><div class=big>KHÔNG BIẾT</div><p>Các norm của hành vi này cần biết thêm %d sự kiện mà '
              'bạn chưa chọn. Hệ thống không tự đoán. Chọn chúng ở bảng dưới, hoặc dùng giá trị bình thường.</p>%s'
              '<details><summary>Các sự kiện còn thiếu</summary><ul class=fact>%s</ul></details></div>') % (len(a["missing"]), again, miss)
    elif a["kind"] == "malformed":
        h += '<div class="verdict v-unk"><div class=big>KHÔNG CHẠY ĐƯỢC</div><p>%s</p></div>' % E(a["why"])
    else:
        css, big, meaning = VERDICT[a["status"]]
        h += '<div class="verdict v-%s"><div class=big>%s</div><p>%s</p></div>' % (css, big, meaning)
        if res["applying"]:
            items = []
            for n in res["applying"]:
                w = words.get(n["id"], {})
                items.append("<li>%s <b>%s</b> <span class=muted>· %s</span>%s</li>" % (
                    mod_badge(n["modality"]), E(w.get("sentence") or n["id"]), E(n["source"]),
                    '<div class=law>«%s»</div>' % E(w["quote"]) if w.get("quote") else ""))
            h += "<h3>Vì sao: các norm áp dụng</h3><ul>%s</ul>" % "".join(items)
        if a["status"] == "noNormApplies":
            entry = next(e for e in ask_menu(mod)["acts"] if e["act"] == act)
            srcs = "; ".join(sorted({n["source"] for n in entry["norms"]}))
            h += ('<div class=note><b>Phạm vi.</b> Với hành vi này, bản mã hóa chỉ gồm: %s. %s</div>' % (
                E(srcs), "Khoản bạn hỏi («%s») nằm trong phần đã mã hóa." % E(sc["clause"]) if sc["kind"] == "inScope"
                else "Bạn chưa nêu khoản; ghi khoản ở ô «Khoản đang hỏi» để kiểm phạm vi."))
        elif sc["kind"] == "inScope":
            h += "<p class=small>Phạm vi: khoản «%s» có trong phần đã mã hóa.</p>" % E(sc["clause"])
    if sc["kind"] == "badClause":
        h += "<div class=note>Không đọc được khoản «%s». Viết dạng «Điều 5 khoản 3» hoặc «Điều 5 khoản 3 điểm a».</div>" % E(sc["clause"])
    if out["assumed"]:
        h += ("<details><summary>Đã dùng %d giả định «giá trị bình thường» (không phải sự kiện bạn chọn)</summary><ul>%s</ul></details>"
              % (len(out["assumed"]), "".join("<li>%s</li>" % E(x) for x in out["assumed"])))
    if out.get("proof"):
        h += '<p class="%s">🔒 %s</p>' % ("ok" if out.get("proof_ok") else "warn", E(out["proof"]))
    h += "<details><summary>Câu trả lời đầy đủ dạng chữ</summary><pre>%s</pre></details>" % E(out["text"])
    return '<div class=card><h2>Kết quả</h2>%s</div>' % h


def ask_page(mod, act=None, q=None, outcome=None, extracted=None, question="", msg=""):
    mn = ask_menu(mod)
    gl = ask_glosses(mod)
    title = ASK.all_modules()[mod]["title"]
    body = '<p class=small><a href="/ask">← các văn bản</a></p><h1>Hỏi một tình huống</h1>'
    body += '<p class=lead>%s · <span class="badge b-ok">%s</span></p>%s' % (E(title), E(status_vi(mn["status"])), msg)
    models = [m for m in LM.models()]
    if models:
        body += ('<div class=card><h2>① Mô tả tình huống bằng lời</h2><form method=post action="/ask/%s/words" '
                 'data-wait="Model đang đọc câu hỏi (1–2 phút)…"><textarea name=question rows=3 placeholder="Ví dụ: Quán nhậu bán '
                 'bia cho một học sinh 16 tuổi thì có vi phạm không?">%s</textarea><p>Model <select name=model>%s</select> '
                 '<button>Đọc câu hỏi</button></p><p class="small muted">Model chỉ đổi câu hỏi thành hành vi và sự kiện để bạn kiểm ở '
                 'bước ②. Nó không trả lời; câu trả lời do Lean tính.</p></form></div>') % (
            mod, E(question), "".join("<option>%s</option>" % E(m) for m in models))
    else:
        body += "<div class=note>Hỏi bằng lời cần model chạy trên máy (Ollama). %s Bạn vẫn chọn trực tiếp được ở dưới.</div>" % E(LM.status())
    if outcome:
        body += verdict_html(mod, act, outcome, gl)
    opts = "".join('<option value="%s"%s>%s</option>' % (E(e["act"]), " selected" if e["act"] == act else "",
                                                          E(P.short(gl[e["act"]]) if e["act"] in gl else e["act"].replace("_", " ")))
                   for e in mn["acts"])
    body += ('<div class=card><h2>② Hành vi và sự kiện</h2><form method=get action="/ask/%s"><p>Hành vi: <select name=act style="max-width:560px">'
             '<option value="">— chọn —</option>%s</select> <button class=ghost>Chọn</button></p></form>') % (mod, opts)
    entry = next((e for e in mn["acts"] if e["act"] == act), None)
    if entry is None:
        return page("Hỏi: " + title, body + "</div>", active="/ask")
    q = q or {"situation": {}, "params": {}, "clause": ""}
    ev = (extracted or {}).get("facts", {})
    body += "<p class=small>Norm của hành vi này: %s</p>" % " ".join(
        "%s <span class=muted>%s</span>" % (mod_badge(n["modality"]), E(n["source"])) for n in entry["norms"])
    rows = []
    for a in entry["atoms"]:
        bucket = q["situation"] if a["kind"] == "situation" else q["params"]
        sel = "".join('<option%s>%s</option>' % (" selected" if bucket.get(a["name"]) == lab else "", E(lab)) for lab in a["labels"])
        read = ' <div class=ev>Qwen đọc: «%s»</div>' % E(ev[a["name"]]["evidence"]) if a["name"] in ev else ""
        rows.append('<tr%s><td><b>%s</b>%s <div class=id>%s · %s</div>%s</td><td><select name="%s:%s"><option value="">'
                    '(chưa chọn)</option>%s</select></td></tr>' % (
                        " class=read" if a["name"] in ev else "", E(P.short(gl.get(a["name"], a["name"].replace("_", " ")))),
                        ' <span class="badge b-unk">khái niệm mở: bạn quyết</span>' if a["kind"] == "parameter" else "",
                        E(a["name"]), E(a["source"]), read, "s" if a["kind"] == "situation" else "p", E(a["name"]), sel))
    normal = ('<p><label><input type=checkbox name=assume_normal value=1> Sự kiện để trống lấy <b>giá trị bình thường</b> '
              '(người lớn, nơi bình thường, không lái xe…; mọi giả định dùng sẽ được ghi ra)</label></p>') if mod == "law44" else ""
    body += ('<form method=post action="/ask/%s" data-wait="Lean đang tính…"><input type=hidden name=act value="%s">'
             '<input type=hidden name=question value="%s">'
             '<table class=fact><tr><th>Sự kiện</th><th>Giá trị</th></tr>%s</table>%s'
             '<p><label>Khoản đang hỏi (không bắt buộc, để kiểm phạm vi)<br><input name=clause value="%s" placeholder="ví dụ Điều 5 khoản 2"></label></p>'
             '<p><label><input type=checkbox name=proof value=1> Kèm chứng minh: cho Lean kernel kiểm câu trả lời (thêm vài giây)</label></p>'
             '<p><button>Hỏi</button></p></form></div>') % (mod, E(act), E(question), "".join(rows), normal, E(q.get("clause") or ""))
    return page("Hỏi: " + title, body, active="/ask")


def ask_words(mod, form):
    """ADR-0040: the model reads the question into an act and facts; the form is filled for the user to check."""
    question = (form.get("question") or "").strip()
    if not question:
        return ask_page(mod)
    mn = ask_menu(mod)
    gl = ask_glosses(mod)
    model = form.get("model") or "qwen3.5:9b"
    try:
        with slot(MODEL_SLOTS, "model"):
            if form.get("act"):   # the user picked one of the other candidate acts: only the facts step runs again
                others = [x for x in (form.get("alternatives") or "").split(",") if x and x != form["act"]]
                ex = AW.extract_facts(mn, question, form["act"], gl, model, alternatives=others, act_evidence="(bạn chọn)")
                ex["act_grounded"] = True
            else:
                ex = AW.extract(mn, question, gl, model=model)
    except (TimeoutError, OSError) as e:   # a model that hangs or is down: the user picks facts by hand
        LOG.warning("model %s on %s: %s", model, mod, e)
        return ask_page(mod, None, None, question=question,
                        msg="<div class=note>Model không trả lời (%s). Hãy chọn hành vi và sự kiện ở bước ②.</div>" % E(str(e)))
    if ex["act"] is None:
        msg = ("<div class=note>Model không tìm được hành vi nào của văn bản này khớp với câu hỏi. Hãy chọn hành vi ở bước ②, "
               "hoặc hỏi lại rõ hơn.</div>")
        return ask_page(mod, None, None, question=question, msg=msg)
    dropped = (" Model còn đưa giá trị cho %d sự kiện khác nhưng câu hỏi không nói tới, nên đã bỏ trống chúng." % len(ex["dropped"])
               if ex["dropped"] else "")
    msg = ("<div class=info><b>Model đọc câu hỏi như sau.</b> Hành vi: <b>%s</b> <span class=small>(căn cứ «%s»%s)</span>; "
           "%d sự kiện có căn cứ trong câu hỏi (tô xanh ở bảng dưới).%s Hãy kiểm, sửa nếu cần, rồi bấm <b>Hỏi</b>.</div>") % (
        E(P.short(gl.get(ex["act"], ex["act"]))), E(ex["act_evidence"]), "" if ex.get("act_grounded") else "; KHÔNG có trong câu hỏi",
        len(ex["facts"]), dropped)
    if ex.get("alternatives"):
        allc = ",".join([ex["act"]] + ex["alternatives"])
        msg += "<div class=small>Hoặc ý bạn là: %s</div>" % " ".join(
            ('<form class=inline method=post action="/ask/%s/words" data-wait="Model đang đọc lại (khoảng 1 phút)…">'
             '<input type=hidden name=question value="%s"><input type=hidden name=model value="%s"><input type=hidden name=act value="%s">'
             '<input type=hidden name=alternatives value="%s"><button class=ghost>%s</button></form>') % (
                mod, E(question), E(model), E(x), E(allc), E(P.short(gl.get(x, x.replace("_", " ")))))
            for x in ex["alternatives"])
    q = {"situation": {}, "params": {}, "clause": ""}
    entry = next(e for e in mn["acts"] if e["act"] == ex["act"])
    kinds = {a["name"]: a["kind"] for a in entry["atoms"]}
    for k, v in ex["facts"].items():
        (q["situation"] if kinds.get(k) == "situation" else q["params"])[k] = v["value"]
    return ask_page(mod, ex["act"], q, extracted=ex, question=question, msg=msg)


def question_problems(entry, chosen):
    """Checks a question against the reviewed atom table in Python, before any Lean run: a made-up act, fact or value is
    refused here at no cost instead of costing a Lean process (and cannot reach the generated Lean text)."""
    atoms = {a["name"]: a for a in entry["atoms"]}
    bad = []
    for kind, bucket in (("situation", chosen["situation"]), ("parameter", chosen["params"])):
        for k, v in bucket.items():
            a = atoms.get(k)
            if a is None or a["kind"] != kind:
                bad.append("sự kiện «%s» không thuộc hành vi này" % k)
            elif v not in a["labels"]:
                bad.append("giá trị «%s» không có trong miền của «%s»" % (v, k))
    if chosen["clause"] and not CLAUSE_RE.match(chosen["clause"]):
        bad.append("khoản phải có dạng «Điều N …» (tối đa 80 ký tự sau số điều)")
    return bad


class RateLimited(Exception):
    pass


def ask_post(mod, form):
    act = form.get("act", "")
    mn = ask_menu(mod)
    entry = next((e for e in mn["acts"] if e["act"] == act), None)
    if entry is None:
        raise RequestRefused(400, "không có hành vi «%s» trong module %s" % (act, mod))
    chosen = {"id": "Q", "act": act, "clause": (form.get("clause") or "").strip() or None,
              "situation": {k[2:]: v for k, v in form.items() if k.startswith("s:") and v},
              "params": {k[2:]: v for k, v in form.items() if k.startswith("p:") and v}}
    bad = question_problems(entry, chosen)
    if bad:
        chosen["clause"] = chosen["clause"] or ""
        return ask_page(mod, act, chosen, question=(form.get("question") or "").strip(),
                        msg="<div class=err>Câu hỏi không hợp lệ, chưa chạy Lean: %s.</div>" % E("; ".join(bad)))
    q = json.loads(json.dumps(chosen))
    assumed = ASK.assume_normal(mod, entry, q) if form.get("assume_normal") and mod == "law44" else []
    try:
        res, cached = answer(mod, q)
    except ASK.LeanTimeout as e:
        LOG.warning("ask %s %s: %s", mod, act, e)
        chosen["clause"] = chosen["clause"] or ""
        return ask_page(mod, act, chosen, question=(form.get("question") or "").strip(),
                        msg="<p class=bad>KHÔNG BIẾT: %s, nên chưa có câu trả lời. Thử lại sau.</p>" % E(str(e)))
    text = ASK.render(mod, mn, q, res)
    if cached:
        text += "\n(Lấy lại kết quả đã tính cho đúng câu hỏi này, cùng mã nguồn Lean %s.)" % cached
    if assumed:
        text += "\nGIẢ ĐỊNH ĐÃ DÙNG (không phải sự kiện bạn chọn): " + "; ".join(assumed)
    out = {"res": res, "text": text, "assumed": assumed, "proof": None, "proof_ok": False, "q": chosen}
    get_store().log_ask(mod, act, (form.get("question") or "").strip() or None,
                        {"situation": q["situation"], "params": q["params"], "clause": q["clause"], "assumed": assumed}, res, text,
                        user=actor())
    if form.get("proof"):
        if res["answer"]["kind"] != "status" or res["scope"]["kind"] == "outOfScope":
            out["proof"] = "Không xuất chứng minh: chỉ làm được khi có kết quả trong phạm vi (không phải «không biết» hay «ngoài phạm vi»)."
        else:
            path = os.path.join(ASK.WORK, "proof-%s.lean" % datetime.datetime.now().strftime("%Y%m%d-%H%M%S"))
            with slot(LEAN_SLOTS, "Lean"):
                ax = ASK.proof(mod, q, res["answer"]["status"], path)
            out["proof"] = "Lean kernel đã kiểm chứng minh của câu trả lời này (tệp %s). %s" % (rel(path), ax)
            out["proof_ok"] = True
    chosen["clause"] = chosen["clause"] or ""
    return ask_page(mod, act, chosen, outcome=out, question=(form.get("question") or "").strip())


# ------------------------------------------------------------------ read what the kernel checked (readout.py)

def readable_modules():
    """{module name: ask key} for the modules that have a reading page."""
    return {v["module"]: k for k, v in ASK.all_modules().items() if v.get("module")}


def read_home():
    tiles = "".join('<a class=tile href="/read/%s"><b>%s</b><span class=muted>Kết luận, định lý kernel đã kiểm, từng điều bằng lời</span></a>'
                    % (E(m), E(ASK.all_modules()[k]["title"])) for m, k in sorted(readable_modules().items()))
    return page("Đọc kết quả", "<h1>Đọc kết quả đã kiểm bằng Lean</h1><p class=lead>Các văn bản đã dịch, đã có người duyệt và đã "
                "vào thư viện. Mỗi trang cho biết bản mã hóa nói gì, kernel đã chứng minh điều gì, và phần nào chưa mã hóa.</p>"
                "<div class=grid>%s</div>" % (tiles or "<p class=muted>Chưa có văn bản nào.</p>"), active="/read")


def read_page(name, article=None):
    d = RO.readout(name)
    key = readable_modules()[name]
    title = ASK.all_modules()[key]["title"]
    body = '<p class=small><a href="/read">← các văn bản</a></p><h1>%s</h1>' % E(title)
    body += '<p class=lead><span class="badge b-ok">%s</span> · <a href="/ask/%s">Hỏi một tình huống trên văn bản này →</a></p>' % (
        E(status_vi(d["status"])), E(key))
    if d["gate"]:
        body += "<div class=note><b>Cổng duyệt có phát hiện:</b> %s</div>" % E("; ".join(d["gate"]))
    head = " ".join(d["headline"])
    if "consistentOn" in head:
        v = ('<div class="verdict v-per"><div class=big>Không tìm thấy mâu thuẫn</div><p>Trên phần đã mã hóa, không có hai norm '
             'khắc nhau cùng áp dụng cho một tình huống. Kernel kiểm trên <b>mọi</b> tình huống có thể, không phải vài ví dụ.</p></div>')
    elif "conflict" in head.lower():
        v = '<div class="verdict v-clash"><div class=big>Có mâu thuẫn</div><p>%s</p></div>' % E(head)
    else:
        v = '<div class="verdict v-unk"><div class=big>Chưa kết luận được</div><p>%s</p></div>' % E(head)
    acts = [l for l in d["report"] if l.startswith("  · ")]
    clash = [l for l in acts if l.endswith("có cặp khắc nhau: có")]
    n_ok = sum(1 for n in d["norms"] if n["accepted"])
    arts = sorted({n["article"] for n in d["norms"]} | {RO.article_of(x["clause"]) for x in d["not_encoded"]})
    thm_ok = all(t["allowed"] for t in d["theorems"])
    body += v + '<div class=grid>'
    body += '<div class=card><h2>%d norm</h2><span class=muted>từ %d điều đã mã hóa; %d khoản để ngoài (có lý do)</span></div>' % (
        n_ok, len({n["article"] for n in d["norms"]}), len(d["not_encoded"]))
    body += '<div class=card><h2>%d định lý</h2><span class="%s">%s</span></div>' % (
        len(d["theorems"]), "ok" if thm_ok else "bad",
        "kernel đã kiểm; chỉ dùng 3 tiên đề chuẩn của Lean" if thm_ok else "có định lý dùng tiên đề ngoài danh sách cho phép")
    body += ('<div class=card><h2>%d / %d hành vi</h2><span class=warn>có thể xung đột (vừa có norm cấm vừa có norm cho phép hay '
             'bắt buộc). Với %d hành vi còn lại, «không mâu thuẫn» đúng sẵn, không phụ thuộc điều kiện.</span></div>') % (
        len(clash), len(acts), len(acts) - len(clash))
    body += "</div>"
    chips = "".join('<a class="%s" href="/read/%s?article=%d">Điều %d</a>' % ("on" if article == str(a) else "", E(name), a, a)
                    for a in arts)
    body += '<div class=card><h2>Từng điều</h2><div class=chips><a class="%s" href="/read/%s">Tất cả</a>%s</div>' % (
        "on" if article is None else "", E(name), chips)
    for a in [x for x in arts if article in (None, str(x))]:
        ns = [n for n in d["norms"] if n["article"] == a]
        ne = [x for x in d["not_encoded"] if RO.article_of(x["clause"]) == a]
        body += "<h3>Điều %d</h3>" % a
        if ns:
            body += "<table>%s</table>" % "".join(
                "<tr><td style='width:110px'>%s</td><td><b>%s</b>%s<div class=law>%s: «%s»</div></td></tr>" % (
                    mod_badge(n["modality"]), E(n["sentence"]),
                    "" if n["accepted"] else ' <span class="badge b-pro">người duyệt bác: %s</span>' % E(n["reason"]),
                    E(n["source"]), E(n["quote"])) for n in ns)
        for x in ne:
            body += '<p class=small><span class="badge b-none">không mã hóa</span> <b>%s</b>: %s</p>' % (E(x["clause"]), E(x["reason"]))
    body += "</div>"
    rows = []
    for t in d["theorems"]:
        ax = "chưa đọc được" if t["axioms"] is None else (", ".join(t["axioms"]) or "không dùng tiên đề nào")
        rows.append("<tr><td><code>%s</code></td><td>%s<details><summary>phát biểu Lean</summary><pre>%s</pre></details></td>"
                    "<td class=%s>%s</td></tr>" % (E(t["name"]), E(t["meaning"]) or '<span class=muted>(xem phát biểu)</span>',
                                                  E(t["statement"]), "ok" if t["allowed"] else "bad", E(ax)))
    body += ("<div class=card><h2>Kernel đã chứng minh</h2><p class=muted>Mỗi định lý được Lean kernel kiểm khi build. Chỉ được "
             "dùng các tiên đề chuẩn propext, Classical.choice, Quot.sound; không sorry, không native_decide.</p>"
             "<table><tr><th>Định lý</th><th>Nghĩa</th><th>Tiên đề</th></tr>%s</table>"
             "<details><summary>Báo cáo đầy đủ của Lean (analyzeReport)</summary><pre>%s</pre></details></div>") % (
        "".join(rows), E("\n".join(d["report"])))
    return page("Đọc: " + name, body, active="/read")


class RequestRefused(Exception):
    def __init__(self, code, message):
        super().__init__(message)
        self.code, self.message = code, message


def _hostname(netloc):
    return (urllib.parse.urlsplit("//" + netloc).hostname or "") if netloc else ""


def check_request(headers, post):
    """Refuse requests not addressed to this machine (DNS rebinding) and POSTs sent by another site (CSRF).
    A POST without an Origin header (curl, scripts) is allowed: browsers always send one on a cross-site POST."""
    if _hostname(headers.get("Host", "")) not in ALLOWED_HOSTS:
        raise RequestRefused(403, "Máy chủ không nhận yêu cầu gửi tới tên này.")
    if post:
        try:
            n = int(headers.get("Content-Length") or 0)
        except ValueError:
            raise RequestRefused(400, "Content-Length không hợp lệ.")
        if n < 0 or n > MAX_BODY:
            raise RequestRefused(413, "Dữ liệu gửi lên quá lớn (tối đa %d MB)." % (MAX_BODY // (1024 * 1024)))
        origin = headers.get("Origin")
        if origin == "null" and headers.get("Sec-Fetch-Site") == "same-origin":
            origin = None   # some browsers send «null» for a same-site form post; the browser itself says it is same-origin
        if origin is not None and _hostname(urllib.parse.urlsplit(origin).netloc) not in ALLOWED_HOSTS:
            raise RequestRefused(403, "Từ chối: yêu cầu gửi từ trang khác (%s)." % origin)


class Server(ThreadingHTTPServer):
    """One thread per connection, but at most MAX_CONNECTIONS at once: past that the client gets 503 at once instead of a
    thread. Each connection must send its request within CONN_TIMEOUT seconds (Handler.timeout)."""
    daemon_threads = True

    def __init__(self, addr, handler, max_connections=MAX_CONNECTIONS):
        super().__init__(addr, handler)
        self.slots = threading.BoundedSemaphore(max_connections)

    def process_request(self, request, client_address):
        if not self.slots.acquire(blocking=False):
            LOG.warning("connection from %s refused: %d connections open", client_address[0], MAX_CONNECTIONS)
            try:
                request.sendall(b"HTTP/1.0 503 Service Unavailable\r\nContent-Type: text/plain; charset=utf-8\r\n"
                                b"Retry-After: 30\r\nConnection: close\r\n\r\nMay chu dang qua tai, thu lai sau.\n")
            except OSError:
                pass
            self.shutdown_request(request)
            return
        super().process_request(request, client_address)

    def process_request_thread(self, request, client_address):
        try:
            super().process_request_thread(request, client_address)
        finally:
            self.slots.release()


class Handler(BaseHTTPRequestHandler):
    timeout = CONN_TIMEOUT
    def send_html(self, text, code=200):
        b = text.encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(b)))
        for k, v in SECURITY_HEADERS.items():
            self.send_header(k, v)
        self.end_headers()
        self.wfile.write(b)

    def redirect(self, to, cookie=None):
        self.send_response(303)
        self.send_header("Location", to)
        if cookie:
            self.send_header("Set-Cookie", cookie)
        self.end_headers()

    # ---- accounts (ADR-0042)

    def session_cookie(self, token, max_age):
        return "%s=%s; HttpOnly; SameSite=Strict; Path=/; Max-Age=%d%s" % (AU.COOKIE, token, max_age, "; Secure" if SECURE_COOKIES else "")

    def find_user(self):
        """The account of this request: the person at the machine when login is off, else the one behind the cookie."""
        if not AUTH_REQUIRED:
            return LOCAL_USER
        tok = AU.token_from_cookie(self.headers.get("Cookie"))
        return get_store().session_user(AU.token_hash(tok)) if tok else None

    def gate(self, method, path):
        """Answers and returns True when the request may not go on (login needed or role too low)."""
        if path in ("/login", "/reset", "/forgot") or (path == "/healthz" and method == "GET") or (path == "/logout" and method == "POST"):
            return False
        if self.user is None:
            nxt = self.path if method == "GET" else "/"
            self.redirect("/login?next=" + urllib.parse.quote(AU.safe_next(nxt), safe="/"))
            return True
        need = "admin" if path.startswith("/admin") else "review" if (path in ("/docs", "/upload") or path.startswith("/d/")) else "ask"
        if not AU.has_role(self.user, need):
            audit("denied", path, "cần vai %s, có vai %s" % (need, self.user["role"]))
            self.send_html(page("Không đủ quyền", "<p class=bad>Tài khoản của bạn (vai «%s») không dùng được trang này; cần vai «%s».</p>"
                                % (E(AU.ROLE_VI[self.user["role"]]), E(AU.ROLE_VI[need]))), 403)
            return True
        return False

    def do_login(self):
        f = self.form()
        name, nxt = (f.get("name") or "").strip(), AU.safe_next(f.get("next"))
        keys = ("user:" + name.lower(), "ip:" + self.client_address[0])
        if LIMITER.blocked(*keys):
            get_store().audit(name, "login-blocked", self.client_address[0], None)
            return self.send_html(login_page(nxt, "<div class=err>Sai quá nhiều lần: tài khoản này tạm khóa đăng nhập 15 phút. "
                                                  "Cần giúp thì bấm «Quên mật khẩu?».</div>", name), 429)
        u = AU.check_login(get_store(), name, f.get("password") or "")
        if u is None:
            LIMITER.fail(*keys)
            get_store().audit(name, "login-fail", self.client_address[0], None)
            left = LIMITER.remaining(*keys)
            return self.send_html(login_page(nxt, '<div class=err>Sai tên đăng nhập hoặc mật khẩu. %s</div>' % (
                "Còn %d lần thử trước khi bị khóa 15 phút." % left if left else "Đã hết lượt thử: tạm khóa 15 phút."), name), 401)
        LIMITER.clear(*keys)
        tok = AU.new_token()
        get_store().create_session(AU.token_hash(tok), u["name"], SESSION_HOURS)
        get_store().audit(u["name"], "login", self.client_address[0], None)
        self.redirect(nxt, self.session_cookie(tok, SESSION_HOURS * 3600))

    def do_forgot(self):
        """Records «I forgot my password» for the administrator. The answer is the same whether or not the name exists."""
        f = self.form()
        name, ip = (f.get("name") or "").strip(), "req:" + self.client_address[0]
        if LIMITER.blocked(ip):
            return self.send_html(forgot_page("<div class=err>Quá nhiều yêu cầu. Thử lại sau 15 phút.</div>"), 429)
        LIMITER.fail(ip)   # a few requests per address per window, whatever the name
        if re.fullmatch(r"[A-Za-z0-9._-]{1,40}", name) and get_store().request_reset(name):
            get_store().audit(name, "reset-requested", self.client_address[0], None)
        self.send_html(forgot_page("<div class=ok><b>Đã ghi nhận.</b> Nếu tên đăng nhập có thật, quản trị sẽ thấy yêu cầu và gửi liên kết "
                                   "đặt lại cho bạn. Liên hệ quản trị nếu cần gấp.</div>"))

    def do_admin_reset(self):
        """The administrator makes the one-time link for an account (shown once, never stored in clear)."""
        name = (self.form().get("name") or "").strip()
        if not get_store().user(name):
            return self.send_html(admin_page(), 404)
        tok = AU.new_token()
        get_store().create_reset(AU.token_hash(tok), name, 60)
        get_store().close_reset_requests(name)
        audit("reset-link-made", name, "60 phút")
        host = self.headers.get("Host", "127.0.0.1")
        scheme = "https" if SECURE_COOKIES else "http"
        self.send_html(reset_link_page(name, "%s://%s/reset?token=%s" % (scheme, host, tok)))

    def do_reset(self):
        """Sets a new password from a one-time link made by the administrator (`auth.py reset NAME`)."""
        f = self.form()
        tok, ip = f.get("token") or "", "ip:" + self.client_address[0]
        if LIMITER.blocked(ip):
            return self.send_html(login_page("/", "<p class=bad>Quá nhiều lần thử. Thử lại sau 15 phút.</p>"), 429)
        name = get_store().reset_user(AU.token_hash(tok))
        if not name:
            LIMITER.fail(ip)
            return self.send_html(login_page("/", "<p class=bad>Liên kết không dùng được: đã dùng, hết hạn hoặc sai.</p>"), 400)
        pw = f.get("password") or ""
        why = "hai lần nhập mật khẩu khác nhau" if pw != f.get("password2") else AU.password_problem(pw, name)
        if why:
            return self.send_html(reset_page(tok, "<p class=bad>%s.</p>" % E(why)), 400)
        if not get_store().use_reset(AU.token_hash(tok)):   # two people with the same link: only one wins
            return self.send_html(login_page("/", "<p class=bad>Liên kết vừa được dùng.</p>"), 400)
        get_store().update_user(name, pw=AU.hash_password(pw))   # ends every session of the account
        get_store().audit(name, "password-reset", self.client_address[0], None)
        self.redirect("/login?done=1")

    def do_account(self):
        """A signed-in user changes their own password; the current one is required."""
        f = self.form()
        u = self.user
        if u is LOCAL_USER:
            return self.send_html(account_page("<p class=note>Chạy không đăng nhập: chưa có tài khoản.</p>"), 400)
        if LIMITER.blocked("user:" + u["name"].lower()):
            return self.send_html(account_page("<p class=bad>Sai quá nhiều lần. Thử lại sau 15 phút.</p>"), 429)
        full = get_store().user(u["name"])
        if not AU.verify_password(f.get("current") or "", full["pw"]):
            LIMITER.fail("user:" + u["name"].lower())
            get_store().audit(u["name"], "password-change-fail", None, None)
            return self.send_html(account_page("<p class=bad>Mật khẩu hiện tại sai.</p>"), 400)
        pw = f.get("password") or ""
        why = "hai lần nhập mật khẩu mới khác nhau" if pw != f.get("password2") else AU.password_problem(pw, u["name"])
        if why:
            return self.send_html(account_page("<p class=bad>%s.</p>" % E(why)), 400)
        get_store().update_user(u["name"], pw=AU.hash_password(pw))   # ends all sessions, this one included
        tok = AU.new_token()
        get_store().create_session(AU.token_hash(tok), u["name"], SESSION_HOURS)
        get_store().audit(u["name"], "password-change", None, None)
        self.send_response(303)
        self.send_header("Location", "/account?ok=1")
        self.send_header("Set-Cookie", self.session_cookie(tok, SESSION_HOURS * 3600))
        self.end_headers()

    def do_logout(self):
        tok = AU.token_from_cookie(self.headers.get("Cookie"))
        if tok:
            get_store().delete_session(AU.token_hash(tok))
        get_store().audit(actor(), "logout", None, None)
        self.redirect("/login", self.session_cookie("", 0))

    def form(self):
        n = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(n)
        ctype = self.headers.get("Content-Type", "")
        if ctype.startswith("multipart/form-data"):
            return parse_multipart(ctype, body)
        return {k: v[0] for k, v in urllib.parse.parse_qs(body.decode("utf-8")).items()}

    def log_message(self, fmt, *args):   # access log goes to the log file, not the console
        LOG.info("%s %s", self.address_string(), fmt % args)

    def fail(self, e):
        """Show a short message; the traceback goes to the server console only."""
        if isinstance(e, RequestRefused):
            LOG.warning("refused %s %s: %s", self.command, self.path, e.message)
            return self.send_html(page("Lỗi", "<p class=bad>%s</p>" % E(e.message)), e.code)
        if isinstance(e, RateLimited):
            return self.send_html(page("Chậm lại", "<div class=err>Hỏi nhanh quá: %s. Thử lại sau một phút.</div>" % E(str(e))), 429)
        if isinstance(e, ST.QueueFull):
            return self.send_html(page("Bận", "<p class=bad>Máy chủ đang bận: %s. Thử lại sau vài phút.</p>" % E(str(e))), 503)
        ref = uuid.uuid4().hex[:8]
        LOG.error("error %s on %s %s", ref, self.command, self.path, exc_info=True)
        sys.stderr.write("[web error %s] %s %s\n%s\n" % (ref, self.command, self.path, traceback.format_exc()))
        self.send_html(page("Lỗi", "<p class=bad>Có lỗi bên trong máy chủ (mã %s). Chi tiết in ở cửa sổ chạy "
                                  "<code>web.py</code>.</p>" % ref), 500)

    def do_GET(self):
        try:
            check_request(self.headers, post=False)
            u = urllib.parse.urlparse(self.path)
            CTX.user = self.user = self.find_user()
            if not self.gate("GET", u.path):
                self.route_get(u)
        except Exception as e:   # noqa: BLE001
            self.fail(e)

    def do_POST(self):
        try:
            check_request(self.headers, post=True)
            path = urllib.parse.urlparse(self.path).path
            CTX.user = self.user = self.find_user()
            if not self.gate("POST", path):
                self.route_post(path)
        except Exception as e:   # noqa: BLE001
            self.fail(e)

    def route_get(self, u):
        p, q = u.path, urllib.parse.parse_qs(u.query)
        if p == "/":
            return self.send_html(home_page())
        if p == "/ask":
            return self.send_html(ask_home())
        if p == "/docs":
            return self.send_html(docs_page())
        if p == "/help":
            return self.send_html(help_page())
        if p == "/history":
            return self.send_html(history_page())
        if p == "/login":
            done = "<p class=ok>Đã đặt mật khẩu mới. Hãy đăng nhập.</p>" if "done" in q else ""
            return self.send_html(login_page(AU.safe_next(q.get("next", ["/"])[0]), done))
        if p == "/forgot":
            return self.send_html(forgot_page())
        if p == "/reset":
            tok = q.get("token", [""])[0]
            if not get_store().reset_user(AU.token_hash(tok)):
                return self.send_html(login_page("/", "<p class=bad>Liên kết không dùng được: đã dùng, hết hạn hoặc sai. "
                                                 "Nhờ quản trị tạo liên kết mới.</p>"), 400)
            return self.send_html(reset_page(tok))
        if p == "/account":
            return self.send_html(account_page("<p class=ok>Đã đổi mật khẩu. Các nơi khác đã bị đăng xuất.</p>" if "ok" in q else ""))
        if p == "/admin":
            return self.send_html(admin_page())
        if p == "/healthz":
            h = health() if AU.has_role(self.user, "admin") else {"ok": health()["ok"]}
            b = json.dumps(h, ensure_ascii=False, indent=1).encode("utf-8")
            self.send_response(200 if h["ok"] else 503)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(b)))
            self.end_headers()
            return self.wfile.write(b)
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
            res = get_store().job(q["job"][0])["result"]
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
        if p == "/login":
            return self.do_login()
        if p == "/logout":
            return self.do_logout()
        if p == "/reset":
            return self.do_reset()
        if p == "/forgot":
            return self.do_forgot()
        if p == "/admin/reset":
            return self.do_admin_reset()
        if p == "/account":
            return self.do_account()
        m = re.match(r"^/ask/([\w-]+)/words$", p)
        if m and m.group(1) in ASK.all_modules():
            return self.send_html(ask_words(m.group(1), self.form()))
        m = re.match(r"^/ask/([\w-]+)$", p)
        if m and m.group(1) in ASK.all_modules():
            return self.send_html(ask_post(m.group(1), self.form()))
        if p == "/upload":
            f = self.form()
            try:
                slug = create_doc(f)
            except ValueError as e:
                return self.send_html(docs_page('<div class=note>Không nhận tệp: %s</div>' % E(str(e))), 400)
            audit("upload", slug, f.get("doc_id"))
            return self.redirect("/d/%s" % slug)
        m = re.match(r"^/d/([\w-]+)/a/(\d+)/(paste|model)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug, n, how = m.group(1), int(m.group(2)), m.group(3)
            f = self.form()
            if how == "paste":
                save_translation(slug, n, f.get("answer", ""), "dán tay: " + f.get("origin", "?").strip())
                audit("translation-paste", "%s/%d" % (slug, n), f.get("origin", "?").strip())
                return self.redirect("/d/%s/a/%d" % (slug, n))
            audit("translation-model", "%s/%d" % (slug, n), f.get("model"))
            jid = start_job("dịch Điều %d bằng %s" % (n, f.get("model")), lambda: model_job(slug, n, f.get("model")))
            return self.redirect("/d/%s/a/%d?job=%s" % (slug, n, jid))
        m = re.match(r"^/d/([\w-]+)/r/(\d+)$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug, n = m.group(1), int(m.group(2))
            f = self.form()
            if AUTH_REQUIRED:   # the reviewer on the sheet is the logged-in account, never typed text
                f["reviewer"] = self.user["display"] or self.user["name"]
            problems = save_review(slug, n, f)
            audit("review", "%s/%d" % (slug, n), "%d vấn đề" % len(problems))
            if problems:
                return self.send_html(review_page(slug, n, '<p class=bad>Phiếu chưa xong (%d vấn đề), xem bên dưới.</p>' % len(problems)))
            return self.redirect("/d/%s" % slug)
        m = re.match(r"^/d/([\w-]+)/promote$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug = m.group(1)
            audit("promote", slug)
            jid = start_job("đưa %s vào thư viện (lake build)" % slug, lambda: promote_job(slug))
            return self.redirect("/d/%s/promote?job=%s" % (slug, jid))
        m = re.match(r"^/d/([\w-]+)/lean$", p)
        if m and os.path.isdir(doc_dir(m.group(1))):
            slug = m.group(1)
            audit("lean-draft", slug)
            jid = start_job("Lean trên bản nháp %s" % slug, lambda: run_lean_job(slug))
            return self.redirect("/d/%s/lean?job=%s" % (slug, jid))
        self.send_html(page("Không có", "<p>Không có trang này</p>"), 404)


def setup_logging(data_dir):
    os.makedirs(os.path.join(data_dir, "logs"), exist_ok=True)
    h = logging.handlers.RotatingFileHandler(os.path.join(data_dir, "logs", "web.log"), maxBytes=5_000_000,
                                             backupCount=5, encoding="utf-8")
    h.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(threadName)s %(message)s"))
    LOG.setLevel(logging.INFO)
    LOG.handlers[:] = [h]


def main(argv=None):
    global WORK, STORE, LEAN_SLOTS, ASK_RATE, ASK_LIMITER, AUTH_REQUIRED, SECURE_COOKIES, SESSION_HOURS, RETENTION_DAYS
    env = os.environ.get
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--host", default=env("LEXPROOF_HOST", "127.0.0.1"))
    ap.add_argument("--port", type=int, default=int(env("LEXPROOF_PORT", "8765")))
    ap.add_argument("--data-dir", default=env("LEXPROOF_DATA", WORK), help="work files, SQLite store and logs")
    ap.add_argument("--workers", type=int, default=int(env("LEXPROOF_WORKERS", "1")), help="background jobs at once")
    ap.add_argument("--max-queue", type=int, default=int(env("LEXPROOF_MAX_QUEUE", "8")), help="jobs allowed to wait")
    ap.add_argument("--max-connections", type=int, default=int(env("LEXPROOF_MAX_CONNECTIONS", "64")),
                    help="HTTP connections at once; more get 503")
    ap.add_argument("--ask-rate", type=int, default=int(env("LEXPROOF_ASK_RATE", "20")),
                    help="new questions per account per minute when login is on (0: no limit)")
    # one question = one Lean process, about 280 MB and one core for about 4.5 s (measured 2026-12-19): by default a third
    # of the logical processors, between 2 and 6
    auto_slots = max(2, min(6, (os.cpu_count() or 2) // 3))
    ap.add_argument("--lean-slots", type=int, default=int(env("LEXPROOF_LEAN_SLOTS", str(auto_slots))),
                    help="questions computed at once (default: a third of the CPUs, 2 to 6)")
    ap.add_argument("--backup-hours", type=float, default=float(env("LEXPROOF_BACKUP_HOURS", "24")),
                    help="copy the store every N hours into backups/ (0: never)")
    ap.add_argument("--require-login", action="store_true", help="accounts needed even on 127.0.0.1 (always on for other hosts)")
    ap.add_argument("--secure-cookies", action="store_true", help="mark the session cookie Secure (use behind HTTPS)")
    ap.add_argument("--retention-days", type=int, default=int(env("LEXPROOF_RETENTION_DAYS", "90")),
                    help="delete questions older than this many days")
    ap.add_argument("--session-hours", type=int, default=int(env("LEXPROOF_SESSION_HOURS", "12")))
    ap.add_argument("--allow-remote", action="store_true", help="serve on a non-loopback address (ADR-0041)")
    ap.add_argument("--allow-host", action="append", default=[], help="extra Host name to answer to (repeatable)")
    a = ap.parse_args(argv)
    sys.stdout.reconfigure(encoding="utf-8")
    if a.host not in LOCAL_HOSTS and not a.allow_remote:
        ap.error("--host %s không phải địa chỉ trên máy: cần --allow-remote (xem ADR-0041; chưa có đăng nhập)" % a.host)
    ALLOWED_HOSTS.update(a.allow_host)
    WORK = os.path.abspath(a.data_dir)
    os.makedirs(WORK, exist_ok=True)
    setup_logging(WORK)
    STORE = ST.Store(os.path.join(WORK, "lexproof.db"), workers=a.workers, max_queue=a.max_queue)
    LEAN_SLOTS = threading.BoundedSemaphore(a.lean_slots)
    ASK_RATE, ASK_LIMITER = a.ask_rate, AU.LoginLimiter(max_fails=max(1, a.ask_rate), window=60)
    AUTH_REQUIRED = a.require_login or a.host not in LOCAL_HOSTS
    SECURE_COOKIES, SESSION_HOURS, RETENTION_DAYS = a.secure_cookies, a.session_hours, a.retention_days
    if AUTH_REQUIRED and not any(u["role"] == "admin" and not u["disabled"] for u in STORE.users()):
        ap.error("cần đăng nhập nhưng chưa có tài khoản quản trị: chạy "
                 "`python pipeline/auth.py create TEN --role admin --data-dir %s`" % WORK)

    def retention():   # privacy: questions are kept RETENTION_DAYS days; runs at start and then daily
        while True:
            try:
                n = STORE.purge_asks(RETENTION_DAYS)
                LOG.info("retention: %d questions older than %d days deleted", n, RETENTION_DAYS)
            except Exception:   # noqa: BLE001
                LOG.error("retention failed", exc_info=True)
            time.sleep(24 * 3600)
    threading.Thread(target=retention, daemon=True).start()

    def backups():   # one copy at start, then every N hours; a failed copy is logged, never fatal
        while a.backup_hours > 0:
            try:
                LOG.info("backup %s", STORE.backup(os.path.join(WORK, "backups")))
            except Exception:   # noqa: BLE001
                LOG.error("backup failed", exc_info=True)
            time.sleep(a.backup_hours * 3600)
    threading.Thread(target=backups, daemon=True).start()
    srv = Server((a.host, a.port), Handler, max_connections=a.max_connections)

    def warm():   # the reading data needs one Lean run per module (about 25 s): do it before the first visitor asks
        for name in readable_modules():
            try:
                RO.readout(name)
            except Exception:   # noqa: BLE001 - shown on the page when it is opened
                LOG.warning("warm-up of %s failed", name, exc_info=True)
    threading.Thread(target=warm, daemon=True).start()

    def stop(signum, frame):   # SIGTERM (service manager, container stop): finish the current request, then exit
        LOG.info("signal %s: stopping", signum)
        threading.Thread(target=srv.shutdown, daemon=True).start()
    signal.signal(signal.SIGTERM, stop)

    LOG.info("start commit=%s host=%s port=%d data=%s workers=%d max_queue=%d interrupted_at_start=%d",
             git_commit(), a.host, a.port, WORK, a.workers, a.max_queue, STORE.interrupted_at_start)
    if a.host not in LOCAL_HOSTS and not a.secure_cookies:
        print("CẢNH BÁO: đang mở ở %s bằng HTTP thường: mật khẩu đi qua mạng không mã hóa. Đặt sau HTTPS rồi thêm --secure-cookies." % a.host)
    print("LexProof web: http://%s:%d (Ctrl+C để dừng). Dữ liệu và log: %s" % (a.host, a.port, WORK))
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        srv.server_close()
        STORE.close()
        LOG.info("stopped")


if __name__ == "__main__":
    main()
