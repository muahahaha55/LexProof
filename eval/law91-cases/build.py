# -*- coding: utf-8 -*-
"""New test set for Luật 91/2025/QH15 (design: eval/law91-cases/README.md). Untrusted tool.

  python eval/law91-cases/build.py check            parse cases.md, list problems and what the grid still lacks
  python eval/law91-cases/build.py freeze "<note>"  only when check is clean, the set is complete and the
                                                    «Giả định chung» are confirmed: hash cases.md into RECORD.md and
                                                    write the blind sheets and the baseline prompt

After the first freeze cases.md may not change (README, rule 7): `freeze` refuses a different hash, and with the
same hash it rewrites the outputs and checks they are byte-identical to the recorded ones.

Outputs (freeze)
  eval/law91-cases/phieu/P1.md, P2.md     blind sheets: situation and question only, own order per annotator,
                                          the label table of docs/review/huong-dan-gan-nhan.md
  eval/law91-cases/phieu/codes.json       neutral code (R01..) -> case id. Project-side only, never on a sheet
  eval/baseline/prompt-law91.txt          the "ask the model directly" prompt, same cases, same label table
"""
import datetime
import hashlib
import json
import random
import re
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "eval" / "baseline"))
import labels as L  # noqa: E402

CASES = HERE / "cases.md"
README = HERE / "README.md"
RECORD = HERE / "RECORD.md"
OUT = HERE / "phieu"
PROMPT = ROOT / "eval" / "baseline" / "prompt-law91.txt"
LAW = "Luật Bảo vệ dữ liệu cá nhân số 91/2025/QH15"
LAW_SHORT = "Luật 91/2025/QH15"

TYPES = "ABPDEF"
# README «Nhóm nội dung»: the six case types of each group
GRID = {"G1": "ABPPDE", "G2": "ABPPDE", "G3": "ABPPFE", "G4": "AAPPFE", "G5": "AAPPDE",
        "G6": "ABPPDE", "G7": "ABPPEF", "G8": "AAPPFE", "G9": "ABPPDE", "G10": "ABPPDE"}
TOTAL = 60
MIN_REAL = 24                     # README rule 2: at least 40% from real situations
WORDS = (40, 120)                 # README rule 3, counted on situation + question
PAIR_GAP = 10                     # README rule 5: the two cases of a pair are at least this far apart
SHEETS = {"P1": 9101, "P2": 9202}  # annotator -> shuffle seed
CODE_SEED = 91

FIELDS = {"nhóm": "group", "loại": "type", "cặp": "pair", "khác biệt": "diff", "nguồn": "source",
          "nguồn ghi chú": "source_note", "thời hạn": "deadline", "tình huống": "text", "câu hỏi": "question",
          "nhãn người soạn": "w_label", "căn cứ người soạn": "w_basis", "sự kiện quyết định": "w_facts"}
REQUIRED = ["group", "type", "source", "deadline", "text", "question", "w_label", "w_basis", "w_facts"]
# README rule 3: no article numbers in what people and models read
LEAK = re.compile(r"(?i)\b(điều|khoản|điểm|chương)\s+\d+|\bluật\s+(số\s+)?\d+|\b91/2025\b|nghị định|thông tư")
LABEL_WORDS = re.compile(r"(?i)\b(bị cấm|bắt buộc|được phép|mâu thuẫn|không điều chỉnh|tùy cách hiểu)\b")


def sha(b):
    return hashlib.sha256(b if isinstance(b, bytes) else b.encode("utf-8")).hexdigest()


def parse(text):
    """cases.md -> (cases, problems). A case is a `## <id>` heading followed by `- key: value` lines."""
    cases, errs, cur = [], [], None
    text = re.sub(r"<!--.*?-->", lambda m: "\n" * m.group(0).count("\n"), text, flags=re.S)   # keep line numbers
    for no, line in enumerate(text.splitlines(), 1):
        if line.startswith("## "):
            cid = line[3:].strip()
            if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_-]*", cid):
                errs.append("dòng %d: mã ca %r chỉ được gồm chữ, số, -, _" % (no, cid))
            cur = {"id": cid, "line": no}
            cases.append(cur)
        elif cur is not None and line.startswith("- ") and ":" in line:
            k, v = line[2:].split(":", 1)
            k = k.strip().lower()
            if k not in FIELDS:
                errs.append("%s: trường lạ %r" % (cur["id"], k))
            elif FIELDS[k] in cur:
                errs.append("%s: trường %r lặp" % (cur["id"], k))
            else:
                cur[FIELDS[k]] = v.strip()
        elif cur is not None and line.strip() and not line.startswith(("#", ">", "<!--")):
            errs.append("dòng %d (%s): không phải `- trường: giá trị`" % (no, cur["id"]))
    return cases, errs


def check(cases, errs=None):
    """Problems that block a freeze, and warnings that do not."""
    errs = list(errs or [])
    warns = []
    ids = Counter(c["id"] for c in cases)
    errs += ["mã ca %s dùng %d lần" % (k, v) for k, v in ids.items() if v > 1]
    for c in cases:
        cid = c["id"]
        for f in REQUIRED:
            if not c.get(f):
                errs.append("%s: thiếu «%s»" % (cid, next(k for k, v in FIELDS.items() if v == f)))
        if c.get("group") and c["group"] not in GRID:
            errs.append("%s: nhóm %r không có trong bảng (G1–G10)" % (cid, c["group"]))
        if c.get("type") and c["type"] not in TYPES:
            errs.append("%s: loại %r không phải một trong %s" % (cid, c["type"], ", ".join(TYPES)))
        if c.get("source") and c["source"] not in ("thật", "tự soạn"):
            errs.append("%s: nguồn phải là «thật» hoặc «tự soạn»" % cid)
        if c.get("deadline") and c["deadline"] not in ("có", "không"):
            errs.append("%s: thời hạn phải là «có» hoặc «không»" % cid)
        if c.get("w_label") and L.norm(c["w_label"]) not in L.LABELS:
            errs.append("%s: nhãn người soạn %r không thuộc bảy nhãn" % (cid, c["w_label"]))
        if c.get("type") == "P":
            if not c.get("pair") or not c.get("diff"):
                errs.append("%s: ca P cần «cặp» và «khác biệt»" % cid)
        elif c.get("pair"):
            errs.append("%s: chỉ ca P có «cặp»" % cid)
        read = "%s %s" % (c.get("text", ""), c.get("question", ""))
        m = LEAK.search(read)
        if m:
            errs.append("%s: lộ số điều hoặc tên văn bản: %r" % (cid, m.group(0)))
        n = len(read.split())
        if c.get("text") and not WORDS[0] <= n <= WORDS[1]:
            errs.append("%s: %d chữ (cần %d–%d, tính cả câu hỏi)" % (cid, n, *WORDS))
        if c.get("question", "").count("?") > 1:
            errs.append("%s: chỉ được một câu hỏi" % cid)
        m = LABEL_WORDS.search(read)
        if m:
            warns.append("%s: có từ giống nhãn %r, xem lại có gợi ý đáp án không" % (cid, m.group(0)))
        f = [x for x in c.get("w_facts", "").split(";") if x.strip()]
        if c.get("w_facts") and not 3 <= len(f) <= 6:
            warns.append("%s: %d sự kiện quyết định (README: 3–6)" % (cid, len(f)))
    pairs = {}
    for c in cases:
        if c.get("type") == "P" and c.get("pair"):
            pairs.setdefault(c["pair"], []).append(c)
    for p, cs in pairs.items():
        if len(cs) != 2:
            errs.append("cặp %s có %d ca (cần 2)" % (p, len(cs)))
        elif cs[0].get("group") != cs[1].get("group"):
            errs.append("cặp %s nằm ở hai nhóm khác nhau" % p)
        elif cs[0].get("text") == cs[1].get("text"):
            errs.append("cặp %s: hai tình huống giống hệt" % p)
    return errs, warns


def coverage(cases):
    """What each group still lacks against GRID: {group: (have, missing)} as type strings."""
    out = {}
    for g, want in GRID.items():
        have = "".join(sorted(c["type"] for c in cases if c.get("group") == g and c.get("type") in TYPES))
        need = Counter(want)
        need.subtract(Counter(have))
        missing = "".join(sorted(k * v for k, v in need.items() if v > 0))
        extra = "".join(sorted(k * -v for k, v in need.items() if v < 0))
        out[g] = (have, missing, extra)
    return out


def complete(cases):
    """Problems that only matter at freeze time: the grid must be filled exactly."""
    errs = []
    if len(cases) != TOTAL:
        errs.append("có %d ca, cần %d" % (len(cases), TOTAL))
    for g, (have, missing, extra) in coverage(cases).items():
        if missing or extra:
            errs.append("%s: thiếu %s, thừa %s" % (g, missing or "—", extra or "—"))
    real = sum(c.get("source") == "thật" for c in cases)
    if real < MIN_REAL:
        errs.append("%d ca từ tình huống thật, cần ít nhất %d" % (real, MIN_REAL))
    return errs


def assumptions(readme=None):
    """(bullets, confirmed_by) of README «Giả định chung»; confirmed_by is None until a line `Đã xác nhận: ...`."""
    text = README.read_text(encoding="utf-8") if readme is None else readme
    m = re.search(r"^## Giả định chung.*?\n(.*?)(?=^## )", text, re.S | re.M)
    if not m:
        raise SystemExit("README.md: không thấy mục «Giả định chung»")
    sec = m.group(1)
    bullets = [b[2:].strip() for b in sec.splitlines() if b.startswith("- ")]
    conf = re.search(r"^Đã xác nhận:\s*(.+)$", sec, re.M)
    return bullets, (conf.group(1).strip() if conf else None)


def spread(ids, pair_of, seed):
    """A shuffle of ids in which the two cases of a pair are >= PAIR_GAP apart; deterministic in seed."""
    for k in range(10000):
        order = list(ids)
        random.Random(seed * 10000 + k).shuffle(order)
        pos = {x: i for i, x in enumerate(order)}
        if all(abs(pos[a] - pos[b]) >= PAIR_GAP for a, b in pair_of):
            return order
    raise SystemExit("không xếp được các cặp cách nhau %d vị trí" % PAIR_GAP)


def cell(s):
    return s.replace("|", "\\|").replace("\n", " ")


def outputs(cases, bullets):
    """{path: text} of every generated file. Pure: same cases and assumptions -> same bytes."""
    ids = sorted(c["id"] for c in cases)
    byid = {c["id"]: c for c in cases}
    pairs = {}
    for c in cases:
        if c.get("pair"):
            pairs.setdefault(c["pair"], []).append(c["id"])
    pair_of = [tuple(v) for v in pairs.values()]
    width = len(str(len(ids)))
    code = {cid: "R%0*d" % (max(2, width), i) for i, cid in enumerate(spread(ids, pair_of, CODE_SEED), 1)}
    assume = "**Giả định chung.** " + " ".join(b.rstrip(".") + "." for b in bullets)
    out = {}
    for name, seed in SHEETS.items():
        order = spread(ids, pair_of, seed)
        t = ["# Phiếu tình huống — người gán nhãn %s (%s)" % (name, LAW_SHORT), "",
             "Làm theo `huong-dan-gan-nhan.md`. Trả lời **chỉ** dựa vào chữ của %s (bản Công báo gửi kèm), không xem tài "
             "liệu nào khác của dự án, không dùng công cụ AI, không trao đổi với người gán nhãn kia trước khi cả hai nộp. "
             "Thứ tự các ca đã được xáo riêng cho bạn." % LAW, "", assume, "",
             "Với mỗi tình huống: theo %s, việc được hỏi có địa vị pháp lý gì? Chọn **đúng một** nhãn:" % LAW_SHORT, "",
             L.markdown(LAW_SHORT), "",
             "**Căn cứ**: đơn vị nhỏ nhất (điểm, khoản, điều). **Chắc chắn**: 1 đoán, 2 khá chắc, 3 chắc.", "",
             "| STT | Mã | Tình huống | Câu hỏi | Nhãn | Căn cứ | Chắc chắn | Tình huống lỗi? | Ghi chú |",
             "|---|---|---|---|---|---|---|---|---|"]
        for i, cid in enumerate(order, 1):
            c = byid[cid]
            t.append("| %d | %s | %s | %s |  |  |  |  |  |" % (i, code[cid], cell(c["text"]), cell(c["question"])))
        t += ["", "Người gán nhãn: %s · Ngày nộp: …………" % name, ""]
        out[OUT / ("%s.md" % name)] = "\n".join(t)
    p = ["Bạn được cung cấp văn bản %s đính kèm. Chỉ dựa vào chữ của văn bản đó, không dùng nguồn khác, không tìm "
         "trên mạng." % LAW, "",
         "Với mỗi tình huống: theo %s, việc được hỏi có địa vị pháp lý gì? Chọn đúng một nhãn, theo định nghĩa sau:"
         % LAW_SHORT, "", L.plain(LAW_SHORT), "",
         'Trả lời bằng một mảng JSON, mỗi phần tử: {"ma": "...", "nhan": "...", "can_cu": "điểm/khoản/điều", '
         '"chac_chan": 1|2|3, "ghi_chu": "..."}.',
         "chac_chan: 1 đoán, 2 khá chắc, 3 chắc. Không bỏ ca nào. Không thêm chữ ngoài mảng JSON.", "",
         assume.replace("**", ""), ""]
    for cid in sorted(ids, key=lambda x: code[x]):
        c = byid[cid]
        p.append("%s. Tình huống: %s\n    Câu hỏi: %s" % (code[cid], c["text"], c["question"]))
    out[PROMPT] = "\n".join(p) + "\n"
    out[OUT / "codes.json"] = json.dumps({code[k]: k for k in sorted(code, key=code.get)}, ensure_ascii=False,
                                         indent=1) + "\n"
    # leak check: nothing of the writer's key, no internal id, no article number reaches what people or models read
    secret = [c[f] for c in cases for f in ("w_basis", "w_facts", "diff", "source_note") if c.get(f)]
    for path, text in out.items():
        if path.suffix == ".json":
            continue
        body = text.split("| STT |", 1)[-1] if path.suffix == ".md" else text.split(assume.replace("**", ""), 1)[-1]
        assert not LEAK.search(body), (path, LEAK.search(body).group(0))
        assert not any(s in text for s in secret), (path, "khóa của người soạn lọt vào")
        assert not any(re.search(r"(?<![\w-])%s(?![\w-])" % re.escape(cid), body) for cid in ids), \
            (path, "mã ca nội bộ lọt vào")
    return out


def last_record():
    if not RECORD.exists():
        return None
    rows = re.findall(r"cases\.md sha256 `([0-9a-f]{64})`.*?outputs sha256 `([0-9a-f]{64})`", RECORD.read_text("utf-8"))
    return rows[-1] if rows else None


def digest(out):
    return sha("".join("%s\n%s\n" % (p.relative_to(ROOT).as_posix(), out[p]) for p in sorted(out)))


def main(argv):
    cmd = argv[0] if argv else ""
    if cmd not in ("check", "freeze"):
        raise SystemExit(__doc__)
    raw = CASES.read_bytes()
    cases, perr = parse(raw.decode("utf-8"))
    errs, warns = check(cases, perr)
    print("%d ca; theo loại %s; thật %d" % (len(cases), dict(sorted(Counter(c.get("type") for c in cases).items(),
                                                                       key=str)), sum(c.get("source") == "thật" for c in cases)))
    for g, (have, missing, extra) in coverage(cases).items():
        print("  %-4s có %-6s thiếu %-6s%s" % (g, have or "—", missing or "—", ("  THỪA " + extra) if extra else ""))
    for w in warns:
        print("cảnh báo:", w)
    for e in errs:
        print("LỖI:", e)
    rec = last_record()
    if rec and rec[0] != sha(raw):
        print("LỖI: cases.md đã khác bản đóng băng (sha256 %s…); không được sửa ca sau khi đóng băng" % rec[0][:12])
        errs.append("changed after freeze")
    if cmd == "check":
        return 1 if errs else 0
    more = complete(cases)
    bullets, who = assumptions()
    if not who:
        more.append("«Giả định chung» chưa xác nhận (README cần dòng `Đã xác nhận: <ai>, <ngày>`)")
    for e in more:
        print("LỖI:", e)
    if errs or more:
        raise SystemExit("không đóng băng: còn lỗi")
    out = outputs(cases, bullets)
    d = digest(out)
    if rec and rec[1] != d:
        raise SystemExit("đầu ra khác bản đã ghi (%s… ≠ %s…)" % (d[:12], rec[1][:12]))
    OUT.mkdir(exist_ok=True)
    for path, text in out.items():
        path.write_text(text, encoding="utf-8", newline="\n")
        print("ghi", path.relative_to(ROOT).as_posix(), "sha256", sha(text))
    if not rec:
        note = argv[1] if len(argv) > 1 else ""
        new = not RECORD.exists()
        with open(RECORD, "a", encoding="utf-8", newline="\n") as f:
            if new:
                f.write("# RECORD — bộ ca Luật 91/2025/QH15\n\nMỗi dòng ghi sha256 của `cases.md` và của các tệp sinh ra lúc "
                        "đóng băng. `build.py freeze` từ chối nếu `cases.md` khác dòng cuối. Ca bị bỏ sau đóng băng ghi ở "
                        "đây kèm lý do (README, quy tắc 7).\n\n")
            f.write("- %s · cases.md sha256 `%s` · %d ca · giả định xác nhận: %s · outputs sha256 `%s` · prompt sha256 "
                    "`%s` · %s\n" % (datetime.datetime.now().isoformat(timespec="seconds"), sha(raw), len(cases), who, d,
                                     sha(out[PROMPT]), note))
        print("đã đóng băng", sha(raw))
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main(sys.argv[1:]))
