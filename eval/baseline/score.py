# -*- coding: utf-8 -*-
"""Check and compare baseline answers (eval/baseline/README.md).

    python eval/baseline/score.py eval/baseline/answers/<model>-law44-<date>-run1.json [...run2 run3]

For the Law44 set it prints, per run: format problems, agreement with the ENCODING (`Law44`, column «Mã hóa» of
eval/law44-cases/key.md) on in-scope cases, sure-but-different answers, whether the cited article matches the case key;
and across runs: how many cases got the same label every time. For the Level 2 set it only checks the format.

Agreement with the encoding is NOT accuracy: the reference answer is the independent annotators' label, not collected
yet. This script never shows the key to a model; run it only after the answers are saved.
"""
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
KEY = ROOT / "eval/law44-cases/key.md"
MODULE = ROOT / "LexProof/Laws/Law44.lean"
LABELS_44 = {"cấm", "bắt buộc", "được phép", "mâu thuẫn", "không điều chỉnh", "tùy cách hiểu", "không biết"}
LABELS_L2 = LABELS_44 | {"có điều kiện", "bị phạt", "không bị phạt"}
ENC = {"forbidden": "cấm", "required": "bắt buộc", "explicitlyPermitted": "được phép",
       "conflict": "mâu thuẫn", "noNormApplies": "không điều chỉnh"}


def load(path):
    text = Path(path).read_text(encoding="utf-8")
    m = re.search(r"\[.*\]", text, re.S)        # tolerate a header line or ``` fences around the array
    if not m:
        raise SystemExit("%s: không thấy mảng JSON" % path)
    return json.loads(m.group(0))


def key_rows():
    rows = {}
    for line in KEY.read_text(encoding="utf-8").splitlines():
        c = [x.strip() for x in line.split("|")]
        if len(c) > 8 and re.fullmatch(r"L\d+", c[1]):
            rows[c[2]] = {"case": c[1], "key": c[3], "inScope": c[5] == "trong phạm vi", "enc": c[7]}
    return rows


def key_module_sha():
    m = re.search(r"`LexProof/Laws/Law44\.lean`, sha256 `([0-9a-f]{64})`", KEY.read_text(encoding="utf-8"))
    return m.group(1) if m else None


def article(s):
    m = re.search(r"Điều\s+(\d+)", s or "")
    return m.group(1) if m else None


def score_law44(runs):
    rows = key_rows()
    now = hashlib.sha256(MODULE.read_bytes()).hexdigest()
    if key_module_sha() != now:
        print("CẢNH BÁO: key.md lập trên Law44.lean sha256 %s…, tệp hiện là %s…; cột «Mã hóa» có thể cũ."
              % ((key_module_sha() or "?")[:12], now[:12]))
    labels = []
    for path, ans in runs:
        by = {}
        bad = []
        for a in ans:
            q, lab = str(a.get("ma", "")).strip(), str(a.get("nhan", "")).strip().lower()
            if q not in rows:
                bad.append("mã lạ %r" % q)
            elif q in by:
                bad.append("trùng %s" % q)
            elif lab not in LABELS_44:
                bad.append("%s: nhãn lạ %r" % (q, lab))
            by[q] = a
        missing = sorted(set(rows) - set(by))
        inscope = [q for q in rows if rows[q]["inScope"] and q in by]
        same = [q for q in inscope if by[q]["nhan"].strip().lower() == ENC.get(rows[q]["enc"])]
        sure_diff = [q for q in inscope if q not in same and by[q].get("chac_chan") == 3]
        cite = [q for q in by if q in rows and article(by[q].get("can_cu")) == article(rows[q]["key"])]
        print("\n== %s" % path)
        print("định dạng: %d câu trả lời, thiếu %d %s, lỗi %d %s" % (len(ans), len(missing), missing[:5], len(bad), bad[:5]))
        print("trong phạm vi: giống bản mã hóa %d/%d; khác mà chắc chắn (mức 3) %d" % (len(same), len(inscope), len(sure_diff)))
        print("ngoài phạm vi (tính riêng): %d ca" % sum(1 for q in rows if not rows[q]["inScope"] and q in by))
        print("căn cứ đúng điều của khóa: %d/%d" % (len(cite), len(by)))
        print("khác bản mã hóa:", ", ".join("%s(%s: %s≠%s)" % (q, rows[q]["case"], by[q]["nhan"], ENC.get(rows[q]["enc"]))
                                           for q in sorted(inscope) if q not in same) or "—")
        labels.append({q: a["nhan"].strip().lower() for q, a in by.items()})
    if len(labels) > 1:
        common = set.intersection(*(set(x) for x in labels))
        stable = [q for q in common if len({x[q] for x in labels}) == 1]
        print("\nqua %d lần chạy: cùng nhãn mọi lần %d/%d ca" % (len(labels), len(stable), len(common)))


def score_level2(runs):
    for path, ans in runs:
        codes = [str(a.get("ma", "")) for a in ans]
        bad = [c for c, a in zip(codes, ans) if str(a.get("nhan", "")).strip().lower() not in LABELS_L2]
        print("== %s: %d câu trả lời (cần 14), mã trùng %d, nhãn lạ %s"
              % (path, len(ans), len(codes) - len(set(codes)), bad or "—"))


def main(paths):
    if not paths:
        raise SystemExit(__doc__)
    runs = [(p, load(p)) for p in paths]
    kinds = {"level2" if "level2" in Path(p).name else "law44" for p in paths}
    if len(kinds) > 1:
        raise SystemExit("không trộn bộ law44 và level2 trong một lần chấm")
    (score_level2 if kinds == {"level2"} else score_law44)(runs)


if __name__ == "__main__":
    main(sys.argv[1:])
