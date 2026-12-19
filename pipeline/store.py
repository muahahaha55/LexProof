# -*- coding: utf-8 -*-
"""Persistent state of the local web system (ADR-0041). UNTRUSTED, like the rest of pipeline/.

SQLite from the Python standard library, one file (default eval/web/lexproof.db). Two tables:

- jobs: background work (Lean on a draft, model translation, promote). A job that was running when the server stopped
  is marked "interrupted" at the next start, never "done": its result is unknown (fail closed).
- asks: every question answered on /ask, with the deterministic answer that was shown. A log, never read back.
- users, sessions, audit (ADR-0042): accounts with a salted scrypt password hash and a role, login sessions kept as the
  sha256 of the cookie token (a copy of the database does not hold usable tokens), and an append-only log of who did what.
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
CREATE TABLE IF NOT EXISTS users (
  name TEXT PRIMARY KEY, display TEXT NOT NULL, role TEXT NOT NULL, pw TEXT NOT NULL,
  disabled INTEGER NOT NULL DEFAULT 0, created TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS sessions (token_hash TEXT PRIMARY KEY, user TEXT NOT NULL, created TEXT NOT NULL, expires TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS resets (token_hash TEXT PRIMARY KEY, user TEXT NOT NULL, created TEXT NOT NULL, expires TEXT NOT NULL, used INTEGER NOT NULL DEFAULT 0);
CREATE TABLE IF NOT EXISTS reset_requests (id INTEGER PRIMARY KEY AUTOINCREMENT, user TEXT NOT NULL, at TEXT NOT NULL, done TEXT);
CREATE TABLE IF NOT EXISTS audit (
  id INTEGER PRIMARY KEY AUTOINCREMENT, at TEXT NOT NULL, user TEXT, action TEXT NOT NULL, target TEXT, detail TEXT);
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
            if "user" not in [r[1] for r in self.db.execute("PRAGMA table_info(asks)")]:
                self.db.execute("ALTER TABLE asks ADD COLUMN user TEXT")   # databases made before ADR-0042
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

    def log_ask(self, module, act, question, facts, res, text, user=None):
        ans = (res or {}).get("answer") or {}
        with self.lock, self.db:
            self.db.execute(
                "INSERT INTO asks(at, module, act, question, facts, answer_kind, status, scope, text, user) "
                "VALUES (?,?,?,?,?,?,?,?,?,?)",
                (now(), module, act, question, json.dumps(facts, ensure_ascii=False), ans.get("kind"),
                 ans.get("status"), ((res or {}).get("scope") or {}).get("kind"), text, user))

    def recent_asks(self, limit=50, user=None):
        """Newest first. `user` set: only that account's questions (what a non-admin may see)."""
        sql = "SELECT id, at, module, act, question, answer_kind, status, scope, user FROM asks %s ORDER BY id DESC LIMIT ?"
        with self.lock:
            if user is None:
                rows = self.db.execute(sql % "", (limit,))
            else:
                rows = self.db.execute(sql % "WHERE user=?", (user, limit))
            return [dict(r) for r in rows]

    def purge_asks(self, days):
        """Deletes questions older than `days` (privacy retention). Returns how many."""
        cut = (datetime.datetime.now() - datetime.timedelta(days=days)).isoformat(timespec="seconds")
        with self.lock, self.db:
            return self.db.execute("DELETE FROM asks WHERE at < ?", (cut,)).rowcount

    # ---------------------------------------------------------------- accounts, sessions, audit

    def create_user(self, name, display, role, pw_hash):
        with self.lock, self.db:
            self.db.execute("INSERT INTO users(name, display, role, pw, created) VALUES (?,?,?,?,?)",
                            (name, display, role, pw_hash, now()))

    def user(self, name):
        with self.lock:
            r = self.db.execute("SELECT * FROM users WHERE name=?", (name,)).fetchone()
        return dict(r) if r else None

    def users(self):
        with self.lock:
            return [dict(r) for r in self.db.execute("SELECT name, display, role, disabled, created FROM users ORDER BY name")]

    def update_user(self, name, **kw):
        cols = ", ".join("%s=?" % k for k in kw)
        with self.lock, self.db:
            n = self.db.execute("UPDATE users SET %s WHERE name=?" % cols, (*kw.values(), name)).rowcount
            if "pw" in kw or kw.get("disabled"):   # a new password or a disabled account ends every session
                self.db.execute("DELETE FROM sessions WHERE user=?", (name,))
        return n

    def create_session(self, token_hash, user, hours):
        exp = (datetime.datetime.now() + datetime.timedelta(hours=hours)).isoformat(timespec="seconds")
        with self.lock, self.db:
            self.db.execute("DELETE FROM sessions WHERE expires < ?", (now(),))
            self.db.execute("INSERT INTO sessions(token_hash, user, created, expires) VALUES (?,?,?,?)",
                            (token_hash, user, now(), exp))

    def session_user(self, token_hash):
        """The enabled account behind a live session, or None."""
        with self.lock:
            r = self.db.execute(
                "SELECT u.name, u.display, u.role FROM sessions s JOIN users u ON u.name = s.user "
                "WHERE s.token_hash=? AND s.expires > ? AND u.disabled = 0", (token_hash, now())).fetchone()
        return dict(r) if r else None

    def delete_session(self, token_hash):
        with self.lock, self.db:
            self.db.execute("DELETE FROM sessions WHERE token_hash=?", (token_hash,))

    def request_reset(self, name):
        """A user says they forgot the password. Only an existing enabled account is recorded (the caller shows the same page
        either way, so the form does not reveal which names exist). One open request per account."""
        with self.lock, self.db:
            u = self.db.execute("SELECT name FROM users WHERE name=? AND disabled=0", (name,)).fetchone()
            if not u or self.db.execute("SELECT 1 FROM reset_requests WHERE user=? AND done IS NULL", (name,)).fetchone():
                return False
            self.db.execute("INSERT INTO reset_requests(user, at) VALUES (?,?)", (name, now()))
            return True

    def open_reset_requests(self):
        with self.lock:
            return [dict(r) for r in self.db.execute("SELECT id, user, at FROM reset_requests WHERE done IS NULL ORDER BY id")]

    def close_reset_requests(self, name):
        with self.lock, self.db:
            self.db.execute("UPDATE reset_requests SET done=? WHERE user=? AND done IS NULL", (now(), name))

    def create_reset(self, token_hash, user, minutes):
        """A single-use password reset. Older unused resets of the same account stop working."""
        exp = (datetime.datetime.now() + datetime.timedelta(minutes=minutes)).isoformat(timespec="seconds")
        with self.lock, self.db:
            self.db.execute("UPDATE resets SET used=1 WHERE user=?", (user,))
            self.db.execute("INSERT INTO resets(token_hash, user, created, expires) VALUES (?,?,?,?)", (token_hash, user, now(), exp))

    def reset_user(self, token_hash):
        """The enabled account a live, unused reset belongs to (does not use it up), or None."""
        with self.lock:
            r = self.db.execute("SELECT u.name FROM resets r JOIN users u ON u.name = r.user "
                                "WHERE r.token_hash=? AND r.used=0 AND r.expires > ? AND u.disabled=0", (token_hash, now())).fetchone()
        return r["name"] if r else None

    def use_reset(self, token_hash):
        """Atomically uses the reset up; True for exactly one caller."""
        with self.lock, self.db:
            return self.db.execute("UPDATE resets SET used=1 WHERE token_hash=? AND used=0 AND expires > ?",
                                   (token_hash, now())).rowcount == 1

    def audit(self, user, action, target=None, detail=None):
        with self.lock, self.db:
            self.db.execute("INSERT INTO audit(at, user, action, target, detail) VALUES (?,?,?,?,?)",
                            (now(), user, action, target, detail))

    def recent_audit(self, limit=100):
        with self.lock:
            return [dict(r) for r in self.db.execute("SELECT * FROM audit ORDER BY id DESC LIMIT ?", (limit,))]

    # ---------------------------------------------------------------- answer cache

    def cached_answer(self, key):
        with self.lock:
            r = self.db.execute("SELECT result FROM answers WHERE key=?", (key,)).fetchone()
        return json.loads(r["result"]) if r else None

    MAX_ANSWERS = 50000   # cached answers kept; past that the oldest go (a miss only costs one Lean run)

    def save_answer(self, key, module, result):
        with self.lock, self.db:
            self.db.execute("INSERT OR REPLACE INTO answers(key, module, result, created) VALUES (?,?,?,?)",
                            (key, module, json.dumps(result, ensure_ascii=False), now()))
            n = self.db.execute("SELECT COUNT(*) FROM answers").fetchone()[0]
            if n > self.MAX_ANSWERS:
                self.db.execute("DELETE FROM answers WHERE key IN (SELECT key FROM answers ORDER BY created, rowid LIMIT ?)",
                                (n - self.MAX_ANSWERS,))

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
