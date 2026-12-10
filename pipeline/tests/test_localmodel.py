# -*- coding: utf-8 -*-
"""The repair loop shows the model what the checker said and never edits an answer itself."""
import os
import sys
import unittest
from unittest import mock

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
import localmodel as LM   # noqa: E402


class RepairLoopTests(unittest.TestCase):
    def test_stops_when_clean_and_passes_findings(self):
        answers = iter(["xấu", "tốt"])
        prompts = []

        def fake(model, prompt, **kw):
            prompts.append(prompt)
            return next(answers)
        with mock.patch.object(LM, "generate", fake):
            final, hist = LM.translate_with_repair("m", "CÂU LỆNH", lambda a: [] if a == "tốt" else ["lỗi X"], rounds=3)
        self.assertEqual(final, "tốt")
        self.assertEqual([fs for _, fs in hist], [["lỗi X"], []])
        self.assertIn("lỗi X", prompts[1])
        self.assertIn("xấu", prompts[1])
        self.assertTrue(prompts[1].startswith("CÂU LỆNH"))

    def test_bounded_rounds(self):
        with mock.patch.object(LM, "generate", lambda *a, **k: "xấu"):
            final, hist = LM.translate_with_repair("m", "p", lambda a: ["lỗi"], rounds=2)
        self.assertEqual(len(hist), 3)          # first answer + two repairs, then stop with the findings kept
        self.assertEqual(hist[-1][1], ["lỗi"])

    def test_zero_rounds_is_one_answer(self):
        with mock.patch.object(LM, "generate", lambda *a, **k: "xấu"):
            _, hist = LM.translate_with_repair("m", "p", lambda a: ["lỗi"], rounds=0)
        self.assertEqual(len(hist), 1)


if __name__ == "__main__":
    unittest.main()


class OpenRouterTests(unittest.TestCase):
    """No network: `_post` is replaced. Checks what is sent and how usage is recorded."""

    def setUp(self):
        LM.USAGE.clear()

    def reply(self, content="{}", cost=0.001):
        return {"choices": [{"message": {"content": content}}], "provider": "P",
                "usage": {"prompt_tokens": 10, "completion_tokens": 5, "cost": cost}}

    def test_routes_and_sends_schema_temperature_and_privacy(self):
        sent = []

        def fake(url, body, key, timeout):
            sent.append((url, body, key))
            return self.reply('{"a": 1}')
        with mock.patch.dict(os.environ, {"OPENROUTER_API_KEY": "k"}), mock.patch.object(LM, "_post", fake):
            out = LM.generate("openrouter:x/y", "p", think=False, fmt={"type": "object"})
        self.assertEqual(out, '{"a": 1}')
        url, body, key = sent[0]
        self.assertEqual((url, key, body["model"], body["temperature"]), (LM.OPENROUTER, "k", "x/y", 0))
        self.assertEqual(body["provider"], {"data_collection": "deny", "require_parameters": True})
        self.assertEqual(body["response_format"]["json_schema"]["strict"], True)
        self.assertEqual(body["reasoning"], {"enabled": False})
        self.assertEqual((LM.USAGE[0]["schema"], LM.spent()), ("strict", 0.001))

    def test_strict_refused_falls_back_once(self):
        import io
        import urllib.error
        calls = []

        def fake(url, body, key, timeout):
            calls.append(body["response_format"]["json_schema"]["strict"])
            if body["response_format"]["json_schema"]["strict"]:
                raise urllib.error.HTTPError(url, 400, "bad", {}, io.BytesIO(b"no strict"))
            return self.reply()
        with mock.patch.dict(os.environ, {"OPENROUTER_API_KEY": "k"}), mock.patch.object(LM, "_post", fake):
            LM.generate("openrouter:x/y", "p", fmt={"type": "object"})
        self.assertEqual(calls, [True, False])
        self.assertEqual(LM.USAGE[0]["schema"], "loose")

    def test_no_key_refused_and_ollama_untouched(self):
        with mock.patch.dict(os.environ, {}, clear=True):
            with self.assertRaises(RuntimeError):
                LM.generate("openrouter:x/y", "p")
        with mock.patch.object(LM, "generate_ollama", lambda *a, **k: "local"):
            self.assertEqual(LM.generate("qwen3.5:9b", "p"), "local")

    def test_rules_v2_differs_only_in_rule_c(self):
        a, b = LM.STEP3_RULES.splitlines(), LM.STEP3_RULES_V2.splitlines()
        self.assertIn("{\"param\": \"ten\"}", LM.STEP3_RULES_V2)
        self.assertEqual([x for x in a if not x.startswith("C.")], [x for x in b if not x.startswith(("C.", "   bao giờ"))])

