# -*- coding: utf-8 -*-
"""Run 8 metric (pre-registered in README.md): does the model give each unit the modalities the reviewer accepted?
UNTRUSTED measurement tool.

    python eval/localmodel/modality.py OUT_DIR [OUT_DIR ...]

For every unit (source) that has norms in the accepted translation of an article, the unit counts as matched when the
SET of modalities of the model's norms with that source equals the set of the accepted ones. Units the model encoded
but the reviewer did not are counted apart («thừa»). Reads articleN.compiled.json when present (schema v5), else
articleN.json. Says nothing about conditions: a matched modality can still sit on a wrong condition.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
from bench import ACCEPTED   # noqa: E402

TARGET = (12, 14, 15, 16, 17, 18)   # the articles run 7 got wrong


def units(norms):
    out = {}
    for x in norms:
        out.setdefault(x["source"], set()).add(x["modality"])
    return out


def load(out_dir, n):
    for name in ("article%d.compiled.json" % n, "article%d.json" % n):
        p = os.path.join(out_dir, name)
        if os.path.exists(p):
            text = open(p, encoding="utf-8").read()
            m = re.search(r"\{.*\}", text, re.S)
            try:
                return json.loads(m.group(0) if m else text).get("norms", [])
            except ValueError:
                return []
    return None


def measure(out_dir):
    rows = []
    for n, f in ACCEPTED.items():
        mine = load(out_dir, n)
        if mine is None:
            continue
        ref = units(json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8"))["norms"])
        got = units(mine)
        ok = sum(1 for u in ref if got.get(u) == ref[u])
        rows.append((n, ok, len(ref), len(set(got) - set(ref))))
    return rows


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    for out_dir in sys.argv[1:]:
        rows = measure(out_dir)
        print(os.path.basename(os.path.normpath(out_dir)))
        for n, ok, tot, extra in rows:
            print("  Điều %d: %d/%d%s" % (n, ok, tot, ", thừa %d đơn vị" % extra if extra else ""))
        t = [r for r in rows if r[0] in TARGET]
        print("  TỔNG %d/%d; sáu điều đích (12, 14–18) %d/%d; thừa %d đơn vị" % (
            sum(r[1] for r in rows), sum(r[2] for r in rows), sum(r[1] for r in t), sum(r[2] for r in t),
            sum(r[3] for r in rows)))


if __name__ == "__main__":
    main()
