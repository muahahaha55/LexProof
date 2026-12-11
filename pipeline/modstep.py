# -*- coding: utf-8 -*-
"""Step 1 of a two-step translation (W2 run 9): ask the model ONLY which kind of rule each unit of an article states,
before it writes any norm. UNTRUSTED helper: its answer only narrows what the model may write in step 2
(`outschema.schema(..., locked=...)`); the norms still go through `translate.check` and the reviewer.

Why (eval/localmodel/README.md, runs 7 and 8): the 9B model mixed «X must meet Y» (a condition on the activity X, encoded
as a prohibition of X without Y) with a duty to do X, even with a dedicated output form. A short question per unit, with
the labels spelled out, is a smaller task (arXiv:2601.09446: split the decision from the writing). The examples in GUIDE
are made up, not taken from Luật 44, so the Luật 44 measurement does not see its own answers.
"""
import json
import re

import translate as T

FORBID, DUTY, COND, COND_PERMIT, PERMIT, NONE = "cấm", "nghĩa vụ", "điều kiện", "điều kiện cấp phép", "cho phép", "không mã hóa"
LABELS = (FORBID, DUTY, COND, COND_PERMIT, PERMIT, NONE)
# the modalities a reviewed translation gives a unit of each kind (COND: the project convention, rule E)
MODALITIES = {FORBID: {"prohibition"}, DUTY: {"obligation"}, COND: {"prohibition"},
              COND_PERMIT: {"prohibition", "permission"}, PERMIT: {"permission"}, NONE: set()}

GUIDE = """### Việc của bạn
Với MỖI đơn vị trong ngoặc vuông ở trên, chọn đúng một loại quy định mà đơn vị đó nêu. Chưa viết norm nào.

- «cấm»: đơn vị cấm một hành vi: «cấm», «nghiêm cấm», «không được», «không» + động từ («không sử dụng», «không đỗ xe»).
- «nghĩa vụ»: đơn vị bắt một chủ thể PHẢI LÀM một việc, và chính việc đó là điều luật muốn: niêm yết, thu hồi, báo cáo, kê khai,
  có trách nhiệm tổ chức, hướng dẫn, phối hợp. Ví dụ: «Chủ cơ sở phải báo cáo số liệu hằng năm» → nghĩa vụ.
- «điều kiện»: đơn vị nêu điều mà MỘT HOẠT ĐỘNG KHÁC phải đáp ứng: «X phải bảo đảm / phải đáp ứng / phải có / phải tuân thủ Y»
  với X là một hoạt động (kinh doanh, bán, sản xuất, vận chuyển), hay một khoản liệt kê điều kiện dưới tiêu đề «Điều
  kiện …». Ý nghĩa: thiếu Y thì không được làm X. Ví dụ: «Hàng hóa được bày bán phải có nhãn» → điều kiện (không có nhãn thì
  không được bày bán); «Xe chở hàng quá khổ phải có giấy phép lưu hành» → điều kiện.
- «điều kiện cấp phép»: như «điều kiện», nhưng luật nói rõ đủ điều kiện thì ĐƯỢC cấp phép hay được làm (ví dụ «Điều kiện cấp
  giấy phép hành nghề bao gồm»).
- «cho phép»: đơn vị cho phép: «được», «có quyền», «được phép».
- «không mã hóa»: đơn vị không quy định hành vi phải làm, được làm hay bị cấm: định nghĩa, nguyên tắc, chính sách, «Chính phủ quy
  định chi tiết», hậu quả xử lý vi phạm.

Một điểm a), b) thuộc một khoản có câu dẫn (ví dụ «Không đỗ xe trong các trường hợp sau đây:») mang loại mà câu dẫn
áp cho nó. Một khoản thuộc một điều có đoạn dẫn cũng vậy. Tiêu đề điều cho biết bối cảnh («Điều kiện …», «Quản lý …»).

Trả lời JSON: với mỗi đơn vị, «ly_do» (một câu ngắn, nêu chữ quyết định) rồi «loai» (một trong các nhãn trên).
"""


def units(seg, article):
    """The units step 1 labels: the article itself when it has a lead-in (or no clauses), every clause, every point."""
    art = next(a for a in seg["articles"] if a["number"] == article)
    out = [art["id"]] if art["lead_in"] or not art["clauses"] else []
    for c in art["clauses"]:
        out.append(c["id"])
        out += [p["id"] for p in c["points"]]
    return out


def prompt(seg, article, title="Luật Phòng, chống tác hại của rượu, bia"):
    art = next(a for a in seg["articles"] if a["number"] == article)
    lines = ["Bạn đọc một điều của văn bản luật Việt Nam (%s) và phân loại từng đơn vị. Câu trả lời của bạn sẽ được kiểm tra; bạn" % title,
             "không được tin cậy.", "", "### %s. %s" % (art["id"], art["title"])]
    if art["lead_in"]:
        lines.append("[%s] (đoạn dẫn) %s" % (art["id"], T.norm_ws(art["lead_in"]["text"])))
    elif not art["clauses"]:
        lines.append("[%s] %s" % (art["id"], art["title"]))
    for c in art["clauses"]:
        lines.append("[%s] %s" % (c["id"], T.norm_ws(c["text"])))
        lines += ["  [%s] %s" % (p["id"], T.norm_ws(p["text"])) for p in c["points"]]
    return "\n".join(lines) + "\n\n" + GUIDE


def schema(seg, article):
    one = {"type": "object", "additionalProperties": False, "required": ["ly_do", "loai"],
           "properties": {"ly_do": {"type": "string"}, "loai": {"enum": list(LABELS)}}}
    us = units(seg, article)
    return {"type": "object", "additionalProperties": False, "required": us, "properties": {u: one for u in us}}


def parse(text, seg, article):
    """{unit: label}; raises ValueError when a unit is missing or a label is not one of LABELS."""
    m = re.search(r"\{.*\}", text, re.S)
    d = json.loads(m.group(0) if m else text)
    out = {}
    for u in units(seg, article):
        lab = (d.get(u) or {}).get("loai")
        if lab not in LABELS:
            raise ValueError("thiếu nhãn hợp lệ cho %s" % u)
        out[u] = lab
    return out


def classify(model, seg, article, **kw):
    """Ask once (temperature 0). Returns ({unit: label}, raw answer)."""
    import localmodel as LM
    raw = LM.generate(model, prompt(seg, article), fmt=schema(seg, article), **kw)
    return parse(raw, seg, article), raw


def label_of(labels, ref):
    """The label that governs a reference: its own; a branch («… nhánh (i)») takes its unit's; a heading has none."""
    if ref in labels:
        return labels[ref]
    r = T.parse_ref(ref)
    if r is None or r.get("heading"):
        return None
    base = re.sub(r" nhánh \([ivx]+\)$", "", ref)
    return labels.get(base)
