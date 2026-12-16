# -*- coding: utf-8 -*-
"""Bản sửa Q20 của Luật 44 (Điều 12, 13): dựng hai bản dịch lần 2 và tệp chứng minh. KHÔNG ghi gì vào LexProof/Laws.

    python eval/patches/q20/build.py

1. eval/translate/article12.glossary-2.llm.json, article13.glossary-2.llm.json (đi qua `translate.check`, rồi phiếu duyệt);
2. eval/patches/q20/proof.lean: chép `Law44.norms`, thay 9 norm Điều 12, thêm 9 norm Điều 13; các định lý so bản cũ với bản mới.
"""
import copy
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
sys.path.insert(0, os.path.join(ROOT, "pipeline"))
import translate as T   # noqa: E402

TR = os.path.join(ROOT, "eval", "translate")
RUOU, BIA = {"sit": "loai_do_uong", "value": "rượu"}, {"sit": "loai_do_uong", "value": "bia"}
OLD = {"sit": "do_con_nguong_5_5", "value": "dưới 5,5 độ"}
SC12 = {"or": [{"and": [RUOU, OLD]}, {"and": [BIA, {"sit": "do_con_bia_nguong_5_5", "value": "dưới 5,5 độ"}]}]}
SC13 = {"or": [{"and": [RUOU, {"sit": "do_con_nguong_5_5", "value": "từ 5,5 độ trở lên"}, {"sit": "do_con", "value": "dưới 15 độ"}]},
               {"and": [BIA, {"sit": "do_con_bia_nguong_5_5", "value": "từ 5,5 độ trở lên"}]}]}
QUOTE = "phải tuân thủ quy định tại Điều 12 của Luật này"


def load(n):
    return json.load(open(os.path.join(TR, n), encoding="utf-8"))


def save(n, d):
    with open(os.path.join(TR, n), "w", encoding="utf-8", newline="\n") as f:
        json.dump(d, f, ensure_ascii=False, indent=1)
        f.write("\n")


def rescope(c, scope):
    assert "and" in c and c["and"][0] == OLD, c
    return {"and": [scope] + c["and"][1:]}


def translations():
    d12, d13 = load("article12.glossary.llm.json"), load("article13.glossary.llm.json")
    a, b = copy.deepcopy(d12), copy.deepcopy(d13)
    for d in (a, b):
        d["glossary_proposals"] = {"acts": [], "atoms": []}       # mọi mục đã được duyệt ở bảng hiện tại
    for n in a["norms"]:
        n["condition"] = rescope(n["condition"], SC12)
    swap = {"Tiêu đề Điều 12": "Tiêu đề Điều 12 («rượu, bia có độ cồn dưới 5,5 độ») được đọc là phạm vi áp dụng của mọi khoản. Lần 2: với rượu dùng "
                               "do_con_nguong_5_5 (độ cồn của rượu), với bia dùng do_con_bia_nguong_5_5 (độ cồn của bia), giống cách Điều 13 đã dùng.",
            "Dùng lại do_con_nguong_5_5": "Lần 2: không còn dùng do_con_nguong_5_5 cho bia, vì bảng thuật ngữ ghi đó là độ cồn của rượu và đã có mục "
                                          "riêng cho bia. Ở lần 1 cùng một loại bia có độ cồn ghi ở hai mục rời nhau."}
    for k, v in swap.items():
        i = [j for j, x in enumerate(a["assumptions"]) if x.startswith(k)]
        assert len(i) == 1, k
        a["assumptions"][i[0]] = v
    extra = []
    for n in d12["norms"]:
        unit = re.sub(r" nhánh \(\w+\)$", "", n["source"])
        extra.append({"id": "13.dan." + n["id"], "modality": n["modality"], "act": n["act"], "condition": rescope(n["condition"], SC13),
                      "exceptions": copy.deepcopy(n["exceptions"]), "source": "Điều 13", "quote": QUOTE, "references": [unit]})
    b["norms"] += extra
    b["not_encoded"] = [e for e in b["not_encoded"] if e["clause"] != "Điều 13"]
    i = [j for j, x in enumerate(b["assumptions"]) if x.startswith("Đoạn dẫn có dẫn chiếu tới Điều 12")]
    assert len(i) == 1
    b["assumptions"][i[0]] = (
        "Lần 2 (trả lời Q20 của người duyệt, 2026-12-13): câu «phải tuân thủ quy định tại Điều 12 của Luật này» làm các khoản 2–5 của Điều 12 áp "
        "dụng cho quảng cáo thuộc phạm vi Điều 13. Mỗi norm 13.dan.12.x lặp lại nội dung của norm 12.x, chỉ thay phạm vi độ cồn, và ghi dẫn chiếu.")
    b["assumptions"] += [
        "Ngoại lệ của Điều 12 khoản 3 điểm c (chương trình thể thao mua bản quyền; trường hợp khác do Chính phủ quy định) cũng được kéo sang cùng "
        "lệnh cấm của nó.",
        "Điều 12 khoản 1 (tuân thủ Luật này và pháp luật về quảng cáo) và khoản 6 (giao Chính phủ quy định) không kéo theo norm nào, như ở Điều 12.",
        "13.dan.12.3.d dùng phuong_tien_quang_cao_ngoai_troi của Điều 12, còn 13.2 dùng quang_cao_tren_phuong_tien_quang_cao_ngoai_troi của Điều 13. "
        "Hai mục cùng nghĩa nhưng đang là hai mục riêng trong bảng thuật ngữ; bản này chưa gộp."]
    save("article12.glossary-2.llm.json", a)
    save("article13.glossary-2.llm.json", b)
    bad = 0
    for n, d in (("12", a), ("13", b)):
        fs = T.check(d)
        bad += len(fs)
        print("Điều %s: %d norm, %d phát hiện" % (n, len(d["norms"]), len(fs)), *fs, sep="\n  ")
    if bad:
        raise SystemExit(1)
    return a, b


def law44_readers():
    text = open(os.path.join(ROOT, "LexProof", "Laws", "Law44.lean"), encoding="utf-8").read()
    out = []
    for k in ("rS", "rP"):
        block = re.search(r"def %s : List ReaderSpec :=\n(.*?)\n\n" % k, text, re.S).group(1)
        out.append({name: i for i, name in enumerate(re.findall(r'\("([^"]+)", \d+, \d+\)', block))})
    return out




def cond(c, rs, rp):
    if "sit" in c:
        return "(.sit %d)" % rs[c["sit"] + (" = " + c["value"] if c.get("value") else "")]
    if "param" in c:
        return "(.param %d)" % rp[c["param"]]
    if "not" in c:
        return "(.not %s)" % cond(c["not"], rs, rp)
    k = "and" if "and" in c else "or"
    xs = [cond(x, rs, rp) for x in c[k]]
    s = xs[-1]
    for x in reversed(xs[:-1]):
        s = "(.%s %s %s)" % (k, x, s)
    return s


def lean_norm(n, rs, rp):
    return 'nrm "Điều %s:%s" %s %s [%s] %s [%s]' % (
        "13" if n["id"].startswith("13") else "12", n["id"], '"%s"' % n["act"], cond(n["condition"], rs, rp),
        ", ".join(cond(e, rs, rp) for e in n["exceptions"]), '"%s"' % n["source"], ", ".join('"%s"' % r for r in n["references"]))


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    a, b = translations()
    rs, rp = law44_readers()
    new12 = [lean_norm(n, rs, rp) for n in a["norms"]]
    new13 = [lean_norm(n, rs, rp) for n in b["norms"] if n["id"].startswith("13.dan.")]
    tpl = open(os.path.join(HERE, "proof.template.lean"), encoding="utf-8").read()
    ids = [n["id"] for n in a["norms"]]
    text = (tpl.replace("--NEW12--", "\n  , ".join(new12)).replace("--NEW13--", "\n  , ".join(new13))
            .replace("--IDS12--", ", ".join('"Điều 12:%s"' % i for i in ids)).replace("--IDS13--", ", ".join('"Điều 13:13.dan.%s"' % i for i in ids)))
    with open(os.path.join(HERE, "proof.lean"), "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    print("đã ghi proof.lean")


if __name__ == "__main__":
    main()
