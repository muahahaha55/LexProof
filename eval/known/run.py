# -*- coding: utf-8 -*-
"""Chạy các ca trong cases.py qua Lean (đường nháp, KHÔNG phải định lý kernel). Ghi out/<ca>-<bản>.lean, .txt và results.tsv.

    python eval/known/run.py
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "pipeline"))   # trước HERE: cả hai có run.py
import run as RUN          # noqa: E402
import translate as T      # noqa: E402
from cases import CASES    # noqa: E402

REF = re.compile(r"^Điều (\d+)(?: khoản (\d+))?(?: điểm (\S+))?$")


def seg(sources):
    """A catalog holding exactly the units the case cites."""
    arts = {}
    for s in sources:
        a, k, p = REF.match(s).groups()
        cl = arts.setdefault(int(a), {})
        if k:
            cl.setdefault(int(k), set()).update([p] if p else [])
    return {"articles": [{"id": "Điều %d" % a, "clauses": [
        {"id": "Điều %d khoản %d" % (a, k), "points": [{"id": "Điều %d khoản %d điểm %s" % (a, k, p)} for p in sorted(ps)]}
        for k, ps in sorted(cl.items())]} for a, cl in sorted(arts.items())]}


def used(c, acc):
    if isinstance(c, dict):
        if "sit" in c:
            acc.add(c["sit"])
        for k in ("and", "or"):
            for x in c.get(k, []):
                used(x, acc)
        if "not" in c:
            used(c["not"], acc)
    return acc


def lean(case, v):
    norms = [dict(x, references=[]) for x in case[v]]
    names = set()
    for x in norms:
        used(x["condition"], names)
        for e in x["exceptions"]:
            used(e, names)
    atoms = [a for a in case["atoms"] if a["name"] in names]
    assert {a["name"] for a in atoms} == names, (case["id"], v, names)
    src = [x["source"] for x in norms] + [a["source"] for a in atoms]
    data = {"doc_id": case["doc"], "doc_type": case["doc_type"], "effective": case["date"], "label": case["title"] + ", bản " + v,
            "atoms": {"situation": atoms, "parameters": []}, "norms": norms, "not_encoded": [],
            "assumptions": ([case["reading"]] if v == "N" else []) + ([case["L_note"]] if v == "L" and case.get("L_note") else [])}
    return T.to_lean(data, seg(src))


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    out = os.path.join(HERE, "out")
    os.makedirs(out, exist_ok=True)
    rows = [("ca", "bản", "kết quả", "rỗng về modality", "cặp")]
    for c in CASES:
        for v in ("L", "N", "T"):
            if not c.get(v):
                continue
            p = os.path.join(out, "%s-%s.lean" % (c["id"], v))
            with open(p, "w", encoding="utf-8", newline="\n") as f:
                f.write(lean(c, v))
            r = RUN.run_lean(p)
            with open(p[:-5] + ".txt", "w", encoding="utf-8", newline="\n") as f:
                f.write(r["stdout"] + (("\n--- stderr ---\n" + r["stderr"]) if not r["ok"] else ""))
            head = RUN.verdict(r, True)[0]
            rows.append((c["id"], v, head, "có" if r.get("vacuous") else "không",
                         "; ".join("%s × %s" % x for x in RUN.conflict_pairs(r)) if r["ok"] else r["why"]))
            print("\t".join(rows[-1]), flush=True)
    with open(os.path.join(HERE, "results.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join("\t".join(x) for x in rows) + "\n")


if __name__ == "__main__":
    main()
