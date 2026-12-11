# -*- coding: utf-8 -*-
"""Do the model's norms DECIDE like the reviewed ones? (pipeline/semdiff.py). UNTRUSTED measurement tool, added after
run 8: not a pre-registered metric of runs 1–8, reported apart from them.

    python eval/localmodel/semeq.py OUT_DIR [OUT_DIR ...]

Per article, for each act of the reviewed translation: «giống» when, in every situation over the atoms either side uses
for that act, the same modalities apply. Acts only the model uses are counted as «thừa». Reads articleN.compiled.json
when present, else articleN.json; an article whose answer cannot be read counts every reviewed act as different.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
sys.path.insert(0, HERE)
import semdiff as SD     # noqa: E402
from bench import ACCEPTED, DOC   # noqa: E402
from modality import load, TARGET   # noqa: E402


def measure(out_dir, dom):
    rows = []
    for n, f in ACCEPTED.items():
        mine = load(out_dir, n)
        if mine is None:
            continue
        ref = json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8"))["norms"]
        acts = sorted({x["act"] for x in ref})
        try:
            d = SD.diff(ref, mine, dom)
        except (KeyError, TypeError):
            d = {}
        same = [a for a in acts if d.get(a, {}).get("agree") is True]
        unk = [a for a in acts if d.get(a, {}).get("agree") is None and a in d]
        extra = sorted({x["act"] for x in mine} - set(acts))
        rows.append((n, len(same), len(acts), len(unk), len(extra)))
    return rows


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    dom = SD.domains(DOC)
    for out_dir in sys.argv[1:]:
        rows = measure(out_dir, dom)
        print(os.path.basename(os.path.normpath(out_dir)))
        print("  " + "; ".join("Đ%d %d/%d%s%s" % (n, s, t, " (?%d)" % u if u else "", " +%d" % e if e else "")
                               for n, s, t, u, e in rows))
        t = [r for r in rows if r[0] in TARGET]
        print("  TỔNG hành vi quyết định giống %d/%d; sáu điều đích %d/%d; không so được %d; hành vi thừa %d" % (
            sum(r[1] for r in rows), sum(r[2] for r in rows), sum(r[1] for r in t), sum(r[2] for r in t),
            sum(r[3] for r in rows), sum(r[4] for r in rows)))


if __name__ == "__main__":
    main()
