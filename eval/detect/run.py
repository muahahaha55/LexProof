# -*- coding: utf-8 -*-
"""Which translation errors does the consistency check catch? (pre-registered in README.md). UNTRUSTED measurement.

    python eval/detect/run.py [--no-lean]

For W2 runs 7, 8, 9, 11 on the 15 reviewed articles of Luật 44: the model's answers (as `translate.check` reads them) are
merged and checked by Lean through `pipeline/run.py`; each act of the reviewed translation, per article, is «sai» when the
model's norms do not decide like the reviewed ones (`semdiff`). Signals: C (the act is in a Lean conflict pair), N
(`polarity.warnings`), R (round 0 had `check` findings), D (run 9 only: run 9 and the run 10 sample decide differently);
M counts acts with no incompatible modality pair in the merged draft, where C can never fire (`not_conflict_of_noClashAct`).
Writes out/<run>/ (inputs, Lean report) and results.tsv.
"""
import argparse
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
sys.path.insert(0, os.path.join(ROOT, "eval", "localmodel"))
import semdiff as SD     # noqa: E402
import translate as T    # noqa: E402
import run as RUN        # noqa: E402
import polarity as PO    # noqa: E402
from bench import ACCEPTED, DOC, parse_compiled, findings   # noqa: E402
from disagree import disagrees   # noqa: E402

OUT = os.path.join(ROOT, "eval", "localmodel", "out")
RUNS = {7: "qwen3.5_9b-think-off-schema-closed-v4-repair2-fewshot2-rules3",
        8: "qwen3.5_9b-think-off-schema-closed-req-v5-repair2-fewshot2-rules4",
        9: "qwen3.5_9b-think-off-schema-closed-req-locked-v5-repair2-fewshot2-rules4",
        11: "qwen3.5_9b-think-off-schema-closed-req-locked-cover-v5-repair2-fewshot2-rules4"}
SAMPLE10 = "qwen3.5_9b-think-off-schema-closed-req-locked-t0.7-s1-v5-repair2-fewshot2-rules4"
CLASH = {("obligation", "prohibition"), ("prohibition", "obligation"), ("permission", "prohibition"),
         ("prohibition", "permission")}   # Core/Norm.lean `Incompatible`


def answer(run_dir, n, name):
    p = os.path.join(OUT, run_dir, name % n)
    if not os.path.exists(p):
        return None, None
    text = open(p, encoding="utf-8").read()
    try:
        return parse_compiled(text), text
    except ValueError:
        return None, text


def reviewed(n):
    return json.load(open(os.path.join(ROOT, "eval", "translate", ACCEPTED[n] + ".llm.json"), encoding="utf-8"))["norms"]


def lean_conflicts(tag, inputs, lean):
    """({(article, act)} in a conflict pair, merged norms by id, report headline)."""
    out = os.path.join(HERE, "out", tag)
    files = []
    os.makedirs(os.path.join(out, "input"), exist_ok=True)
    for n, d in inputs.items():
        p = os.path.join(out, "input", "article%d.json" % n)
        with open(p, "w", encoding="utf-8", newline="\n") as f:
            json.dump(d, f, ensure_ascii=False, indent=1)
        files.append(p)
    seg = T.load_segmented(DOC)
    seg["doc_id"] = DOC
    accepted, refused, _ = RUN.admit(files, seg)
    merged = RUN.merge(accepted) if accepted else {"norms": []}
    rep, text, head = RUN.run(DOC, files, os.path.join(out, "run"), lean=lean, today="2026-12-14")
    by_id = {x["id"]: x for x in merged["norms"]}
    flagged = set()
    for line in text.splitlines():
        m = RUN.PAIR.match(line)
        if m:
            for nid in m.groups():
                x = by_id.get(nid.strip())
                if x is not None:
                    flagged.add((int(nid.split(":")[0].split()[1]), x["act"]))
    return flagged, merged["norms"], head, len(accepted), len(refused)


def clash_acts(norms):
    acts = {}
    for x in norms:
        acts.setdefault(x["act"], set()).add(x["modality"])
    return {a for a, ms in acts.items() if any((p, q) in CLASH for p in ms for q in ms)}


def measure(run_no, lean):
    tag = "run%d" % run_no
    dom = SD.domains(DOC)
    inputs, mine, r0bad = {}, {}, set()
    for n in ACCEPTED:
        d, _ = answer(RUNS[run_no], n, "article%d.json")
        if d is not None:
            inputs[n] = d
            mine[n] = d["norms"]
        _, t0 = answer(RUNS[run_no], n, "article%d.round0.json")
        if t0 is None or findings(t0):
            r0bad.add(n)
    conf, merged, head, n_acc, n_ref = lean_conflicts(tag, inputs, lean)
    clash = clash_acts(merged)
    neg = set()
    for n, d in inputs.items():
        ids = {w[0] for w in PO.warnings(d)}
        neg |= {(n, x["act"]) for x in d["norms"] if x["id"] in ids}
    dis, sampled = set(), set()
    if run_no == 9:
        for n in ACCEPTED:
            s, _ = answer(SAMPLE10, n, "article%d.json")
            if n in mine and s is not None:
                sampled.add(n)
                try:
                    dis |= {(n, a) for a in disagrees([mine[n], s["norms"]], dom)}
                except (KeyError, TypeError):
                    dis |= {(n, x["act"]) for x in reviewed(n)}
    rows, extra = [], []
    for n in ACCEPTED:
        ref = reviewed(n)
        acts = sorted({x["act"] for x in ref})
        try:
            dd = SD.diff(ref, mine.get(n, []), dom)
        except (KeyError, TypeError):
            dd = {}
        for a in acts:
            rows.append({"run": run_no, "article": n, "act": a, "wrong": dd.get(a, {}).get("agree") is not True,
                         "C": (n, a) in conf, "M": a not in clash, "N": (n, a) in neg, "R": n in r0bad,
                         "D": (n, a) in dis if n in sampled else None})
        extra += [(n, a, (n, a) in conf, (n, a) in neg) for a in sorted({x["act"] for x in mine.get(n, [])} - set(acts))]
    return rows, extra, head, n_acc, n_ref


def pct(a, b):
    return "%d/%d" % (a, b) + (" (%d%%)" % round(100 * a / b) if b else "")


def summary(run_no, rows, extra, head, n_acc, n_ref):
    wrong = [r for r in rows if r["wrong"]]
    print("Lần %d: Lean «%s» (%d điều nhận, %d bị từ chối); %d/%d hành vi sai; %d hành vi thừa (C đánh dấu %d, N %d)" % (
        run_no, head, n_acc, n_ref, len(wrong), len(rows), len(extra), sum(e[2] for e in extra), sum(e[3] for e in extra)))
    for s in ("C", "N", "R", "D"):
        if s == "D" and run_no != 9:
            continue
        base = [r for r in rows if r[s] is not None]
        fl = [r for r in base if r[s]]
        print("  %s: bắt %s đơn vị sai; trong %d đơn vị bị đánh dấu có %s sai%s" % (
            s, pct(sum(r["wrong"] for r in fl), sum(r["wrong"] for r in base)), len(fl), pct(sum(r["wrong"] for r in fl), len(fl)),
            "" if len(base) == len(rows) else " (chỉ %d điều có mẫu lần 10)" % len({r["article"] for r in base})))
    print("  M (C không thể báo): %s đơn vị sai nằm trong vùng mù; %s mọi đơn vị" % (
        pct(sum(r["M"] for r in wrong), len(wrong)), pct(sum(r["M"] for r in rows), len(rows))))
    u = [r for r in wrong if r["C"] or r["N"] or r["R"]]
    print("  C ∪ N ∪ R: bắt %s đơn vị sai" % pct(len(u), len(wrong)))


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--no-lean", action="store_true")
    a = ap.parse_args(argv)
    allrows = []
    for run_no in RUNS:
        rows, extra, head, n_acc, n_ref = measure(run_no, not a.no_lean)
        summary(run_no, rows, extra, head, n_acc, n_ref)
        allrows += rows
    with open(os.path.join(HERE, "results.tsv"), "w", encoding="utf-8", newline="\n") as f:
        f.write("run\tarticle\tact\twrong\tC\tM\tN\tR\tD\n")
        for r in allrows:
            f.write("\t".join(str(r[k]) for k in ("run", "article", "act", "wrong", "C", "M", "N", "R", "D")) + "\n")
    wrong = [r for r in allrows if r["wrong"]]
    print("\nCộng bốn lần chạy (không độc lập): %d đơn vị sai / %d" % (len(wrong), len(allrows)))
    for s in ("C", "N", "R"):
        fl = [r for r in allrows if r[s]]
        print("  %s: bắt %s; đúng trong số đánh dấu %s" % (s, pct(sum(r["wrong"] for r in fl), len(wrong)),
                                                           pct(sum(r["wrong"] for r in fl), len(fl))))
    print("  M: %s đơn vị sai nằm trong vùng mù" % pct(sum(r["M"] for r in wrong), len(wrong)))
    print("  C ∪ N ∪ R: %s" % pct(sum(1 for r in wrong if r["C"] or r["N"] or r["R"]), len(wrong)))


if __name__ == "__main__":
    main()
