# -*- coding: utf-8 -*-
"""ADR-0040: a question in words → act and facts from the reviewed table, by a local model. UNTRUSTED.

The model never answers. It reads the question and picks (1) one act of the module and (2) for each atom that act's
norms read, one label of the atom's domain or «không rõ», each with the words of the question it relied on. Both
answers are constrained by a JSON Schema (ids and labels only from the module), and a fact whose evidence is not
literally in the question is dropped (left unset). The user then sees the facts in the form of the ask page, corrects
them and asks; the answer is computed by the case runner (`ask.py`), never by the model.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import localmodel as LM   # noqa: E402

UNKNOWN = "không rõ"
MODEL_TIMEOUT = int(os.environ.get("LEXPROOF_MODEL_TIMEOUT", "600"))   # seconds per model call (ADR-0041)
NO_ACT = "khong_ro"

ACT_PROMPT = """Bạn đọc một câu hỏi của người dùng về luật và chọn HÀNH VI mà câu hỏi hỏi tới, trong danh sách dưới đây.
Bạn KHÔNG trả lời câu hỏi. Nếu không hành vi nào khớp rõ, chọn "{none}".
Ghi «evidence» là đúng mấy chữ trong câu hỏi cho thấy hành vi đó (chép nguyên văn).

### Câu hỏi
{question}

### Các hành vi (id: nghĩa)
{acts}

Trả về JSON {{"acts": ["...", "...", "..."], "evidence": "..."}}: «acts» là tối đa 3 hành vi KHÁC NHAU, khớp nhất trước."""

FACT_PROMPT = """Bạn đọc một câu hỏi của người dùng về luật và ghi lại các SỰ KIỆN câu hỏi nêu, theo bảng dưới đây.
Bạn KHÔNG trả lời câu hỏi. Với mỗi sự kiện: chọn đúng một giá trị trong danh sách của nó nếu câu hỏi NÓI RÕ; nếu câu hỏi không
nói, hoặc chỉ có thể đoán, chọn "{unknown}". Không tự giả định điều gì là «bình thường».
Ghi «evidence» là đúng mấy chữ trong câu hỏi làm căn cứ (chép nguyên văn); giá trị "{unknown}" thì để evidence rỗng.

### Câu hỏi
{question}

### Hành vi đang xét
{act}

### Các sự kiện (tên: nghĩa — các giá trị)
{facts}

Trả về JSON {{"facts": {{"<tên>": {{"value": "...", "evidence": "..."}}, ...}}}} với ĐỦ mọi tên ở trên."""


def act_schema(acts):
    """v2 (after eval/askwords run 1, where the act was the weak part: 14/20): up to three candidates, best first, so the
    user can pick another one in one click instead of searching the list."""
    return {"type": "object", "required": ["acts", "evidence"], "additionalProperties": False,
            "properties": {"acts": {"type": "array", "minItems": 1, "maxItems": 3, "items": {"enum": list(acts) + [NO_ACT]}},
                           "evidence": {"type": "string", "maxLength": 300}}}


# v3 (eval/askwords run 3, after run 2 where the right act was in the three candidates 20/20 but first only 12/20): the
# model first restates the question in the words of the law (arXiv:2410.12154: infer the legal concept behind an everyday
# question before matching), then picks. The restatement is never shown as an answer and never used as evidence.
ACT_PROMPT_V3 = ACT_PROMPT.replace(
    "Trả về JSON {{\"acts\"",
    "Trước khi chọn, viết «dien_giai»: một câu nói lại câu hỏi bằng từ ngữ của luật: AI làm HÀNH VI GÌ, với ai, ở đâu, bằng\n"
    "cách nào. Chọn hành vi theo câu đó, không theo từ đời thường của câu hỏi.\n\nTrả về JSON {{\"dien_giai\": \"...\", \"acts\"")
assert ACT_PROMPT_V3 != ACT_PROMPT


def act_schema_v3(acts):
    s = act_schema(acts)
    s["properties"] = dict({"dien_giai": {"type": "string", "maxLength": 300}}, **s["properties"])
    s["required"] = ["dien_giai"] + s["required"]
    return s


def fact_schema(atoms):
    props = {a["name"]: {"type": "object", "required": ["value", "evidence"], "additionalProperties": False,
                         "properties": {"value": {"enum": list(a["labels"]) + [UNKNOWN]},
                                        "evidence": {"type": "string", "maxLength": 300}}}
             for a in atoms}
    return {"type": "object", "required": ["facts"], "additionalProperties": False,
            "properties": {"facts": {"type": "object", "required": list(props), "additionalProperties": False,
                                     "properties": props}}}


def norm(s):
    return " ".join((s or "").lower().split())


NEGATION = ("không", "chưa", "ngoài", "chẳng", "chả", "đã hết", "trừ")


def states_negation(evidence):
    """A bool fact set to «sai» is kept only if its evidence itself says «not» (run 1: from «báo giấy» the model set five
    other kinds of advertising medium to «sai», each with «báo giấy» as evidence)."""
    e = norm(evidence)
    return any(w in e for w in NEGATION)


def grounded(evidence, question):
    """The evidence is literally (up to spaces and case) a piece of the question."""
    e = norm(evidence)
    return bool(e) and e in norm(question)


def extract(menu, question, glosses=None, model="qwen3.5:9b", rewrite=False):
    """{"act", "alternatives", "act_evidence", "facts": {name: {"value", "evidence"}}, "dropped": [names]}, or "act": None."""
    gl = glosses or {}
    acts = [e["act"] for e in menu["acts"]]
    a = json.loads(LM.generate(model, (ACT_PROMPT_V3 if rewrite else ACT_PROMPT).format(
        none=NO_ACT, question=question,
        acts="\n".join("- %s: %s" % (x, gl.get(x, x.replace("_", " "))) for x in acts)), think=False,
        fmt=act_schema_v3(acts) if rewrite else act_schema(acts), timeout=MODEL_TIMEOUT))
    cands = []
    for x in a.get("acts") or []:
        if x in acts and x not in cands:
            cands.append(x)
    if not cands:
        return {"act": None, "alternatives": [], "act_evidence": a.get("evidence", ""), "facts": {}, "dropped": []}
    return extract_facts(menu, question, cands[0], gl, model, alternatives=cands[1:], act_evidence=a.get("evidence", ""))


def extract_facts(menu, question, act, glosses=None, model="qwen3.5:9b", alternatives=(), act_evidence=""):
    """Second step alone: the facts of a given act (also used when the user picks another candidate act)."""
    gl = glosses or {}
    entry = next(e for e in menu["acts"] if e["act"] == act)
    out = {"act": act, "alternatives": list(alternatives), "act_evidence": act_evidence,
           "act_grounded": grounded(act_evidence, question), "facts": {}, "dropped": []}
    if not entry["atoms"]:
        return out
    f = json.loads(LM.generate(model, FACT_PROMPT.format(
        unknown=UNKNOWN, question=question, act="%s: %s" % (act, gl.get(act, "")),
        facts="\n".join("- %s: %s — %s" % (x["name"], gl.get(x["name"], x["name"].replace("_", " ")), " | ".join(x["labels"]))
                        for x in entry["atoms"])), think=False, fmt=fact_schema(entry["atoms"]), timeout=MODEL_TIMEOUT))
    labels = {x["name"]: x["labels"] for x in entry["atoms"]}
    for name, v in (f.get("facts") or {}).items():
        if name not in labels or v.get("value") not in labels[name]:
            continue                                     # «không rõ» or anything outside the table: left unset
        bool_sai = labels[name] == ["đúng", "sai"] and v["value"] == "sai"
        if grounded(v.get("evidence"), question) and (not bool_sai or states_negation(v["evidence"])):
            out["facts"][name] = {"value": v["value"], "evidence": v["evidence"]}
        else:
            out["dropped"].append(name)                  # a value the question does not state: never kept
    return out
