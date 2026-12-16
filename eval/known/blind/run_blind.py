# -*- coding: utf-8 -*-
"""Hỏi model trên máy: hai khoản này có thể mâu thuẫn theo cách đọc nào không? Model không biết cặp nào là cặp thật.

    python run_blind.py [--think]      hỏi (bỏ qua cặp đã có câu trả lời), rồi chấm
"""
import argparse
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(HERE))), "pipeline"))
import localmodel as LM   # noqa: E402

MODEL = "qwen3.5:9b"
TYPES = ["chu_luat", "loai_tru", "cung_mot_viec", "danh_sach_dong", "pham_vi_ngoai_le", "khong_co"]
SCHEMA = {"type": "object", "additionalProperties": False,
          "properties": {"khoan_1_yeu_cau": {"type": "string", "maxLength": 300}, "khoan_2_yeu_cau": {"type": "string", "maxLength": 300},
                         "loai": {"type": "string", "enum": TYPES}, "cach_doc": {"type": "string", "maxLength": 400},
                         "tinh_huong": {"type": "string", "maxLength": 400}, "muc_hop_ly": {"type": "integer", "minimum": 0, "maximum": 10}},
          "required": ["khoan_1_yeu_cau", "khoan_2_yeu_cau", "loai", "cach_doc", "tinh_huong", "muc_hop_ly"]}
PROMPT = """Bạn giúp người soạn thảo rà soát một văn bản pháp luật. Dưới đây là hai quy định của CÙNG một văn bản: {doc}.

QUY ĐỊNH 1 — {ar} ({at})
{ax}

QUY ĐỊNH 2 — {br} ({bt})
{bx}

Câu hỏi: có cách đọc hợp lý nào khiến hai quy định này trái nhau trong cùng một tình huống không (một bên cấm, bên kia bắt buộc hoặc cho phép cùng một việc)? Phần lớn các cặp quy định KHÔNG trái nhau; khi đó chọn «khong_co».

Trả lời bằng JSON:
- khoan_1_yeu_cau, khoan_2_yeu_cau: mỗi quy định cấm, bắt buộc hay cho phép ai làm việc gì, khi nào (một câu).
- loai: một trong các giá trị
  - chu_luat: trái nhau ngay theo chữ, không cần hiểu thêm gì;
  - loai_tru: chỉ trái nhau nếu hiểu rằng phải (hoặc được) làm theo cách này, do người này làm, thì không được làm theo cách kia, do người kia làm;
  - cung_mot_viec: chỉ trái nhau nếu hiểu rằng hai tên gọi khác nhau trong hai quy định chỉ cùng một việc;
  - danh_sach_dong: chỉ trái nhau nếu hiểu rằng các trường hợp được nêu là tất cả, ngoài các trường hợp đó thì ngược lại;
  - pham_vi_ngoai_le: chỉ trái nhau nếu câu về phạm vi áp dụng hoặc miễn trừ được hiểu là một quy định ngang hàng, không phải ngoại lệ của quy định kia;
  - khong_co: không có cách đọc hợp lý nào làm chúng trái nhau.
- cach_doc: câu phải hiểu thêm để chúng trái nhau («» nếu khong_co).
- tinh_huong: một tình huống cụ thể mà hai quy định trái nhau («» nếu khong_co).
- muc_hop_ly: 0–10, một luật sư có chấp nhận cách đọc đó không (0 nếu khong_co)."""


def ask(p, think):
    q = PROMPT.format(doc=p["doc"], ar=p["a"]["ref"], at=p["a"]["title"], ax=p["a"]["text"], br=p["b"]["ref"], bt=p["b"]["title"], bx=p["b"]["text"])
    t = time.time()
    raw = LM.generate(MODEL, q, think=think, fmt=SCHEMA, num_ctx=8192, timeout=900)
    try:
        ans = json.loads(raw)
    except ValueError:
        ans = None
    return {"id": p["id"], "answer": ans, "raw": None if ans else raw[:2000], "seconds": round(time.time() - t, 1)}


def flag(r):
    a = r["answer"]
    return bool(a) and a["loai"] != "khong_co" and a["muc_hop_ly"] >= 6


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("--think", action="store_true")
    think = ap.parse_args().think
    path = os.path.join(HERE, "answers-%s.json" % ("think" if think else "nothink"))
    pairs = json.load(open(os.path.join(HERE, "pairs.json"), encoding="utf-8"))
    done = {r["id"]: r for r in json.load(open(path, encoding="utf-8"))} if os.path.exists(path) else {}
    for p in pairs:
        if p["id"] in done:
            continue
        try:
            done[p["id"]] = ask(p, think)
        except Exception as e:          # lỗi mạng hoặc quá giờ: ghi lại, tính là không trả lời
            done[p["id"]] = {"id": p["id"], "answer": None, "raw": "LỖI: %s" % e, "seconds": None}
        json.dump(list(done.values()), open(path, "w", encoding="utf-8", newline="\n"), ensure_ascii=False, indent=1)
    groups = {}
    for p in pairs:
        r = done[p["id"]]
        a = r["answer"] or {"loai": "(không trả lời)", "muc_hop_ly": "-"}
        groups.setdefault(p["group"], []).append((p, r))
        print("\t".join([p["group"], p["id"], a["loai"], str(a["muc_hop_ly"]), p["expected"] or "", "BÁO" if flag(r) else "", str(r["seconds"])]))
    print()
    for g, rs in groups.items():
        print(g, "báo %d/%d" % (sum(flag(r) for _, r in rs), len(rs)), "đúng loại %d" % sum(flag(r) and r["answer"]["loai"] == p["expected"] for p, r in rs),
              "không trả lời %d" % sum(r["answer"] is None for _, r in rs))


if __name__ == "__main__":
    main()
