# -*- coding: utf-8 -*-
"""W2 (ADR-0039): how well does a model running on this machine translate the 15 reviewed articles of Luật 44?
UNTRUSTED measurement tool. Read README.md (written before the first run) for what is measured and why.

    python eval/localmodel/bench.py MODEL [--articles 5,19] [--plain]

For each article: the same prompt the repo gives an LLM (glossary mode, as for the reviewed translations; `--plain`:
no glossary), one answer at temperature 0, `translate.check`, and, when check passes, `translate.compare` (strict and
relaxed) with the translation the reviewer accepted. Writes out/<model>/articleN.json (raw answer) and appends to
results.tsv.
"""
import argparse
import datetime
import json
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
import translate as T      # noqa: E402
import localmodel as LM    # noqa: E402
import outschema as OS     # noqa: E402

# the translation of each article that went into LexProof/Laws (named in the module headers)
# Điều 12, 13 ghim ở lần 1 (77 norm) để các lần đo W2 so được với nhau; bản đang dùng trong Laws là glossary-2 (2026-12-16).
ACCEPTED = {5: "article5.glossary-3", 10: "article10.glossary", 12: "article12.glossary", 13: "article13.glossary",
            14: "article14.glossary", 15: "article15.glossary-2", 16: "article16.glossary", 17: "article17.glossary",
            18: "article18.glossary", 19: "article19.glossary", 20: "article20.glossary", 21: "article21.glossary",
            32: "article32.glossary-2", 33: "article33.glossary", 34: "article34.glossary"}
DOC = "44/2019/QH14"


def parse(text):
    m = re.search(r"\{.*\}", text, re.S)
    return json.loads(m.group(0) if m else text)


def parse_compiled(text):
    """The answer as `translate.check` sees it: v5 «requirement» items compiled into norms (no-op for older schemas)."""
    return OS.compile_requirements(parse(text))


def findings(answer):
    """What the repair loop shows the model: the findings of `translate.check`, or why the JSON could not be read."""
    try:
        d = parse_compiled(answer)
    except ValueError as e:
        return ["JSON không đọc được hoặc bị cắt (%s): viết gọn hơn, không lặp norm" % e]
    try:
        return T.check(d)
    except (AttributeError, KeyError, TypeError) as e:
        return ["JSON không đúng lược đồ: %r" % e]


def main(argv=None):
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("model")
    ap.add_argument("--articles", default=",".join(str(a) for a in ACCEPTED))
    ap.add_argument("--plain", action="store_true")
    ap.add_argument("--think", choices=["on", "off"], help="reasoning mode of the model (left to the model if absent)")
    ap.add_argument("--schema", action="store_true", help="constrained decoding with the JSON Schema of outschema.py")
    ap.add_argument("--label", default="", help="appended to the mode, e.g. «v2» for a new schema version")
    ap.add_argument("--repair", type=int, default=0, help="rounds of «here is what check said, fix it» (step 2)")
    ap.add_argument("--fewshot", type=int, default=0, help="reviewed translations of other articles in the prompt (step 3)")
    ap.add_argument("--rules", nargs="?", const="1", choices=sorted(LM.RULES_BY_VERSION),
                    help="the «common errors» rules of step 3: 1 (run 5) or 2 (rule C covers parameters)")
    ap.add_argument("--closed", action="store_true", help="schema v4: terms closed to the glossary, quote = unit text")
    ap.add_argument("--requirement", action="store_true",
                    help="schema v5 (needs --closed): «X requires Y» items, compiled by outschema.compile_requirements")
    ap.add_argument("--locked", metavar="DIR",
                    help="run 9 step 2 (needs --requirement): lock each unit to the kind of rule step 1 chose, read from "
                         "DIR/articleN.labels.json (written by modstep_eval.py); an article without labels is skipped")
    ap.add_argument("--cover", action="store_true",
                    help="run 11 (needs --locked): every clause labelled as a rule needs an item; not_encoded only for "
                         "units labelled «không mã hóa»")
    ap.add_argument("--temperature", type=float, help="run 10: sample instead of temperature 0 (local model only)")
    ap.add_argument("--seed", type=int, help="run 10: sampling seed")
    ap.add_argument("--max-usd", type=float, default=2.0, help="OpenRouter: stop before the next article once this much is spent")
    a = ap.parse_args(argv)
    seg = T.load_segmented(DOC)
    if a.temperature is not None:
        if a.model.startswith("openrouter:"):
            raise SystemExit("--temperature chỉ dùng cho model trên máy")
        LM.SAMPLING.update({"temperature": a.temperature, "seed": a.seed if a.seed is not None else 0})
    accepted = {n: json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8"))
                for n, f in ACCEPTED.items()}
    G, g, rel = T.load_glossary(DOC)
    if a.closed:   # the examples must look like what the closed schema allows: unit quotes, no proposals
        for d in accepted.values():
            for x in d["norms"]:
                x["quote"] = OS.unit_quote(seg, x["source"])
            d["glossary_proposals"] = {"acts": [], "atoms": []}
    if a.requirement:   # the worked example of rule E (v4) shows the v5 form of Điều 18
        accepted[18] = dict(accepted[18], norms=[dict(x, quote=OS.unit_quote(seg, x["source"])) for x in LM.V5_EXAMPLE_18])
    think = None if a.think is None else a.think == "on"
    tag = ("-plain" if a.plain else "") + ("" if a.think is None else "-think-" + a.think) + ("-schema" if a.schema else "") + ("-closed" if a.closed else "") + ("-req" if a.requirement else "") + ("-locked" if a.locked else "") + ("-cover" if a.cover else "") + ("" if a.temperature is None else "-t%g-s%d" % (a.temperature, a.seed or 0)) + ("-" + a.label if a.label else "") + ("-repair%d" % a.repair if a.repair else "") + ("-fewshot%d" % a.fewshot if a.fewshot else "") + ("" if not a.rules else "-rules" if a.rules == "1" else "-rules" + a.rules)
    out_dir = os.path.join(HERE, "out", re.sub(r"[^\w.-]", "_", a.model) + tag)
    os.makedirs(out_dir, exist_ok=True)
    res_path = os.path.join(HERE, "results.tsv")
    new = not os.path.exists(res_path)
    with open(res_path, "a", encoding="utf-8", newline="\n") as res:
        if new:
            res.write("date\tmodel\tmode\tarticle\tseconds\tjson_ok\tcheck_findings\tnorms\taccepted_norms\tsame_strict\tsame_relaxed\n")
        for n in [int(x) for x in a.articles.split(",")]:
            if LM.spent() >= a.max_usd:
                print("DỪNG: đã tiêu %.3f USD (giới hạn --max-usd %.2f); các điều còn lại chưa chạy" % (LM.spent(), a.max_usd))
                break
            calls_before = len(LM.USAGE)
            locked = None
            if a.locked:
                lp = os.path.join(a.locked, "article%d.labels.json" % n)
                if not os.path.exists(lp):
                    print("Điều %d: không có nhãn bước 1, bỏ qua" % n)
                    continue
                locked = json.load(open(lp, encoding="utf-8"))
            prompt = T.make_prompt(seg, n, None if a.plain else (g, rel))
            if a.rules:
                prompt += "\n" + LM.RULES_BY_VERSION[a.rules]
            if a.fewshot:
                block, picks = LM.examples_block(seg, accepted, n, a.fewshot)
                assert n not in picks
                prompt += "\n" + block
            t0 = time.time()
            history = []
            try:
                fmt = OS.schema(seg, n, DOC, "law", None if a.plain else rel, closed=a.closed,
                                requirement=a.requirement, locked=locked, cover=a.cover) if a.schema else "json"
                answer, history = LM.translate_with_repair(a.model, prompt, findings, rounds=a.repair, think=think, fmt=fmt)
            except Exception as e:   # noqa: BLE001 - recorded, the run goes on
                answer = "LỖI: %r" % e
            for i, (ans, fs) in enumerate(history):
                with open(os.path.join(out_dir, "article%d.round%d.json" % (n, i)), "w", encoding="utf-8", newline="\n") as f:
                    f.write(ans)
            with open(os.path.join(out_dir, "rounds.tsv"), "a", encoding="utf-8", newline="\n") as f:
                f.write("%d\t%s\n" % (n, "\t".join(str(len(fs)) for _, fs in history)))
            secs = time.time() - t0
            with open(os.path.join(out_dir, "article%d.json" % n), "w", encoding="utf-8", newline="\n") as f:
                f.write(answer)
            row = {"json_ok": 0, "check": "", "norms": "", "same_s": "", "same_r": ""}
            ref = json.load(open(os.path.join(ROOT, "eval", "translate", ACCEPTED[n] + ".llm.json"), encoding="utf-8"))
            try:
                d = parse_compiled(answer)
                row["json_ok"] = 1
                with open(os.path.join(out_dir, "article%d.compiled.json" % n), "w", encoding="utf-8", newline="\n") as f:
                    json.dump(d, f, ensure_ascii=False, indent=1)
                fs = T.check(d)
                row["check"] = len(fs)
                row["norms"] = len(d.get("norms", []))
                if not fs and not a.plain:
                    mine, theirs = T.materialize(d), T.materialize(ref)
                    row["same_s"] = len(T.compare(mine, theirs)["same"])
                    row["same_r"] = len(T.compare(mine, theirs, relaxed=True)["same"])
            except (ValueError, AttributeError, KeyError, TypeError) as e:
                row["check"] = "lỗi: %s" % type(e).__name__
            res.write("%s\t%s\t%s\t%d\t%.0f\t%s\t%s\t%s\t%d\t%s\t%s\n" % (
                datetime.date.today().isoformat(), a.model, ("plain" if a.plain else "glossary") + tag.replace("-plain", ""), n, secs, row["json_ok"],
                row["check"], row["norms"], len(ref["norms"]), row["same_s"], row["same_r"]))
            res.flush()
            if len(LM.USAGE) > calls_before:
                with open(os.path.join(out_dir, "usage.tsv"), "a", encoding="utf-8", newline="\n") as f:
                    for u in LM.USAGE[calls_before:]:
                        f.write("%d\t%s\t%s\t%s\t%s\t%s\t%s\n" % (n, u["model"], u["provider"], u["schema"], u["prompt_tokens"],
                                                               u["completion_tokens"], u["cost"]))
            print("Điều %d: %.0fs, json %s, check %s, norm %s/%d, giống (chặt/nới) %s/%s%s" % (
                n, secs, row["json_ok"], row["check"], row["norms"], len(ref["norms"]), row["same_s"], row["same_r"],
                ", đã tiêu %.3f USD" % LM.spent() if LM.USAGE else ""))


if __name__ == "__main__":
    main()
