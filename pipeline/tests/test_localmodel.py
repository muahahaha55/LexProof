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
