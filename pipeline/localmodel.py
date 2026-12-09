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


def generate(model, prompt, timeout=3600, think=None, fmt="json"):
    """One answer, deterministic settings, JSON mode. Returns the raw text. `think`: True/False to switch the reasoning
    mode of a model that has one (Qwen3.5); None leaves the field out (a model without it rejects the field). `fmt`: "json", or
    a JSON Schema the answer must follow (constrained decoding, `outschema.py`)."""
    req_body = {"model": model, "prompt": prompt, "stream": False, "format": fmt,
                "options": {"temperature": 0, "num_ctx": 16384}}
    if think is not None:
        req_body["think"] = think
    body = json.dumps(req_body).encode("utf-8")
    req = urllib.request.Request(BASE + "/api/generate", data=body, headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return json.loads(r.read().decode("utf-8"))["response"]
