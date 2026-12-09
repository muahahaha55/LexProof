# -*- coding: utf-8 -*-
"""Client for a model running on this machine through Ollama (ADR-0039). UNTRUSTED: its answer is a draft that goes
through `translate.check` and a reviewer like any other translation. Standard library only (urllib).
"""
import json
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


def generate(model, prompt, timeout=3600, think=None, fmt="json", num_ctx=32768):
    """One answer, deterministic settings, JSON mode. Returns the raw text. `think`: True/False to switch the reasoning
    mode of a model that has one (Qwen3.5); None leaves the field out (a model without it rejects the field). `fmt`: "json", or
    a JSON Schema the answer must follow (constrained decoding, `outschema.py`)."""
    req_body = {"model": model, "prompt": prompt, "stream": False, "format": fmt,
                "options": {"temperature": 0, "num_ctx": num_ctx}}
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

