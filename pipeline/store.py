# -*- coding: utf-8 -*-
"""Persistent state of the local web system (ADR-0041). UNTRUSTED, like the rest of pipeline/.

SQLite from the Python standard library, one file (default eval/web/lexproof.db). Two tables:

- jobs: background work (Lean on a draft, model translation, promote). A job that was running when the server stopped
  is marked "interrupted" at the next start, never "done": its result is unknown (fail closed).
- asks: every question answered on /ask, with the deterministic answer that was shown. A log, never read back.
- answers: the case runner's output for one question, keyed by the sha256 of every Lean source the runner depends on
  plus the question. The runner is deterministic, so the same key gives the same output; any change to a Lean file or
  to pipeline/ask.py changes the key, so a stale answer cannot be served.

Jobs run on a bounded pool: at most `workers` at once and at most `max_queue` waiting; past that `submit` refuses with
QueueFull and the page says so, instead of piling up Lean processes.
"""
import datetime
import json
import os
import sqlite3
import threading
import traceback
import uuid
from concurrent.futures import ThreadPoolExecutor

SCHEMA = """
CREATE TABLE IF NOT EXISTS jobs (
  id TEXT PRIMARY KEY, label TEXT NOT NULL, status TEXT NOT NULL,
  result TEXT, error TEXT, created TEXT NOT NULL, started TEXT, finished TEXT);
CREATE TABLE IF NOT EXISTS asks (
  id INTEGER PRIMARY KEY AUTOINCREMENT, at TEXT NOT NULL, module TEXT NOT NULL, act TEXT,
  question TEXT, facts TEXT NOT NULL, answer_kind TEXT, status TEXT, scope TEXT, text TEXT NOT NULL);
CREATE INDEX IF NOT EXISTS asks_at ON asks(at);
CREATE TABLE IF NOT EXISTS answers (key TEXT PRIMARY KEY, module TEXT NOT NULL, result TEXT NOT NULL, created TEXT NOT NULL);
"""
STATUSES = ("queued", "running", "done", "failed", "interrupted")


class QueueFull(Exception):
    pass


def now():
    return datetime.datetime.now().isoformat(timespec="seconds")


class Store:
    def __init__(self, path, workers=1, max_queue=8):
        self.path = path
        os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
        self.lock = threading.Lock()
        self.db = sqlite3.connect(path, check_same_thread=False)
        self.db.row_factory = sqlite3.Row
        with self.lock, self.db:
            self.db.execute("PRAGMA journal_mode=WAL")
            self.db.executescript(SCHEMA)
            self.interrupted_at_start = self.db.execute(
                "UPDATE jobs SET status='interrupted', finished=?, error=COALESCE(error, ?) "
                "WHERE status IN ('queued','running')",
                (now(), "máy chủ dừng khi việc chưa xong; kết quả không biết")).rowcount
        self.workers, self.max_queue = workers, max_queue
        self.last_backup = None
        self.pool = ThreadPoolExecutor(max_workers=workers, thread_name_prefix="job")

    # ---------------------------------------------------------------- jobs

    def _set(self, jid, **kw):
        cols = ", ".join("%s=?" % k for k in kw)
        with self.lock, self.db:
            self.db.execute("UPDATE jobs SET %s WHERE id=?" % cols, (*kw.values(), jid))

    def counts(self):
        with self.lock:
            rows = self.db.execute("SELECT status, COUNT(*) n FROM jobs GROUP BY status").fetchall()
        c = {s: 0 for s in STATUSES}
        c.update({r["status"]: r["n"] for r in rows})
        return c

    def submit(self, label, fn):
        """Queue `fn` (no arguments, returns something JSON can hold). Returns the job id; raises QueueFull."""
        with self.lock, self.db:
            waiting = self.db.execute("SELECT COUNT(*) FROM jobs WHERE status='queued'").fetchone()[0]
            if waiting >= self.max_queue:
                raise QueueFull("đã có %d việc đang chờ (tối đa %d)" % (waiting, self.max_queue))
            jid = uuid.uuid4().hex[:10]
            self.db.execute("INSERT INTO jobs(id, label, status, created) VALUES (?,?,?,?)",
                            (jid, label, "queued", now()))

        def work():
            self._set(jid, status="running", started=now())
            try:
                res = fn()
                self._set(jid, status="done", finished=now(), result=json.dumps(res, ensure_ascii=False))
            except Exception as e:   # noqa: BLE001 - kept for the user, never swallowed
                self._set(jid, status="failed", finished=now(),
                          error="%s\n%s" % (e, traceback.format_exc()[-2000:]))
        self.pool.submit(work)
        return jid

    def job(self, jid):
        with self.lock:
            r = self.db.execute("SELECT * FROM jobs WHERE id=?", (jid,)).fetchone()
        if r is None:
            return None
        j = dict(r)
        j["result"] = json.loads(j["result"]) if j["result"] else None
        return j

    def recent_jobs(self, limit=20):
        with self.lock:
            return [dict(r) for r in self.db.execute(
                "SELECT id, label, status, created, started, finished FROM jobs ORDER BY created DESC LIMIT ?",
                (limit,))]

    # ---------------------------------------------------------------- asks

    def log_ask(self, module, act, question, facts, res, text):
        ans = (res or {}).get("answer") or {}
        with self.lock, self.db:
            self.db.execute(
                "INSERT INTO asks(at, module, act, question, facts, answer_kind, status, scope, text) "
                "VALUES (?,?,?,?,?,?,?,?,?)",
                (now(), module, act, question, json.dumps(facts, ensure_ascii=False), ans.get("kind"),
                 ans.get("status"), ((res or {}).get("scope") or {}).get("kind"), text))

    def recent_asks(self, limit=50):
        with self.lock:
            return [dict(r) for r in self.db.execute(
                "SELECT id, at, module, act, question, answer_kind, status, scope FROM asks ORDER BY id DESC LIMIT ?",
                (limit,))]

    # ---------------------------------------------------------------- answer cache

    def cached_answer(self, key):
        with self.lock:
            r = self.db.execute("SELECT result FROM answers WHERE key=?", (key,)).fetchone()
        return json.loads(r["result"]) if r else None

    def save_answer(self, key, module, result):
        with self.lock, self.db:
            self.db.execute("INSERT OR REPLACE INTO answers(key, module, result, created) VALUES (?,?,?,?)",
                            (key, module, json.dumps(result, ensure_ascii=False), now()))

    # ---------------------------------------------------------------- backup

    def backup(self, folder, keep=7):
        """Consistent copy through SQLite's backup API (safe while the server runs); keeps the newest `keep` copies."""
        os.makedirs(folder, exist_ok=True)
        dest = os.path.join(folder, "lexproof-%s.db" % datetime.datetime.now().strftime("%Y%m%d-%H%M%S"))
        out = sqlite3.connect(dest)
        try:
            with self.lock:
                self.db.backup(out)
        finally:
            out.close()
        old = sorted(f for f in os.listdir(folder) if f.startswith("lexproof-") and f.endswith(".db"))
        for f in old[:-keep]:
            os.remove(os.path.join(folder, f))
        self.last_backup = dest
        return dest

    # ---------------------------------------------------------------- health

    def ok(self):
        try:
            with self.lock:
                self.db.execute("SELECT 1").fetchone()
            return True
        except sqlite3.Error:
            return False

    def close(self):
        self.pool.shutdown(wait=False, cancel_futures=True)
        with self.lock:
            self.db.close()
