# -*- coding: utf-8 -*-
"""Draft analysis of ten laws (selected articles), 2026-12-12. UNTRUSTED: everything here is an AI draft.

    python eval/laws10/run.py [--model qwen3.5:9b] [--only 09/2012/QH13,...] [--lean-only]

For every law in laws.json and every selected article, the recipe of W2 run 11 (eval/localmodel/README.md):
1. step 1 (`modstep`): the model labels the kind of rule of every unit (cấm / nghĩa vụ / điều kiện / … / không mã hóa);
2. step 2: the model writes the norms with the closed glossary schema (data/glossary/<doc>.json, an AI draft, NOT REVIEWED),
   v5 requirement items, each unit locked to its step-1 label, every labelled clause covered (`--cover`), rules v4,
   2 worked examples from the reviewed Luật 44, up to 2 repair rounds with the findings of `translate.check`;
3. `pipeline/run.py` (draft path) merges the articles that pass `check` and runs Lean (`analyzeReport`).

Outputs go to eval/laws10/out/<stem>/. Nothing here enters `Laws`; a «conflict» in these reports is a candidate on an
unreviewed encoding by a 9B model whose conditions are often wrong (W2 run 11: 17/48 acts decide like the reviewed text).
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
sys.path.insert(0, os.path.join(ROOT, "eval", "localmodel"))
import translate as T    # noqa: E402
import outschema as OS   # noqa: E402
import localmodel as LM  # noqa: E402
import modstep as MS     # noqa: E402
import run as RUN        # noqa: E402
from bench import ACCEPTED, findings, parse_compiled   # noqa: E402

LAW44 = "44/2019/QH14"


def examples():
    """Two reviewed Luật 44 translations in the form the closed v5 schema allows (as bench.py --closed --requirement)."""
    seg44 = T.load_segmented(LAW44)
    acc = {n: json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8")) for n, f in ACCEPTED.items()}
    for d in acc.values():
        for x in d["norms"]:
            x["quote"] = OS.unit_quote(seg44, x["source"])
        d["glossary_proposals"] = {"acts": [], "atoms": []}
    acc[18] = dict(acc[18], norms=[dict(x, quote=OS.unit_quote(seg44, x["source"])) for x in LM.V5_EXAMPLE_18])
    block, _ = LM.examples_block(seg44, acc, 0, 2)
    return block.replace("### Ví dụ đã được người duyệt chấp nhận (điều khác, chỉ để xem cách mã hóa)",
                         "### Ví dụ đã được người duyệt chấp nhận (từ MỘT LUẬT KHÁC, Luật 44/2019/QH14; chỉ để xem cách mã hóa, "
                         "không dùng act, atom hay doc_id của nó)")


def translate_law(law, model, out):
    doc = law["doc_id"]
    seg = T.load_segmented(doc)
    G, g, rel = T.load_glossary(doc)
    ex = examples()
    os.makedirs(out, exist_ok=True)
    log = open(os.path.join(out, "log.tsv"), "a", encoding="utf-8", newline="\n")
    for n in law["articles"]:
        t0 = time.time()
        raw = LM.generate(model, MS.prompt(seg, n, law["title"]), fmt=MS.schema(seg, n), think=False)
        labels = MS.parse(raw, seg, n)
        json.dump(labels, open(os.path.join(out, "article%d.labels.json" % n), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        t1 = time.time()
        prompt = T.make_prompt(seg, n, (g, rel), title=law["title"], doc_id=doc)
        prompt += "\nNgày hiệu lực của văn bản (trường «effective»): %s.\n" % law["effective"]
        prompt += "\n" + LM.RULES_BY_VERSION["4"] + "\n" + ex
        try:
            fmt = OS.schema(seg, n, doc, "law", rel, closed=True, requirement=True, locked=labels, cover=True)
            answer, history = LM.translate_with_repair(model, prompt, findings, rounds=2, think=False, fmt=fmt)
        except Exception as e:   # noqa: BLE001 - recorded, the run goes on
            answer, history = "LỖI: %r" % e, []
        for i, (ans, _) in enumerate(history):
            open(os.path.join(out, "article%d.round%d.json" % (n, i)), "w", encoding="utf-8", newline="\n").write(ans)
        open(os.path.join(out, "article%d.json" % n), "w", encoding="utf-8", newline="\n").write(answer)
        status, nn = "json lỗi", 0
        try:
            d = parse_compiled(answer)
            json.dump(d, open(os.path.join(out, "article%d.compiled.json" % n), "w", encoding="utf-8", newline="\n"),
                      ensure_ascii=False, indent=1)
            fs = T.check(d)
            status, nn = ("qua check" if not fs else "%d phát hiện" % len(fs)), len(d.get("norms", []))
        except (ValueError, AttributeError, KeyError, TypeError) as e:
            status = "lỗi %s" % type(e).__name__
        log.write("%s\t%d\t%.0f\t%.0f\t%s\t%d\t%s\n" % (doc, n, t1 - t0, time.time() - t1, status, nn,
                                                       "/".join(str(len(f)) for _, f in history)))
        log.flush()
        print("%s Điều %d: bước 1 %.0fs, bước 2 %.0fs, %s, %d norm" % (doc, n, t1 - t0, time.time() - t1, status, nn), flush=True)


def lean_law(law, out):
    doc = law["doc_id"]
    stem = doc.replace("/", "-")
    RUN.DOC_FILES[doc] = {"title": law["title"], "extracted": "data/extracted/%s.txt" % stem, "stem": stem}
    files = [os.path.join(out, "article%d.compiled.json" % n) for n in law["articles"]
             if os.path.exists(os.path.join(out, "article%d.compiled.json" % n))]
    if not files:
        print("%s: không có bản dịch nào" % doc)
        return
    rep, _, head = RUN.run(doc, files, os.path.join(out, "run"), lean=True)
    print("%s: %s (%s)" % (doc, head, os.path.relpath(rep, ROOT)), flush=True)


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--model", default="qwen3.5:9b")
    ap.add_argument("--only", help="danh sách doc_id, cách nhau bằng dấu phẩy")
    ap.add_argument("--lean-only", action="store_true", help="chỉ chạy Lean trên các bản dịch đã có")
    ap.add_argument("--laws", default=os.path.join(HERE, "laws.json"), help="danh sách luật; kết quả ghi vào out/ cạnh tệp này")
    a = ap.parse_args(argv)
    laws = json.load(open(a.laws, encoding="utf-8"))
    if a.only:
        laws = [l for l in laws if l["doc_id"] in a.only.split(",")]
    for law in laws:
        out = os.path.join(os.path.dirname(os.path.abspath(a.laws)), "out", law["doc_id"].replace("/", "-"))
        if not a.lean_only:
            translate_law(law, a.model, out)
        lean_law(law, out)


if __name__ == "__main__":
    main()
