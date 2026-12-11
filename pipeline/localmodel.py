# -*- coding: utf-8 -*-
"""Client for a model running on this machine through Ollama (ADR-0039). UNTRUSTED: its answer is a draft that goes
through `translate.check` and a reviewer like any other translation. Standard library only (urllib).
Also OpenRouter (paid API) for a model named «openrouter:<id>»: same answer contract, see `generate_openrouter`.
"""
import json
import os
import urllib.error
import urllib.request

BASE = "http://127.0.0.1:11434"


def _get(path, timeout=3):
    with urllib.request.urlopen(BASE + path, timeout=timeout) as r:
        return json.loads(r.read().decode("utf-8"))


def models():
    """Names of the models installed in Ollama; [] if Ollama is not running."""
    try:
        return [m["name"] for m in _get("/api/tags").get("models", [])]
    except (OSError, ValueError, urllib.error.URLError):
        return []


def status():
    try:
        ms = [m["name"] for m in _get("/api/tags").get("models", [])]
    except (OSError, ValueError, urllib.error.URLError):
        return "Ollama chưa chạy (http://127.0.0.1:11434). Cài Ollama và tải một model để dùng cách dịch này."
    return "Ollama đang chạy; model: %s" % (", ".join(ms) if ms else "chưa có (chạy «ollama pull <tên model>»)")


OPENROUTER = "https://openrouter.ai/api/v1/chat/completions"
USAGE = []   # one dict per OpenRouter call: model, tokens, cost (USD) as reported by OpenRouter, schema mode


def generate(model, prompt, timeout=3600, think=None, fmt="json", num_ctx=32768):
    """One answer. `model` «openrouter:<id>» goes to OpenRouter (paid API, `generate_openrouter`); any other name to the
    local Ollama (`generate_ollama`)."""
    if model.startswith("openrouter:"):
        return generate_openrouter(model.split(":", 1)[1], prompt, timeout=min(timeout, 900), think=think, fmt=fmt)
    return generate_ollama(model, prompt, timeout=timeout, think=think, fmt=fmt, num_ctx=num_ctx)


def _post(url, body, key, timeout):
    req = urllib.request.Request(url, data=json.dumps(body).encode("utf-8"), headers={
        "Content-Type": "application/json", "Authorization": "Bearer " + key, "X-Title": "LexProof"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read().decode("utf-8"))


def generate_openrouter(model, prompt, timeout=900, think=None, fmt="json"):
    """One answer from OpenRouter at temperature 0. The key is read from the environment variable OPENROUTER_API_KEY
    only (never from a file of the repo). Providers that may store or train on the prompt are refused
    (`data_collection: deny`), and only providers that support the requested output format are used
    (`require_parameters`). A JSON Schema is sent as structured output, strict first; if the provider refuses strict
    mode the call is repeated once non-strict, and USAGE records which one was used."""
    key = os.environ.get("OPENROUTER_API_KEY")
    if not key:
        raise RuntimeError("chưa có biến môi trường OPENROUTER_API_KEY")
    body = {"model": model, "messages": [{"role": "user", "content": prompt}], "temperature": 0,
            "usage": {"include": True}, "provider": {"data_collection": "deny", "require_parameters": True}}
    if think is not None:
        body["reasoning"] = {"enabled": bool(think)}
    modes = ["json"]
    if isinstance(fmt, dict):
        modes = ["strict", "loose"]
    elif fmt == "json":
        body["response_format"] = {"type": "json_object"}
    for mode in modes:
        if isinstance(fmt, dict):
            body["response_format"] = {"type": "json_schema",
                                       "json_schema": {"name": "translation", "strict": mode == "strict", "schema": fmt}}
        try:
            r = _post(OPENROUTER, body, key, timeout)
        except urllib.error.HTTPError as e:
            if mode == "strict" and e.code == 400:
                continue
            raise RuntimeError("OpenRouter %d: %s" % (e.code, e.read().decode("utf-8", "replace")[:500]))
        if "error" in r:
            raise RuntimeError("OpenRouter: %s" % json.dumps(r["error"], ensure_ascii=False)[:500])
        u = r.get("usage") or {}
        USAGE.append({"model": model, "prompt_tokens": u.get("prompt_tokens"), "completion_tokens": u.get("completion_tokens"),
                      "cost": u.get("cost"), "schema": mode, "provider": r.get("provider")})
        return r["choices"][0]["message"]["content"] or ""
    raise RuntimeError("không nhà cung cấp nào nhận lược đồ JSON cho model «%s»" % model)


def spent():
    """USD reported by OpenRouter for the calls of this process."""
    return sum(u["cost"] or 0 for u in USAGE)


# Upper bound on the answer length (tokens). The longest reviewed translation (Điều 5) is about 8 000 tokens; without a
# bound a looping answer ran until the 1-hour timeout and returned nothing (run 5, Điều 21). A cut answer is unreadable
# JSON, which the repair loop reports like any other finding.
NUM_PREDICT = 16384
# Sampling for the disagreement measurement (W2 run 10): empty means temperature 0, as in every run before it.
SAMPLING = {}


def generate_ollama(model, prompt, timeout=3600, think=None, fmt="json", num_ctx=32768):
    """One answer, deterministic settings, JSON mode. Returns the raw text. `think`: True/False to switch the reasoning
    mode of a model that has one (Qwen3.5); None leaves the field out (a model without it rejects the field). `fmt`: "json", or
    a JSON Schema the answer must follow (constrained decoding, `outschema.py`)."""
    req_body = {"model": model, "prompt": prompt, "stream": False, "format": fmt,
                "options": dict({"temperature": 0, "num_ctx": num_ctx, "num_predict": NUM_PREDICT}, **SAMPLING)}
    if think is not None:
        req_body["think"] = think
    body = json.dumps(req_body).encode("utf-8")
    req = urllib.request.Request(BASE + "/api/generate", data=body, headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read().decode("utf-8"))["response"]


REPAIR = """

### Câu trả lời trước của bạn
{answer}

### Bộ kiểm tra tự động từ chối câu trả lời trên vì:
{findings}

Trả lại TOÀN BỘ khối JSON đã sửa, đúng lược đồ ở trên. Chỉ sửa đúng những chỗ bị nêu; không đổi các phần khác. Một atom hay act
không có trong bảng thuật ngữ thì phải dùng id của bảng có cùng nghĩa, hoặc đề xuất nó trong «glossary_proposals»."""


def translate_with_repair(model, prompt, findings_of, rounds=3, **kw):
    """Ask, then give the findings of `findings_of(answer)` back to the model up to `rounds` times (FR4, ADR-0034 (b)).
    Returns (final answer, [(answer, findings) for every round]). The loop never changes an answer itself: it only shows
    the model what the checker said."""
    history = []
    answer = generate(model, prompt, **kw)
    for i in range(rounds + 1):
        fs = findings_of(answer)
        history.append((answer, fs))
        if not fs or i == rounds:
            break
        shown = answer if len(answer) < 30000 else answer[:30000] + "\n…(bị cắt)"
        answer = generate(model, prompt + REPAIR.format(answer=shown, findings="\n".join("- " + f for f in fs[:40])), **kw)
    return answer, history



# ------------------------------------------------------------------ step 3: worked examples and rules (run 5)

# Written from the errors `check` still reported after run 4 (eval/localmodel/README.md) and from the reading conventions of
# the reviewed Luật 44 translations. Not from the reviewer's rejection reasons: the reviewed sheets have none.
STEP3_RULES = """### Lỗi hay gặp, phải tránh
A. Mọi tên trong «sit» và «param» phải là id của bảng thuật ngữ, hoặc id bạn đã khai trong «glossary_proposals».«atoms» của
   chính câu trả lời này. Không đặt tên mới ngay trong điều kiện.
B. Norm áp dụng mọi lúc: «condition» là chuỗi "true". Không viết {"sit": "true"}.
C. Atom «bool»: viết {"sit": "ten"}, không có «value»; phủ định bằng {"not": {...}}. Atom có nhãn: «value» là đúng một nhãn của nó.
D. «quote»: chép NGUYÊN VĂN một đoạn liền của chính đơn vị đó, như sau [tham chiếu] ở trên: không chép nhãn [..] hay số «1.», «a)»,
   không chép chữ của các điểm con, không rút gọn bằng «…», không viết lại.
E. «X phải bảo đảm / phải đáp ứng Y» khi X là một hoạt động: mã hóa là CẤM X khi thiếu Y (như ví dụ Điều 18). Không mã hóa thành
   nghĩa vụ phải làm X. «obligation» chỉ cho một việc phải làm tự nó (như ví dụ Điều 34).
F. Mỗi «id» norm chỉ dùng một lần. Điều có đoạn dẫn thì đoạn dẫn phải có norm hoặc mục «not_encoded» tham chiếu tới điều.
"""

# v2 (after run 5): rule C also covers parameters. In run 5 the model used the right glossary id of a PARAMETER atom with
# «sit», so `check` reported it as an unknown situation atom (Điều 12, 15). v1 is kept unchanged so run 5 can be redone.
STEP3_RULES_V2 = STEP3_RULES.replace(
    "C. Atom «bool»: viết {\"sit\": \"ten\"}, không có «value»; phủ định bằng {\"not\": {...}}. Atom có nhãn: «value» là đúng một nhãn của nó.",
    "C. Atom tình huống: {\"sit\": \"ten\"}; atom THAM SỐ (khái niệm mở, «kind»: «parameter» trong bảng hay đề xuất): {\"param\": \"ten\"}, KHÔNG\n"
    "   bao giờ {\"sit\": …}. Atom «bool»: không có «value»; phủ định bằng {\"not\": {...}}. Atom có nhãn: «value» là đúng một nhãn của nó.")
assert STEP3_RULES_V2 != STEP3_RULES
# v3 (with the closed schema v4): no new terms. The schema already forbids proposals; the rule says what to do instead.
STEP3_RULES_V3 = STEP3_RULES_V2 + """G. KHÔNG đề xuất thuật ngữ mới: «glossary_proposals» phải rỗng. Nếu một khoản cần một hành vi hay khái niệm không có
   trong bảng thuật ngữ, KHÔNG mã hóa khoản đó: ghi nó vào «not_encoded» với lý do «cần thuật ngữ mới: …» (nói rõ thuật ngữ gì).
H. «quote» của mỗi norm là nguyên văn toàn bộ chữ của đơn vị ở «source» (lược đồ chỉ cho đúng chữ đó).
"""
# v4 (with schema v5, after run 7): rule E did not work as a sentence (run 7: Điều 12, 14–18 still came out as obligations,
# 5/20 units with the reviewed modality). The model now writes what the law says, «X requires Y», as an item of its own;
# `outschema.compile_requirements` applies the convention. Rule I covers «không được» (Điều 14 in run 7).
STEP3_RULES_V4 = STEP3_RULES_V3.replace(
    "E. «X phải bảo đảm / phải đáp ứng Y» khi X là một hoạt động: mã hóa là CẤM X khi thiếu Y (như ví dụ Điều 18). Không mã hóa thành\n"
    "   nghĩa vụ phải làm X. «obligation» chỉ cho một việc phải làm tự nó (như ví dụ Điều 34).",
    "E. Khi luật nêu ĐIỀU KIỆN cho một hoạt động X: «X phải bảo đảm / phải đáp ứng / phải có / phải tuân thủ Y», «điều kiện (cấp phép)\n"
    "   X bao gồm Y», hay điều có tiêu đề «Điều kiện …» mà các khoản là Y: KHÔNG dùng «prohibition» hay «obligation». Viết một mục\n"
    "   «modality»: «requirement» với «act» = X, «context» = khi nào yêu cầu áp dụng (\"true\" nếu luôn áp dụng), «requirement» = Y\n"
    "   (đúng như chữ luật, khẳng định), «also_permits» = true CHỈ KHI chữ luật nói đáp ứng Y thì được làm X (như «điều kiện cấp\n"
    "   phép»), ngược lại false. Máy tự đổi mục này thành: CẤM X khi «context» và thiếu Y (và CHO PHÉP X khi «context» và đủ Y nếu\n"
    "   «also_permits»). Xem ví dụ Điều 18. «obligation» chỉ cho một việc phải làm tự nó: niêm yết, thu hồi, báo cáo, tổ chức\n"
    "   thực hiện (như ví dụ Điều 34).\n"
    "I. «không được», «không» + động từ, «cấm», «nghiêm cấm» là «prohibition» của chính hành vi đó, không phải «obligation».")
assert STEP3_RULES_V4 != STEP3_RULES_V3
RULES_BY_VERSION = {"1": STEP3_RULES, "2": STEP3_RULES_V2, "3": STEP3_RULES_V3, "4": STEP3_RULES_V4}

# The reviewed Điều 18 written as a v5 «requirement» item, shown as a worked example with rules v4. Test: compiling it
# gives exactly the reviewed norm (pipeline/tests/test_outschema.py).
V5_EXAMPLE_18 = [{"id": "18.1", "modality": "requirement", "act": "kinh_doanh_ruou_bia", "context": "true",
                  "requirement": {"and": [{"not": {"sit": "ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat"}},
                                          {"not": {"sit": "ruou_bia_khong_bao_dam_chat_luong"}},
                                          {"not": {"sit": "ruou_bia_khong_bao_dam_an_toan_thuc_pham"}}]},
                  "also_permits": False, "exceptions": [], "source": "Điều 18", "references": []}]

EXAMPLE_ORDER = (18, 34, 14, 20)   # short reviewed translations: a prohibition from «phải bảo đảm», then obligations


def examples_block(seg, accepted, article, k=2):
    """`k` reviewed translations of OTHER articles (leave-one-out), each with its text as the prompt shows it.
    `accepted`: {article: parsed reviewed translation}."""
    picks = [n for n in EXAMPLE_ORDER if n != article and n in accepted][:k]
    out = ["### Ví dụ đã được người duyệt chấp nhận (điều khác, chỉ để xem cách mã hóa)"]
    for n in picks:
        art = next(a for a in seg["articles"] if a["number"] == n)
        text = ["[%s] %s" % (art["id"], art["title"])]
        if art["lead_in"]:
            text.append("[đoạn dẫn, tham chiếu «%s»] %s" % (art["id"], " ".join(art["lead_in"]["text"].split())))
        for c in art["clauses"]:
            text.append("[%s] %s" % (c["id"], " ".join(c["text"].split())))
            text += ["  [%s] %s" % (p["id"], " ".join(p["text"].split())) for p in c["points"]]
        out += ["", "#### Ví dụ: %s" % art["id"]] + text + ["", json.dumps(accepted[n], ensure_ascii=False)]
    return "\n".join(out) + "\n", picks
