# -*- coding: utf-8 -*-
"""Tests for the web system's persistent store (pipeline/store.py, ADR-0041)."""
import os
import shutil
import sys
import tempfile
import threading
import time
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import store as ST   # noqa: E402


def wait(st, jid, timeout=10):
    end = time.time() + timeout
    while time.time() < end:
        j = st.job(jid)
        if j["status"] not in ("queued", "running"):
            return j
        time.sleep(0.02)
    raise AssertionError("job did not finish")


class StoreTests(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.mkdtemp(prefix="lexproof-store-")
        self.path = os.path.join(self.dir, "t.db")

    def tearDown(self):
        shutil.rmtree(self.dir, ignore_errors=True)

    def test_job_result_and_error_are_kept_across_restart(self):
        st = ST.Store(self.path)
        ok = wait(st, st.submit("ok", lambda: {"report": "r.md"}))
        bad = wait(st, st.submit("bad", lambda: 1 / 0))
        st.close()
        st = ST.Store(self.path)
        self.assertEqual(st.job(ok["id"])["result"], {"report": "r.md"})
        self.assertEqual(st.job(bad["id"])["status"], "failed")
        self.assertIn("ZeroDivisionError", st.job(bad["id"])["error"])
        st.close()

    def test_running_job_is_interrupted_not_done_after_restart(self):
        st = ST.Store(self.path)
        gate = threading.Event()
        jid = st.submit("slow", lambda: gate.wait(5))
        time.sleep(0.2)
        st.db.close()                       # the server dies: nothing is written after this
        st2 = ST.Store(self.path)
        self.assertEqual(st2.interrupted_at_start, 1)
        j = st2.job(jid)
        self.assertEqual(j["status"], "interrupted")
        self.assertIsNone(j["result"])
        gate.set()
        st2.close()

    def test_queue_is_bounded(self):
        st = ST.Store(self.path, workers=1, max_queue=1)
        gate = threading.Event()
        st.submit("busy", lambda: gate.wait(5))
        time.sleep(0.2)                     # the first job is running, not waiting
        st.submit("waits", lambda: None)
        with self.assertRaises(ST.QueueFull):
            st.submit("refused", lambda: None)
        gate.set()
        st.close()

    def test_asks_are_logged_newest_first(self):
        st = ST.Store(self.path)
        st.log_ask("law44", "uong_ruou_bia", None, {"situation": {}}, {"answer": {"kind": "unknown"}, "scope": {"kind": "inScope"}}, "t1")
        st.log_ask("law44", "ban_ruou_bia", "câu hỏi", {"situation": {}},
                   {"answer": {"kind": "status", "status": "forbidden"}, "scope": {"kind": "inScope"}}, "t2")
        a = st.recent_asks()
        self.assertEqual([x["act"] for x in a], ["ban_ruou_bia", "uong_ruou_bia"])
        self.assertEqual(a[0]["status"], "forbidden")
        self.assertTrue(st.ok())
        st.close()

    def test_answer_cache_is_bounded(self):
        st = ST.Store(self.path)
        st.MAX_ANSWERS = 3
        for i in range(5):
            st.save_answer("k%d" % i, "m", {"i": i})
        self.assertIsNone(st.cached_answer("k0"))
        self.assertIsNone(st.cached_answer("k1"))
        self.assertEqual(st.cached_answer("k4"), {"i": 4})
        st.close()

    def test_answer_cache_and_backup(self):
        st = ST.Store(self.path)
        self.assertIsNone(st.cached_answer("k"))
        st.save_answer("k", "law44", {"answer": {"kind": "status", "status": "forbidden"}})
        self.assertEqual(st.cached_answer("k")["answer"]["status"], "forbidden")
        folder = os.path.join(self.dir, "backups")
        for _ in range(3):
            st.backup(folder, keep=2)
            time.sleep(1.1)                 # names carry the second
        self.assertEqual(len(os.listdir(folder)), 2)
        st.close()
        st = ST.Store(os.path.join(folder, sorted(os.listdir(folder))[-1]))   # the copy opens and holds the data
        self.assertEqual(st.cached_answer("k")["answer"]["status"], "forbidden")
        st.close()


if __name__ == "__main__":
    unittest.main()
