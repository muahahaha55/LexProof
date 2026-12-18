# -*- coding: utf-8 -*-
"""Accounts, passwords and roles for the web system (ADR-0042). UNTRUSTED, like the rest of pipeline/.

Passwords: salted scrypt from the standard library (no extra package). Sessions: a random token in an HttpOnly,
SameSite=Strict cookie; the database keeps only its sha256. Roles: ask < review < admin.

Account management is a command line, not a web page, so there is no way to make an administrator from the network:

    python pipeline/auth.py create NAME --role ask|review|admin [--display "Tên hiển thị"] [--data-dir eval/web]
    python pipeline/auth.py passwd NAME        python pipeline/auth.py disable NAME      python pipeline/auth.py enable NAME
    python pipeline/auth.py reset NAME [--minutes 60]     one-time link for a user who forgot the password
    python pipeline/auth.py list

Forgotten password: there is no e-mail in this system. The user asks the administrator, who runs `reset NAME` and sends the
printed path (prefixed with the site address). The link works once, for 60 minutes, and a new one cancels the old one.
A signed-in user changes the password on the «Tài khoản» page (current password required).
"""
import argparse
import base64
import getpass
import hashlib
import hmac
import os
import re
import secrets
import sqlite3
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import store as ST   # noqa: E402

ROLES = {"ask": 1, "review": 2, "admin": 3}
ROLE_VI = {"ask": "hỏi", "review": "duyệt", "admin": "quản trị"}
MIN_PASSWORD = 10
COOKIE = "lexproof_session"
N, R, P = 2 ** 14, 8, 1


def hash_password(pw):
    salt = os.urandom(16)
    h = hashlib.scrypt(pw.encode("utf-8"), salt=salt, n=N, r=R, p=P, dklen=32)
    return "scrypt$%d$%d$%d$%s$%s" % (N, R, P, base64.b64encode(salt).decode(), base64.b64encode(h).decode())


def verify_password(pw, stored):
    try:
        alg, n, r, p, salt, h = stored.split("$")
        if alg != "scrypt":
            return False
        got = hashlib.scrypt(pw.encode("utf-8"), salt=base64.b64decode(salt), n=int(n), r=int(r), p=int(p), dklen=32)
        return hmac.compare_digest(got, base64.b64decode(h))
    except (ValueError, TypeError):
        return False


_DUMMY = hash_password("không có tài khoản này")   # checked for unknown names, so «no such user» costs the same time


def password_problem(pw, name=""):
    if len(pw) < MIN_PASSWORD:
        return "mật khẩu cần ít nhất %d ký tự" % MIN_PASSWORD
    if name and name.lower() in pw.lower():
        return "mật khẩu không được chứa tên đăng nhập"
    if len(set(pw)) < 5:
        return "mật khẩu quá đơn giản"
    return None


def check_login(store, name, pw):
    """The account when name and password are right and the account is enabled, else None."""
    u = store.user(name) if re.fullmatch(r"[A-Za-z0-9._-]{1,40}", name or "") else None
    ok = verify_password(pw or "", u["pw"] if u else _DUMMY)
    return u if (u and ok and not u["disabled"]) else None


def new_token():
    return secrets.token_urlsafe(32)


def token_hash(token):
    return hashlib.sha256(token.encode("utf-8")).hexdigest()


def token_from_cookie(header):
    for part in (header or "").split(";"):
        k, _, v = part.strip().partition("=")
        if k == COOKIE and v:
            return v
    return None


def has_role(user, need):
    return bool(user) and ROLES.get(user["role"], 0) >= ROLES[need]


def safe_next(path):
    """Where to go after login: a path on this site only (never another host)."""
    return path if path and path.startswith("/") and not path.startswith("//") and "\\" not in path else "/"


class LoginLimiter:
    """At most `max_fails` wrong passwords per account name and per client address in `window` seconds."""

    def __init__(self, max_fails=5, window=900):
        self.max, self.window, self.fails, self.lock = max_fails, window, {}, threading.Lock()

    def _recent(self, key):
        cut = time.time() - self.window
        self.fails[key] = [t for t in self.fails.get(key, []) if t > cut]
        return self.fails[key]

    def remaining(self, *keys):
        """Attempts left before the first of `keys` is blocked."""
        with self.lock:
            return max(0, self.max - max(len(self._recent(k)) for k in keys))

    def blocked(self, *keys):
        with self.lock:
            return any(len(self._recent(k)) >= self.max for k in keys)

    def fail(self, *keys):
        with self.lock:
            for k in keys:
                self._recent(k).append(time.time())

    def clear(self, *keys):
        with self.lock:
            for k in keys:
                self.fails.pop(k, None)


# ------------------------------------------------------------------ command line

def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--data-dir", default=os.environ.get("LEXPROOF_DATA", os.path.join(os.path.dirname(HERE), "eval", "web")))
    sub = ap.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("create")
    c.add_argument("name")
    c.add_argument("--role", choices=sorted(ROLES), required=True)
    c.add_argument("--display", help="tên hiển thị; người duyệt ghi tên này trên phiếu")
    for cmd in ("passwd", "disable", "enable"):
        sub.add_parser(cmd).add_argument("name")
    sub.add_parser("list")
    rs = sub.add_parser("reset")
    rs.add_argument("name")
    rs.add_argument("--minutes", type=int, default=60)
    a = ap.parse_args(argv)
    os.makedirs(a.data_dir, exist_ok=True)
    st = ST.Store(os.path.join(a.data_dir, "lexproof.db"))
    try:
        if a.cmd == "list":
            for u in st.users():
                print("%-20s %-9s %s%s" % (u["name"], u["role"], u["display"], "  (đã khóa)" if u["disabled"] else ""))
            return 0
        if a.cmd == "create":
            if not re.fullmatch(r"[A-Za-z0-9._-]{1,40}", a.name):
                sys.exit("tên đăng nhập chỉ gồm chữ không dấu, số, . _ - (tối đa 40 ký tự)")
            if st.user(a.name):
                sys.exit("đã có tài khoản «%s»" % a.name)
        elif not st.user(a.name):
            sys.exit("không có tài khoản «%s»" % a.name)
        if a.cmd == "reset":
            tok = new_token()
            st.create_reset(token_hash(tok), a.name, a.minutes)
            st.audit("(dòng lệnh)", "user-reset-link", a.name, "%d phút" % a.minutes)
            print("Liên kết đặt lại mật khẩu cho %s (dùng một lần, hết hạn sau %d phút):\n  /reset?token=%s\n"
                  "Gửi cho người dùng kèm địa chỉ trang web, ví dụ http://127.0.0.1:8765/reset?token=..." % (a.name, a.minutes, tok))
            return 0
        if a.cmd in ("create", "passwd"):
            pw = getpass.getpass("Mật khẩu: ")
            if pw != getpass.getpass("Nhập lại: "):
                sys.exit("hai lần nhập khác nhau")
            why = password_problem(pw, a.name)
            if why:
                sys.exit(why)
            if a.cmd == "create":
                st.create_user(a.name, a.display or a.name, a.role, hash_password(pw))
            else:
                st.update_user(a.name, pw=hash_password(pw))
        else:
            st.update_user(a.name, disabled=1 if a.cmd == "disable" else 0)
        st.audit("(dòng lệnh)", "user-" + a.cmd, a.name, None)
        print("xong: %s %s" % (a.cmd, a.name))
        return 0
    finally:
        st.close()


if __name__ == "__main__":
    sys.exit(main())
