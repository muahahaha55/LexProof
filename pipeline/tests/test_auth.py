# -*- coding: utf-8 -*-
"""Tests for accounts, roles and sessions (pipeline/auth.py, ADR-0042), including a real server on a free port."""
import os
import shutil
import sys
import tempfile
import threading
import time
import unittest
import urllib.error
import urllib.parse
import urllib.request
from http.server import ThreadingHTTPServer

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import auth as AU   # noqa: E402
import store as ST  # noqa: E402
import web as W     # noqa: E402

PW = "mat-khau-tot-123"


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *a, **k):
        return None


OPENER = urllib.request.build_opener(NoRedirect)


class PasswordTests(unittest.TestCase):
    def test_hash_verify_and_policy(self):
        h = AU.hash_password(PW)
        self.assertNotIn(PW, h)
        self.assertNotEqual(h, AU.hash_password(PW))          # salted
        self.assertTrue(AU.verify_password(PW, h))
        self.assertFalse(AU.verify_password(PW + "x", h))
        self.assertFalse(AU.verify_password(PW, "rac"))
        self.assertIsNotNone(AU.password_problem("ngan"))
        self.assertIsNotNone(AU.password_problem("phuong-phuong-1", "phuong"))
        self.assertIsNone(AU.password_problem(PW))

    def test_limiter_blocks_then_clears(self):
        lim = AU.LoginLimiter(max_fails=3, window=60)
        for _ in range(3):
            lim.fail("user:a")
        self.assertTrue(lim.blocked("user:a", "ip:1"))
        self.assertFalse(lim.blocked("user:b"))
        lim.clear("user:a")
        self.assertFalse(lim.blocked("user:a"))

    def test_next_is_same_site_only(self):
        self.assertEqual(AU.safe_next("/ask"), "/ask")
        for bad in ("//evil.com", "https://evil.com", "/\\evil.com", "", None):
            self.assertEqual(AU.safe_next(bad), "/")


class StoreAccountTests(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.mkdtemp(prefix="lexproof-auth-")
        self.st = ST.Store(os.path.join(self.dir, "t.db"))

    def tearDown(self):
        self.st.close()
        shutil.rmtree(self.dir, ignore_errors=True)

    def test_session_expiry_disable_and_hash_only(self):
        self.st.create_user("an", "Nguyễn An", "review", AU.hash_password(PW))
        tok = AU.new_token()
        self.st.create_session(AU.token_hash(tok), "an", 1)
        self.assertEqual(self.st.session_user(AU.token_hash(tok))["role"], "review")
        self.assertIsNone(self.st.session_user(AU.token_hash("khac")))
        rows = self.st.db.execute("SELECT token_hash FROM sessions").fetchall()
        self.assertNotIn(tok, [r[0] for r in rows])             # the database holds the hash, not the token
        self.st.update_user("an", disabled=1)                    # disabling ends the session
        self.assertIsNone(self.st.session_user(AU.token_hash(tok)))
        self.st.update_user("an", disabled=0)
        self.st.create_session(AU.token_hash("het"), "an", -1)   # already expired
        self.assertIsNone(self.st.session_user(AU.token_hash("het")))

    def test_retention_and_per_user_history(self):
        res = {"answer": {"kind": "unknown"}, "scope": {"kind": "inScope"}}
        self.st.log_ask("law44", "a", "q1", {}, res, "t", user="an")
        self.st.log_ask("law44", "a", "q2", {}, res, "t", user="binh")
        self.assertEqual([x["question"] for x in self.st.recent_asks(user="an")], ["q1"])
        self.assertEqual(len(self.st.recent_asks()), 2)
        self.st.db.execute("UPDATE asks SET at='2020-01-01T00:00:00' WHERE question='q1'")
        self.assertEqual(self.st.purge_asks(90), 1)
        self.assertEqual([x["question"] for x in self.st.recent_asks()], ["q2"])

    def test_old_database_gets_user_column(self):
        import sqlite3
        p = os.path.join(self.dir, "old.db")
        c = sqlite3.connect(p)
        c.execute("CREATE TABLE asks (id INTEGER PRIMARY KEY AUTOINCREMENT, at TEXT NOT NULL, module TEXT NOT NULL, act TEXT, "
                  "question TEXT, facts TEXT NOT NULL, answer_kind TEXT, status TEXT, scope TEXT, text TEXT NOT NULL)")
        c.commit()
        c.close()
        st = ST.Store(p)
        st.log_ask("m", "a", "q", {}, {}, "t", user="an")
        self.assertEqual(st.recent_asks(user="an")[0]["question"], "q")
        st.close()


class ServerTests(unittest.TestCase):
    """A real server with login on: redirect to login, wrong password, lockout, roles, reviewer from the account."""

    @classmethod
    def setUpClass(cls):
        cls.dir = tempfile.mkdtemp(prefix="lexproof-srv-")
        cls.old = (W.STORE, W.AUTH_REQUIRED, W.LIMITER, W.WORK)
        W.STORE = ST.Store(os.path.join(cls.dir, "s.db"))
        W.WORK, W.AUTH_REQUIRED, W.LIMITER = cls.dir, True, AU.LoginLimiter(max_fails=3, window=60)
        for name, role in (("hoi", "ask"), ("duyet", "review"), ("quan", "admin")):
            W.STORE.create_user(name, "Tên " + name, role, AU.hash_password(PW))
        cls.srv = ThreadingHTTPServer(("127.0.0.1", 0), W.Handler)
        cls.base = "http://127.0.0.1:%d" % cls.srv.server_address[1]
        threading.Thread(target=cls.srv.serve_forever, daemon=True).start()

    @classmethod
    def tearDownClass(cls):
        cls.srv.shutdown()
        cls.srv.server_close()
        W.STORE.close()
        W.STORE, W.AUTH_REQUIRED, W.LIMITER, W.WORK = cls.old
        shutil.rmtree(cls.dir, ignore_errors=True)

    def req(self, path, data=None, cookie=None, headers=None):
        h = dict(headers or {})
        if cookie:
            h["Cookie"] = cookie
        body = urllib.parse.urlencode(data).encode() if data is not None else None
        if body is not None:
            h.setdefault("Origin", self.base)
        try:
            r = OPENER.open(urllib.request.Request(self.base + path, data=body, headers=h), timeout=30)
        except urllib.error.HTTPError as e:
            r = e
        return r.status if hasattr(r, "status") else r.code, r.headers, r.read().decode("utf-8", "replace")

    def login(self, name, pw=PW):
        code, hd, _ = self.req("/login", {"name": name, "password": pw, "next": "/help"})
        return code, hd

    def cookie_of(self, name):
        code, hd = self.login(name)
        self.assertEqual(code, 303)
        sc = hd["Set-Cookie"]
        self.assertIn("HttpOnly", sc)
        self.assertIn("SameSite=Strict", sc)
        return sc.split(";")[0]

    def test_anonymous_is_sent_to_login_and_healthz_is_minimal(self):
        code, hd, _ = self.req("/help")
        self.assertEqual((code, hd["Location"].split("?")[0]), (303, "/login"))
        code, _, body = self.req("/healthz")
        self.assertEqual(code, 200)
        self.assertNotIn("commit", body)          # no version or path for anonymous visitors

    def test_roles(self):
        ask, rev, adm = self.cookie_of("hoi"), self.cookie_of("duyet"), self.cookie_of("quan")
        self.assertEqual(self.req("/help", cookie=ask)[0], 200)
        self.assertEqual(self.req("/docs", cookie=ask)[0], 403)
        self.assertEqual(self.req("/admin", cookie=rev)[0], 403)
        self.assertEqual(self.req("/docs", cookie=rev)[0], 200)
        code, _, body = self.req("/admin", cookie=adm)
        self.assertEqual(code, 200)
        self.assertIn("denied", body)             # the refused attempts above are in the audit log
        self.assertIn("commit", self.req("/healthz", cookie=adm)[2])

    def test_wrong_password_then_lockout(self):
        for _ in range(3):
            self.assertEqual(self.login("hoi", "sai-mat-khau-1")[0], 401)
        self.assertEqual(self.login("hoi")[0], 429)       # even the right password: locked for a while

    def test_logout_ends_the_session_and_foreign_origin_is_refused(self):
        c = self.cookie_of("quan")
        self.assertEqual(self.req("/help", cookie=c)[0], 200)
        self.req("/logout", {}, cookie=c)
        self.assertEqual(self.req("/help", cookie=c)[0], 303)
        code, _, _ = self.req("/login", {"name": "x", "password": "y"}, headers={"Origin": "https://evil.example"})
        self.assertEqual(code, 403)

    def test_forgotten_password_reset_is_single_use_and_ends_sessions(self):
        W.STORE.create_user("quen", "Người quên", "ask", AU.hash_password(PW))
        old = self.cookie_of("quen")
        tok = AU.new_token()
        W.STORE.create_reset(AU.token_hash(tok), "quen", 60)
        self.assertEqual(self.req("/reset?token=" + tok)[0], 200)
        self.assertEqual(self.req("/reset?token=sai")[0], 400)
        self.assertEqual(self.req("/reset", {"token": tok, "password": "ngan", "password2": "ngan"})[0], 400)
        self.assertEqual(self.req("/reset", {"token": tok, "password": PW + "x", "password2": "khac-nhau-123"})[0], 400)
        code, hd, _ = self.req("/reset", {"token": tok, "password": "mat-khau-moi-456", "password2": "mat-khau-moi-456"})
        self.assertEqual((code, hd["Location"]), (303, "/login?done=1"))
        self.assertEqual(self.req("/help", cookie=old)[0], 303)                       # old session ended
        self.assertEqual(self.req("/reset", {"token": tok, "password": "lan-hai-123456", "password2": "lan-hai-123456"})[0], 400)
        self.assertEqual(self.login("quen", PW)[0], 401)                              # old password no longer works
        self.assertEqual(self.login("quen", "mat-khau-moi-456")[0], 303)

    def test_new_reset_cancels_the_old_one_and_expiry(self):
        W.STORE.create_user("het", "Hết hạn", "ask", AU.hash_password(PW))
        a, b, c = AU.new_token(), AU.new_token(), AU.new_token()
        W.STORE.create_reset(AU.token_hash(a), "het", 60)
        W.STORE.create_reset(AU.token_hash(b), "het", 60)
        self.assertIsNone(W.STORE.reset_user(AU.token_hash(a)))
        self.assertEqual(W.STORE.reset_user(AU.token_hash(b)), "het")
        self.assertTrue(W.STORE.use_reset(AU.token_hash(b)))
        self.assertFalse(W.STORE.use_reset(AU.token_hash(b)))        # single use
        W.STORE.create_reset(AU.token_hash(c), "het", -1)            # already expired
        self.assertIsNone(W.STORE.reset_user(AU.token_hash(c)))
        self.assertFalse(W.STORE.use_reset(AU.token_hash(c)))

    def test_change_own_password(self):
        W.STORE.create_user("doi", "Người đổi", "ask", AU.hash_password(PW))
        c = self.cookie_of("doi")
        self.assertEqual(self.req("/account", {"current": "sai-mat-khau-1", "password": "mat-khau-moi-789", "password2": "mat-khau-moi-789"}, cookie=c)[0], 400)
        code, hd, _ = self.req("/account", {"current": PW, "password": "mat-khau-moi-789", "password2": "mat-khau-moi-789"}, cookie=c)
        self.assertEqual(code, 303)
        new_cookie = hd["Set-Cookie"].split(";")[0]
        self.assertEqual(self.req("/help", cookie=c)[0], 303)            # the old session ended
        self.assertEqual(self.req("/help", cookie=new_cookie)[0], 200)   # this browser stays signed in
        self.assertEqual(self.login("doi", PW)[0], 401)
        self.assertEqual(self.login("doi", "mat-khau-moi-789")[0], 303)

    def test_login_form_posts_work_when_the_browser_sends_origin_null(self):
        # what Chrome sent for a form post under «Referrer-Policy: no-referrer»: the login must still work
        code, hd, _ = self.req("/login", {"name": "hoi", "password": PW}, headers={"Origin": "null", "Sec-Fetch-Site": "same-origin"})
        self.assertEqual(code, 303)
        self.assertEqual(self.req("/login", {"name": "hoi", "password": PW}, headers={"Origin": "null"})[0], 403)
        self.assertIn("same-origin", self.req("/login")[1]["Referrer-Policy"])

    def test_wrong_password_is_explained_and_forgot_password_goes_to_the_admin(self):
        W.STORE.create_user("lang", "Người lãng", "ask", AU.hash_password(PW))
        code, _, body = self.req("/login", {"name": "lang", "password": "sai-mat-khau-1"})
        self.assertEqual(code, 401)
        self.assertIn("Sai tên đăng nhập hoặc mật khẩu", body)
        self.assertIn("Còn 2 lần", body)                          # 3 allowed in this server, one used
        self.assertIn('value="lang"', body)                       # the name is kept, only the password is retyped
        self.assertIn('href="/forgot"', body)                     # the button is there
        # forgot password: same page for a real and a made-up name; only the real one reaches the admin
        a = self.req("/forgot", {"name": "lang"})
        b = self.req("/forgot", {"name": "khong-co-that"})
        self.assertEqual(a[0], 200)
        self.assertEqual(a[2], b[2])
        adm = self.cookie_of("quan")
        page = self.req("/admin", cookie=adm)[2]
        self.assertIn("Yêu cầu đặt lại mật khẩu đang chờ", page)
        self.assertIn(">lang<", page)
        self.assertNotIn("khong-co-that</td>", page)
        code, _, link = self.req("/admin/reset", {"name": "lang"}, cookie=adm)
        self.assertEqual(code, 200)
        tok = link.split("/reset?token=")[1].split('"')[0]
        self.assertEqual(self.req("/reset?token=" + tok)[0], 200)   # the link works
        self.assertNotIn("Yêu cầu đặt lại mật khẩu đang chờ", self.req("/admin", cookie=adm)[2])
        self.assertEqual(self.req("/admin/reset", {"name": "lang"}, cookie=self.cookie_of("hoi"))[0], 403)   # not for non-admins

    def test_menu_follows_the_role(self):
        ask, rev = self.cookie_of("hoi"), self.cookie_of("duyet")
        self.assertNotIn('href="/docs"', self.req("/help", cookie=ask)[2])
        self.assertIn('href="/docs"', self.req("/help", cookie=rev)[2])
        self.assertIn("Đăng xuất", self.req("/help", cookie=ask)[2])
        self.assertIn("Chỉ câu hỏi của bạn", self.req("/history", cookie=ask)[2])


if __name__ == "__main__":
    unittest.main()
