# -*- coding: utf-8 -*-
"""ADR-0040: how well does the local model read a question into act and facts? UNTRUSTED measurement tool.

    python eval/askwords/run.py [--model qwen3.5:9b]

For each question of questions.json: `askwords.extract` on module law44, then compare with the expected act and the
facts the question states. Writes results.tsv (one row per question) and prints the totals. See README.md (written
before the first run) for what is counted."""
import argparse
import datetime
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
import ask as ASK        # noqa: E402
import askwords as AW    # noqa: E402
import web as W          # noqa: E402


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("--model", default="qwen3.5:9b")
    ap.add_argument("--label", default="")
    ap.add_argument("--rewrite", action="store_true", help="v3: restate the question in the law's words before picking the act")
    a = ap.parse_args(argv)
    qs = json.load(open(os.path.join(HERE, "questions.json"), encoding="utf-8"))
    mn, gl = ASK.menu("law44"), W.ask_glosses("law44")
    tot = {"act_top3": 0, "act_ok": 0, "facts": 0, "right": 0, "wrong": 0, "missed": 0, "extra": 0, "dropped": 0, "secs": 0.0}
    rows = []
    for q in qs:
        t0 = time.time()
        ex = AW.extract(mn, q["q"], gl, model=a.model, rewrite=a.rewrite)
        secs = time.time() - t0
        got = {k: v["value"] for k, v in ex["facts"].items()}
        act_ok = ex["act"] == q["act"]
        tot["act_top3"] += q["act"] in [ex["act"]] + ex.get("alternatives", [])
        right = sum(1 for k, v in q["facts"].items() if got.get(k) == v)
        wrong = sum(1 for k, v in q["facts"].items() if k in got and got[k] != v)
        missed = sum(1 for k in q["facts"] if k not in got)
        extra = sorted(k for k in got if k not in q["facts"])
        for k, v in (("act_ok", act_ok), ("facts", len(q["facts"])), ("right", right), ("wrong", wrong), ("missed", missed),
                     ("extra", len(extra)), ("dropped", len(ex["dropped"])), ("secs", secs)):
            tot[k] += v
        rows.append([q["id"], ex["act"] or "-", int(act_ok), len(q["facts"]), right, wrong, missed,
                     ";".join("%s=%s" % (k, got[k]) for k in extra), len(ex["dropped"]), "%.0f" % secs])
        print("%s act %s (%s) đúng %d/%d sai %d thiếu %d thêm %s bỏ %d %.0fs" % (
            q["id"], ex["act"], "✓" if act_ok else "✗", right, len(q["facts"]), wrong, missed, extra or "-", len(ex["dropped"]), secs))
    out = os.path.join(HERE, "results-%s-%s%s.tsv" % (a.model.replace(":", "_").replace("/", "_"), datetime.date.today().isoformat(),
                                                    "-" + a.label if a.label else ""))
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write("id\tact_got\tact_ok\tfacts\tright\twrong\tmissed\textra\tdropped\tsecs\n")
        for r in rows:
            f.write("\t".join(str(x) for x in r) + "\n")
    print("Trong 3 hành vi đề xuất có hành vi đúng: %d/%d" % (tot["act_top3"], len(qs)))
    print("TỔNG: hành vi đúng %d/%d; sự kiện đúng %d/%d, sai %d, thiếu %d; thêm %d; bỏ vì không có căn cứ %d; %.0f phút" % (
        tot["act_ok"], len(qs), tot["right"], tot["facts"], tot["wrong"], tot["missed"], tot["extra"], tot["dropped"], tot["secs"] / 60))
    return 0


if __name__ == "__main__":
    sys.exit(main())
