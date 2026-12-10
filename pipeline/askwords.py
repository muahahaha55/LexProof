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
NO_ACT = "khong_ro"

ACT_PROMPT = """Bạn đọc một câu hỏi của người dùng về luật và chọn HÀNH VI mà câu hỏi hỏi tới, trong danh sách dưới đây.
Bạn KHÔNG trả lời câu hỏi. Nếu không hành vi nào khớp rõ, chọn "{none}".
Ghi «evidence» là đúng mấy chữ trong câu hỏi cho thấy hành vi đó (chép nguyên văn).

### Câu hỏi
{question}

### Các hành vi (id: nghĩa)
{acts}

Trả về JSON {{"act": "...", "evidence": "..."}}."""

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
    return {"type": "object", "required": ["act", "evidence"], "additionalProperties": False,
            "properties": {"act": {"enum": list(acts) + [NO_ACT]}, "evidence": {"type": "string", "maxLength": 300}}}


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


def grounded(evidence, question):
    """The evidence is literally (up to spaces and case) a piece of the question."""
    e = norm(evidence)
    return bool(e) and e in norm(question)


def extract(menu, question, glosses=None, model="qwen3.5:9b"):
    """{"act", "act_evidence", "facts": {name: {"value", "evidence", "kept"}}, "dropped": [names]} or {"act": None, ...}."""
    gl = glosses or {}
    acts = [e["act"] for e in menu["acts"]]
    a = json.loads(LM.generate(model, ACT_PROMPT.format(
        none=NO_ACT, question=question,
        acts="\n".join("- %s: %s" % (x, gl.get(x, x.replace("_", " "))) for x in acts)), think=False, fmt=act_schema(acts)))
    if a["act"] == NO_ACT or a["act"] not in acts:
        return {"act": None, "act_evidence": a.get("evidence", ""), "facts": {}, "dropped": []}
    entry = next(e for e in menu["acts"] if e["act"] == a["act"])
    out = {"act": a["act"], "act_evidence": a.get("evidence", ""), "act_grounded": grounded(a.get("evidence"), question),
           "facts": {}, "dropped": []}
    if not entry["atoms"]:
        return out
    f = json.loads(LM.generate(model, FACT_PROMPT.format(
        unknown=UNKNOWN, question=question, act="%s: %s" % (a["act"], gl.get(a["act"], "")),
        facts="\n".join("- %s: %s — %s" % (x["name"], gl.get(x["name"], x["name"].replace("_", " ")), " | ".join(x["labels"]))
                        for x in entry["atoms"])), think=False, fmt=fact_schema(entry["atoms"])))
    labels = {x["name"]: x["labels"] for x in entry["atoms"]}
    for name, v in (f.get("facts") or {}).items():
        if name not in labels or v.get("value") not in labels[name]:
            continue                                     # «không rõ» or anything outside the table: left unset
        if grounded(v.get("evidence"), question):
            out["facts"][name] = {"value": v["value"], "evidence": v["evidence"]}
        else:
            out["dropped"].append(name)                  # a value the question does not state: never kept
    return out
