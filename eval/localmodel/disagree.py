# -*- coding: utf-8 -*-
"""Run 10 (pre-registered in README.md): does disagreement between several answers of the same model flag the articles it
gets wrong? UNTRUSTED measurement tool (arXiv:2608.30258, 2608.05439, 2605.13817).

    python eval/localmodel/disagree.py BASE_DIR SAMPLE_DIR [SAMPLE_DIR ...]

BASE_DIR is the temperature-0 answer (the one a reviewer would get), the others are sampled answers to the same prompts.
Per act of the reviewed translation: «bất đồng» when two of the answers decide differently for it (`semdiff`, all
situations), «đúng» when the base answer decides like the reviewed translation for it. Prints the 2×2 table over acts.
No reviewed translation is needed to compute «bất đồng»: that is what makes it usable on a new document.
"""
import itertools
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
sys.path.insert(0, HERE)
import semdiff as SD     # noqa: E402
from bench import ACCEPTED, DOC   # noqa: E402
from modality import load   # noqa: E402


def disagrees(answers, dom):
    """Acts on which some pair of answers decides differently (None = could not compare counts as a difference)."""
    out = set()
    for a, b in itertools.combinations(answers, 2):
        for act, r in SD.diff(a, b, dom).items():
            if r["agree"] is not True:
                out.add(act)
    return out


def correct_acts(base, ref, dom):
    """{reviewed act: the base answer decides like the reviewed translation for it}."""
    d = SD.diff(ref, base, dom)
    return {a: d.get(a, {}).get("agree") is True for a in {x["act"] for x in ref}}


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    base_dir, samples = sys.argv[1], sys.argv[2:]
    dom = SD.domains(DOC)
    table = {(True, True): 0, (True, False): 0, (False, True): 0, (False, False): 0}
    for n, f in ACCEPTED.items():
        answers = [load(d, n) for d in [base_dir] + samples]
        if any(x is None for x in answers):
            print("Điều %d: thiếu câu trả lời, bỏ" % n)
            continue
        ref = json.load(open(os.path.join(ROOT, "eval", "translate", f + ".llm.json"), encoding="utf-8"))["norms"]
        try:
            dis = disagrees(answers, dom)
            ok = correct_acts(answers[0], ref, dom)
        except (KeyError, TypeError) as e:
            print("Điều %d: không đọc được (%r), mọi hành vi tính là bất đồng và sai" % (n, e))
            dis, ok = None, {x["act"]: False for x in ref}
        for act, good in ok.items():
            flag = dis is None or act in dis
            table[(flag, good)] += 1
        print("Điều %d: %d/%d hành vi bất đồng; bản nhiệt độ 0 đúng %d/%d" % (
            n, len(ok) if dis is None else len(set(ok) & dis), len(ok), sum(ok.values()), len(ok)))
    print("\nTheo hành vi đã duyệt:  bản 0 đúng  bản 0 sai")
    for flag in (True, False):
        print("  %-20s %-10d %d" % ("bất đồng" if flag else "đồng thuận", table[(flag, True)], table[(flag, False)]))
    wrong = table[(True, False)] + table[(False, False)]
    flagged = table[(True, True)] + table[(True, False)]
    print("Bất đồng bắt được %d/%d hành vi sai; trong %d hành vi bị đánh dấu có %d hành vi sai" % (
        table[(True, False)], wrong, flagged, table[(True, False)]))

if __name__ == "__main__":
    main()
