# -*- coding: utf-8 -*-
"""Check and compare baseline answers (eval/baseline/README.md).

    python eval/baseline/score.py eval/baseline/answers/<model>-law44-<date>-run1.json [...run2 run3]
    python eval/baseline/score.py eval/baseline/answers/<model>-law91-<date>-run1.json [...run2 run3]
    python eval/baseline/score.py --compare <A>-law91-...json <B>-law91-...json

Law 91 (protocol v2, README «Thủ tục v2»): the reference is the adjudicated gold of two independent annotators
(eval/law91-cases/gold.json), never the encoding. Per run: the primary metric (strict seven-label agreement, Wilson
95%), the secondary metrics declared in advance ((a) «được phép» merged with «không điều chỉnh», (b) only cases both
annotators agreed on at first), per case type (descriptive), minimal pairs right on both sides; across runs: label
changes, Fleiss kappa, (c) the majority label (no majority = wrong). `--compare`: exact McNemar on the primary metric.
A missing answer is wrong. Cases the annotators left unresolved («mơ hồ», gold `chuan: null`) are scored apart.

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

sys.path.insert(0, str(Path(__file__).resolve().parent))
import labels as LB  # noqa: E402
import stats as ST  # noqa: E402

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


L91 = ROOT / "eval/law91-cases"


def law91_build():
    """eval/law91-cases/build.py, loaded under its own name (eval/baseline/build.py is also called build)."""
    import importlib.util
    if "law91_build" not in sys.modules:
        spec = importlib.util.spec_from_file_location("law91_build", L91 / "build.py")
        mod = importlib.util.module_from_spec(spec)
        sys.modules["law91_build"] = mod
        spec.loader.exec_module(mod)
    return sys.modules["law91_build"]


def law91_set():
    """(codes: code -> case id, cases: id -> case dict, gold or None)."""
    B = law91_build()
    cp = B.OUT / "codes.json"
    if not cp.exists():
        raise SystemExit("bộ Luật 91 chưa đóng băng (thiếu eval/law91-cases/phieu/codes.json)")
    codes = json.loads(cp.read_text(encoding="utf-8"))
    cases, _ = B.parse(B.CASES.read_text(encoding="utf-8"))
    rec = B.last_record()
    if not rec or rec[0] != B.sha(B.CASES.read_bytes()):
        raise SystemExit("cases.md khác bản đóng băng trong RECORD.md: không chấm")
    gp = B.HERE / "gold.json"
    gold = json.loads(gp.read_text(encoding="utf-8")) if gp.exists() else None
    return codes, {c["id"]: c for c in cases}, gold


def answers91(ans, codes):
    """(code -> normalised label, format problems)."""
    by, bad = {}, []
    for a in ans:
        q, lab = str(a.get("ma", "")).strip(), LB.norm(a.get("nhan"))
        if q not in codes:
            bad.append("mã lạ %r" % q)
        elif q in by:
            bad.append("trùng %s" % q)
        elif lab not in LB.LABELS:
            bad.append("%s: nhãn lạ %r" % (q, lab))
        else:
            by[q] = lab
    return by, bad


def metrics91(by, codes, cases, gold):
    """{name: (k, n)} for one label map (code -> label). Codes without an answer count wrong."""
    ok = {}
    for q, cid in codes.items():
        g = gold.get(cid, {})
        if g.get("chuan"):
            ok[q] = by.get(q) == LB.norm(g["chuan"])
    m = {"chính (7 nhãn, chặt)": (sum(ok.values()), len(ok))}
    merged = [LB.MERGE.get(by.get(q), by.get(q)) == LB.MERGE.get(LB.norm(gold[codes[q]]["chuan"]),
                                                                  LB.norm(gold[codes[q]]["chuan"])) for q in ok]
    m["phụ (a) gộp được phép + không điều chỉnh"] = (sum(merged), len(merged))
    first = [q for q in ok if LB.norm(gold[codes[q]].get("p1")) == LB.norm(gold[codes[q]].get("p2"))]
    m["phụ (b) ca hai người thống nhất ngay"] = (sum(ok[q] for q in first), len(first))
    for t in "ABPDEF":
        qs = [q for q in ok if cases[codes[q]].get("type") == t]
        m["loại %s (mô tả)" % t] = (sum(ok[q] for q in qs), len(qs))
    qs = [q for q in ok if cases[codes[q]].get("deadline") == "có"]
    m["ca thời hạn (mô tả)"] = (sum(ok[q] for q in qs), len(qs))
    inv = {cid: q for q, cid in codes.items()}
    pairs = {}
    for cid, c in cases.items():
        if c.get("pair"):
            pairs.setdefault(c["pair"], []).append(inv[cid])
    good = [p for p in pairs.values() if all(q in ok for q in p)
            and len({LB.norm(gold[codes[q]]["chuan"]) for q in p}) == 2]
    m["cặp P đúng cả hai (cặp có hai nhãn chuẩn khác nhau)"] = (sum(all(ok[q] for q in p) for p in good), len(good))
    return m, ok


def score_law91(runs):
    codes, cases, gold = law91_set()
    if gold:
        both = [(LB.norm(g["p1"]), LB.norm(g["p2"])) for g in gold.values() if g.get("p1") and g.get("p2")]
        k = ST.cohen_kappa([a for a, _ in both], [b for _, b in both]) if both else None
        print("đáp án chuẩn: %d ca; mơ hồ %d; Cohen kappa hai người (trước thảo luận) %s"
              % (len(gold), sum(not g.get("chuan") for g in gold.values()), "—" if k is None else "%.2f" % k))
    else:
        print("CHƯA CÓ ĐÁP ÁN CHUẨN (eval/law91-cases/gold.json): chỉ kiểm định dạng và độ ổn định")
    maps = []
    for path, ans in runs:
        by, bad = answers91(ans, codes)
        missing = sorted(set(codes) - set(by))
        print("\n== %s" % path)
        print("định dạng: %d câu trả lời, thiếu %d %s, lỗi %d %s" % (len(ans), len(missing), missing[:5], len(bad), bad[:5]))
        if gold:
            m, _ = metrics91(by, codes, cases, gold)
            for name, (k, n) in m.items():
                print("  %-52s %s" % (name, ST.fmt(k, n)))
            amb = [q for q, cid in codes.items() if cid in gold and not gold[cid].get("chuan")]
            print("  mơ hồ (chấm riêng):", ", ".join("%s=%s" % (q, by.get(q, "—")) for q in sorted(amb)) or "—")
        maps.append(by)
    if len(maps) > 1:
        rows = [[mp.get(q, "(thiếu)") for mp in maps] for q in sorted(codes)]
        changed = [q for q, r in zip(sorted(codes), rows) if len(set(r)) > 1]
        k = ST.fleiss_kappa(rows)
        print("\nqua %d lần chạy: đổi nhãn %d/%d ca %s; Fleiss kappa %s"
              % (len(maps), len(changed), len(codes), changed, "—" if k is None else "%.2f" % k))
        if gold:
            maj = {q: ST.majority(r) for q, r in zip(sorted(codes), rows)}
            m, _ = metrics91({q: v for q, v in maj.items() if v}, codes, cases, gold)
            k, n = m["chính (7 nhãn, chặt)"]
            print("  phụ (c) nhãn đa số                                 %s" % ST.fmt(k, n))


def compare91(pa, pb):
    codes, cases, gold = law91_set()
    if not gold:
        raise SystemExit("chưa có đáp án chuẩn: không so được")
    _, oa = metrics91(answers91(load(pa), codes)[0], codes, cases, gold)
    _, ob = metrics91(answers91(load(pb), codes)[0], codes, cases, gold)
    b = sum(oa[q] and not ob[q] for q in oa)
    c = sum(ob[q] and not oa[q] for q in oa)
    p = ST.mcnemar_exact(b, c)
    print("A = %s: %s\nB = %s: %s" % (pa, ST.fmt(sum(oa.values()), len(oa)), pb, ST.fmt(sum(ob.values()), len(ob))))
    print("A đúng B sai %d, A sai B đúng %d; McNemar chính xác p = %.3f%s"
          % (b, c, p, "" if p <= 0.05 else " (> 0,05: không nói bên nào hơn)"))


def main(paths):
    if not paths:
        raise SystemExit(__doc__)
    if paths[0] == "--compare":
        if len(paths) != 3:
            raise SystemExit(__doc__)
        return compare91(paths[1], paths[2])
    runs = [(p, load(p)) for p in paths]
    kinds = {next((k for k in ("level2", "law91") if k in Path(p).name), "law44") for p in paths}
    if len(kinds) > 1:
        raise SystemExit("không trộn các bộ ca trong một lần chấm")
    {"level2": score_level2, "law91": score_law91, "law44": score_law44}[kinds.pop()](runs)


if __name__ == "__main__":
    main(sys.argv[1:])
