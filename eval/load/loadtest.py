# -*- coding: utf-8 -*-
"""Load test of the local web system's question page (ADR-0041). Run against a server you started:

    python pipeline/web.py --port 8797 --data-dir <empty folder>
    python eval/load/loadtest.py --url http://127.0.0.1:8797 --out eval/load/results-<date>.md

Two scenarios, each at several concurrency levels:
- distinct: every request a different question (cache miss: one Lean run each);
- repeat: the same question again and again (cache hit after the first).
Reports per level: requests, HTTP codes, median / 95th percentile / max latency, wall time.
"""
import argparse
import concurrent.futures as cf
import datetime
import statistics
import time
import urllib.error
import urllib.parse
import urllib.request

AGES = ["chưa đủ 18 tuổi", "từ đủ 18 tuổi trở lên"]


def question(i):
    # every i a different cache key: the clause asked about runs over Điều 1..36, khoản 1..20 (each still one Lean run)
    return {"act": "uong_ruou_bia", "s:tuoi_nguoi_uong": AGES[i % 2],
            "clause": "Điều %d khoản %d" % (1 + (i // 2) % 36, 1 + (i // 72) % 20)}


def post(url, form):
    body = urllib.parse.urlencode(form).encode("utf-8")
    req = urllib.request.Request(url + "/ask/law44", data=body, method="POST",
                                 headers={"Content-Type": "application/x-www-form-urlencoded", "Origin": url})
    t = time.time()
    try:
        with urllib.request.urlopen(req, timeout=300) as r:
            r.read()
            code = r.status
    except urllib.error.HTTPError as e:
        code = e.code
    except OSError:
        code = "lỗi mạng"
    return code, time.time() - t


def level(url, conc, n, make):
    t = time.time()
    with cf.ThreadPoolExecutor(max_workers=conc) as ex:
        res = list(ex.map(lambda i: post(url, make(i)), range(n)))
    wall = time.time() - t
    lat = sorted(x for _, x in res)
    codes = {}
    for c, _ in res:
        codes[c] = codes.get(c, 0) + 1
    p95 = lat[min(len(lat) - 1, int(round(0.95 * (len(lat) - 1))))]
    return {"conc": conc, "n": n, "codes": codes, "p50": statistics.median(lat), "p95": p95, "max": lat[-1], "wall": wall}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--url", default="http://127.0.0.1:8797")
    ap.add_argument("--levels", default="1,4,8,16")
    ap.add_argument("--out")
    a = ap.parse_args()
    with urllib.request.urlopen(a.url + "/healthz", timeout=30) as r:
        health = r.read().decode("utf-8")
    rows, offset = [], 0
    for scen in ("distinct", "repeat"):
        for c in [int(x) for x in a.levels.split(",")]:
            n = max(8, c)
            if scen == "distinct":
                start = offset
                make = (lambda s: (lambda i: question(s + i)))(start)
                offset += n
            else:
                make = lambda i: question(0)
            r = level(a.url, c, n, make)
            r["scen"] = scen
            rows.append(r)
            print(scen, r)
    lines = ["# Đo tải trang hỏi (ADR-0041), %s" % datetime.date.today().isoformat(), "",
             "Sinh bởi `python eval/load/loadtest.py`; không sửa tay. Máy: máy dev của dự án (Windows, 16 GB RAM). "
             "Máy chủ: `--lean-slots` và các tham số khác như trong `/healthz` dưới đây. Máy chủ mới, bộ nhớ đệm rỗng: "
             "yêu cầu đầu tiên gồm cả lần tính danh mục hành vi của module.", "",
             "| Kịch bản | Đồng thời | Số yêu cầu | Mã HTTP | Trung vị (s) | p95 (s) | Lâu nhất (s) | Tổng thời gian (s) |",
             "|---|---|---|---|---|---|---|---|"]
    for r in rows:
        lines.append("| %s | %d | %d | %s | %.1f | %.1f | %.1f | %.1f |" % (
            "khác nhau (tính bằng Lean)" if r["scen"] == "distinct" else "lặp lại (bộ nhớ đệm)", r["conc"], r["n"],
            ", ".join("%s: %d" % kv for kv in sorted(r["codes"].items(), key=str)), r["p50"], r["p95"], r["max"], r["wall"]))
    lines += ["", "`/healthz` lúc bắt đầu:", "", "```json", health.strip(), "```", ""]
    if a.out:
        with open(a.out, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines))
    print("\n".join(lines))


if __name__ == "__main__":
    main()
