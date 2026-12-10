# -*- coding: utf-8 -*-
"""POST-HOC (B3, 2026-12-10): which mutants does the «first use of an act in a clause» warning of pipeline/acts.py
flag? Designed AFTER the mutation results were known, aimed at the M7 blind spot; not a detection rate.

Setting: what a reviewer has already seen = the unmutated base of the same variant (B0/B1/B2) and the act sources of
the Law44 glossary. A mutant is flagged when one of its norms uses an act that is not in the glossary (catalog, like
D49) or uses a known act in a clause no base norm or glossary source covers it for. Writes
docs/mutation-posthoc-acts.md and prints the table."""
import collections
import csv
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
import gen_mutants as GM   # noqa: E402
import acts as AC          # noqa: E402


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    g = json.load(open(os.path.join(ROOT, "data", "glossary", "44-2019-QH14.json"), encoding="utf-8"))
    catalog = {e["id"] for e in g["acts"] if e.get("status") != "rejected"}
    gsrc = {(e["id"], s) for e in g["acts"] if e.get("status") != "rejected" for s in e["sources"]}
    muts = GM.generate()
    base = {m["id"]: m["spec"] for m in muts if m["op"] == "base"}
    res = {r["id"]: r["outcome"] for r in csv.DictReader(open(os.path.join(HERE, "results.csv"), encoding="utf-8"))}
    rows = collections.OrderedDict()
    examples = collections.defaultdict(list)
    for m in muts:
        known = gsrc | {(n["act"], n["art"]) for n in base[m["base"]]["norms"]}
        flags = []
        for n in m["spec"]["norms"]:
            if n["act"] not in catalog:
                flags.append(("catalog", n["id"], n["act"], n["art"]))
            elif AC.first_use(n["act"], n["art"], known):
                flags.append(("first", n["id"], n["act"], n["art"]))
        r = rows.setdefault(m["op"], collections.Counter())
        r["n"] += 1
        r["detected_before"] += res.get(m["id"]) == "detected"
        r["catalog"] += any(f[0] == "catalog" for f in flags)
        r["first"] += any(f[0] == "first" for f in flags)
        r["any"] += bool(flags)
        r["any_or_detected"] += bool(flags) or res.get(m["id"]) == "detected"
        if flags and len(examples[m["op"]]) < 3:
            examples[m["op"]].append("%s: %s" % (m["id"], "; ".join("%s %s act %s ở %s" % f for f in flags)))
    head = ["Toán tử", "n", "analyzeP bắt (trước)", "act ngoài danh mục", "lần đầu dùng act ở khoản", "cảnh báo B3 (một trong hai)",
            "analyzeP hoặc cảnh báo B3"]
    lines = ["| " + " | ".join(head) + " |", "|" + "---|" * len(head)]
    for op, r in rows.items():
        lines.append("| %s | %d | %d | %d | %d | %d | %d |" % (op, r["n"], r["detected_before"], r["catalog"], r["first"], r["any"],
                                                            r["any_or_detected"]))
    table = "\n".join(lines)
    print(table)
    ex = "\n".join("- %s" % e for op in rows for e in examples[op])
    doc = """# POST-HOC: cảnh báo «lần đầu dùng act ở khoản» (B3) trên các mutant

**Nhãn: post-hoc.** Cảnh báo này (`pipeline/acts.py`, B3) được thiết kế ngày 2026-12-10, **sau khi đã thấy** kết quả ở
[mutation-results.md](mutation-results.md) và nhắm đúng điểm mù M7 (đổi act của norm). Vì vậy đây **không phải tỉ lệ phát
hiện**. Tài liệu thí nghiệm gốc không sửa; tệp này chỉ thêm. Sinh bằng `python eval/mutation/posthoc_acts.py`.

**Cách đếm.** Điều người duyệt đã thấy = các norm của bản gốc cùng biến thể (B0/B1/B2) và nguồn của act trong bảng thuật ngữ
Luật 44. Một mutant được cảnh báo khi một norm của nó (a) dùng act không có trong bảng thuật ngữ (danh mục, như D49), hoặc
(b) dùng một act có sẵn ở một khoản mà không norm gốc hay nguồn nào trong bảng phủ cho act đó. Cảnh báo là việc cho người
duyệt nhìn, **không** phải finding của bộ kiểm và không đổi kết luận nhất quán. Cột «analyzeP bắt» lấy từ `results.csv`.

%s

**Cách đọc.**

- M7b (đổi sang act mới): mọi mutant đều bị cảnh báo qua danh mục. Ở chế độ bảng thuật ngữ, `translate.check` vốn đã từ chối
  act không có trong bảng hay đề xuất, nên điểm mù này chỉ còn với bản mã hóa viết tay không qua bảng.
- M7a (đổi sang act có sẵn): bị cảnh báo khi khoản của norm không thuộc nguồn của act mới. Không bị cảnh báo khi khoản
  nêu nhiều hành vi cùng lúc (Điều 5 khoản 3: «Bán, cung cấp, khuyến mại»; Điều 5 khoản 9): đổi qua lại giữa chúng vẫn
  là điểm mù, chỉ người duyệt (và cạnh kéo theo, ADR-0029) chạm tới.
- Toán tử thêm norm (M2, M10): norm thêm mang khoản giả («(đột biến M2)», «(đột biến M10)») không có trong luật, nên bị cảnh báo; đây là cảnh báo đúng
  về một norm chưa ai duyệt, không phải báo động giả, nhưng cũng không phải phát hiện điểm mù mô hình hóa.
- Đối chứng lành (C1–C3) và các toán tử không đổi act hay khoản: 0 cảnh báo là điều kiện cần (không báo động giả).

Ví dụ:

%s

**Trên bản mã hóa thật** (B3, cùng ngày): 0 cảnh báo trên mọi bản dịch đã duyệt của Luật 44, vì mỗi cặp (act, khoản) của
chúng đã nằm trong phiếu đã duyệt. Trước khi tính các cặp đã duyệt, chỉ dùng nguồn trong bảng thuật ngữ thì 24/77 norm của
`Law44` bị cảnh báo (act dùng lại ở điều khác, ví dụ `uong_ruou_bia` ở Điều 10): nguồn trong bảng không đủ để làm danh sách
«đã duyệt».
""" % (table, ex)
    open(os.path.join(ROOT, "docs", "mutation-posthoc-acts.md"), "w", encoding="utf-8", newline="\n").write(doc)


if __name__ == "__main__":
    main()
