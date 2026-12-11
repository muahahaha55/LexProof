# -*- coding: utf-8 -*-
"""Run 9, step 1 (pre-registered in README.md): label every unit of the 15 reviewed articles with the kind of rule it
states (pipeline/modstep.py), and score the labels against the reviewed translations. UNTRUSTED measurement tool.

    python eval/localmodel/modstep_eval.py MODEL [--articles 12,14]      # ask the model, write out/<model>-modstep/
    python eval/localmodel/modstep_eval.py --score OUT_DIR               # score labels already written

A reviewed unit (a «source» of the accepted translation, a branch counted as its unit) is matched when the modalities the
label stands for (modstep.MODALITIES) equal the set of modalities of its reviewed norms. Units the reviewer did not encode
are not scored here.
"""
import argparse
import json
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
sys.path.insert(0, HERE)
import translate as T     # noqa: E402
import modstep as MS      # noqa: E402
from bench import ACCEPTED, DOC   # noqa: E402

TARGET = (12, 14, 15, 16, 17, 18)


def score(out_dir):
    rows = []
    for n, f in ACCEPTED.items():
        p = os.path.join(out_dir, "article%d.labels.json" % n)
        if not os.path.exists(p):
            continue
        labels = json.load(open(p, encoding="utf-8"))
        ref = {}
        for x in json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8"))["norms"]:
            ref.setdefault(x["source"], set()).add(x["modality"])
        wrong = []
        for u, mods in ref.items():
            lab = MS.label_of(labels, u)
            if lab is None or MS.MODALITIES[lab] != mods:
                wrong.append("%s: %s (duyệt: %s)" % (u, lab, "+".join(sorted(mods))))
        rows.append((n, len(ref) - len(wrong), len(ref), wrong))
    return rows


def report(out_dir):
    rows = score(out_dir)
    for n, ok, tot, wrong in rows:
        print("Điều %d: %d/%d" % (n, ok, tot) + "".join("\n    sai " + w for w in wrong))
    t = [r for r in rows if r[0] in TARGET]
    print("TỔNG %d/%d; sáu điều đích (12, 14–18) %d/%d" % (sum(r[1] for r in rows), sum(r[2] for r in rows),
                                                        sum(r[1] for r in t), sum(r[2] for r in t)))


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("model", nargs="?")
    ap.add_argument("--articles", default=",".join(str(a) for a in ACCEPTED))
    ap.add_argument("--score")
    a = ap.parse_args()
    if a.score:
        return report(a.score)
    seg = T.load_segmented(DOC)
    out_dir = os.path.join(HERE, "out", re.sub(r"[^\w.-]", "_", a.model) + "-modstep")
    os.makedirs(out_dir, exist_ok=True)
    for n in [int(x) for x in a.articles.split(",")]:
        t0 = time.time()
        try:
            labels, raw = MS.classify(a.model, seg, n, think=False)
        except Exception as e:   # noqa: BLE001 - recorded, the run goes on (an article without labels is not scored)
            print("Điều %d: LỖI %r" % (n, e))
            continue
        with open(os.path.join(out_dir, "article%d.raw.json" % n), "w", encoding="utf-8", newline="\n") as f:
            f.write(raw)
        with open(os.path.join(out_dir, "article%d.labels.json" % n), "w", encoding="utf-8", newline="\n") as f:
            json.dump(labels, f, ensure_ascii=False, indent=1)
        print("Điều %d: %.0fs" % (n, time.time() - t0), flush=True)
    report(out_dir)


if __name__ == "__main__":
    main()
