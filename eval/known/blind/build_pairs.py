# -*- coding: utf-8 -*-
"""Dựng pairs.json: 6 cặp thật, 2 cặp đặc biệt, 3 cặp sau khi sửa, 30 cặp đối chứng cùng văn bản. Chạy MỘT lần, trước khi hỏi model.

    python build_pairs.py THƯ_MỤC_CHỮ_LUẬT

Đối chứng: khoản có từ chỉ nghĩa vụ, cấm hoặc quyền, dài 60–900 ký tự, ngoài các điều có trong cặp thật. Mỗi văn bản 3 cặp ngẫu nhiên và 3 cặp
cùng chủ đề (Jaccard trên cặp âm tiết cao nhất nhưng dưới 0,35, để bỏ các khoản chép y nguyên), luôn khác điều. Không ai đọc để chọn.
"""
import itertools
import json
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DOCS = {  # tệp: (tên đọc cho model, điều loại khỏi đối chứng)
    "nd60.txt": ("Nghị định 60/2021/NĐ-CP về cơ chế tự chủ tài chính của đơn vị sự nghiệp công lập", {4, 37}),
    "nd98b.txt": ("Nghị định 98/2021/NĐ-CP về quản lý trang thiết bị y tế", {1, 48}),
    "vc-draft-0825.txt": ("Dự thảo Luật Viên chức (sửa đổi)", {8, 11, 13}),
    "kt40full.txt": ("Luật Kiến trúc", {21, 22}),
    "btths.txt": ("Bộ luật Tố tụng hình sự 2015", {90, 206, 252, 451})}
DEONTIC = re.compile(r"\b(phải|không được|được phép|có quyền|có trách nhiệm|nghiêm cấm|chỉ được|được)\b")


def clauses(path):
    """[(điều, tiêu đề, khoản, chữ)] - khoản gồm cả các điểm."""
    out, art, title, cur, seen = [], None, None, None, set()
    for l in open(path, encoding="utf-8", errors="replace").read().split("\n"):
        l = re.sub(r"^(\d+)  (\S)", r"Điều \1. \2", l)      # dự thảo .doc đánh số điều tự động: «11  Quyền của…»
        l = re.sub(r"\s+", " ", l).strip()
        if not l:
            continue
        m = re.match(r"^Điều (\d+)\. ?(.*)$", l)
        if m:
            art, title, cur = int(m.group(1)), m.group(2), None
            if art in seen:
                art = None      # trang web lặp mục lục hoặc lặp toàn văn: chỉ lấy lần đầu có nội dung
            continue
        if art is None or re.match(r"^(Chương|Mục|Phần) ", l):
            cur = None
            continue
        m = re.match(r"^(\d+)\. ?(.*)$", l)
        if m:
            seen.add(art)
            cur = [art, title, int(m.group(1)), m.group(2)]
            out.append(cur)
        elif cur is not None:
            cur[3] += " " + l
    return [tuple(c) for c in out]


def grams(t):
    w = re.findall(r"\w+", t.lower())
    return set(zip(w, w[1:]))


def unit(art, title, k, text):
    return {"ref": "Điều %d khoản %d" % (art, k), "title": title, "text": text}


def U(ref, title, text):
    return {"ref": ref, "title": title, "text": text}


ND60, ND98, VC, KT, BL = (v[0] for v in DOCS.values())
K45 = ("Ban hành, sửa đổi, bổ sung danh mục dịch vụ sự nghiệp công sử dụng ngân sách nhà nước thuộc phạm vi quản lý của địa phương theo "
       "quy định tại Điều 4 Nghị định này cho phù hợp với tình hình thực tế trong từng thời kỳ.")
T43 = "Thẩm quyền sửa đổi, bổ sung hoặc ban hành danh mục chi tiết dịch vụ sự nghiệp công sử dụng ngân sách nhà nước"
T37 = "Trách nhiệm của Ủy ban nhân dân cấp tỉnh"
TAIL = ("danh mục dịch vụ sự nghiệp công sử dụng ngân sách nhà nước theo phân cấp thuộc phạm vi quản lý của địa phương và phù hợp với khả năng "
        "ngân sách của địa phương")
REAL = [
    ("K4", "loai_tru", ND60,
     U("Điều 4 khoản 3 điểm b", T43, "Cơ quan chuyên môn thuộc Ủy ban nhân dân cấp tỉnh báo cáo Ủy ban nhân dân cấp tỉnh để trình Hội đồng nhân dân "
       "cấp tỉnh sửa đổi, bổ sung hoặc ban hành " + TAIL + "."),
     U("Điều 37 khoản 1", T37, K45)),
    ("K5", "cung_mot_viec", VC,
     U("Điều 8 khoản 5", "Nghĩa vụ của viên chức trong hoạt động nghề nghiệp", "Viên chức chỉ được ký kết hợp đồng làm việc với 01 đơn vị sự nghiệp "
       "công lập và chịu sự quản lý của đơn vị sự nghiệp công lập đó."),
     U("Điều 13 khoản 1", "Quyền của viên chức về thực hiện hoạt động nghề nghiệp và hoạt động kinh doanh", "Được ký hợp đồng lao động hoặc hợp "
       "đồng dịch vụ với cơ quan, tổ chức, đơn vị khác nếu pháp luật về ngành, lĩnh vực không cấm, bảo đảm không xung đột lợi ích theo quy định "
       "của pháp luật về phòng, chống tham nhũng, không trái với thỏa thuận tại hợp đồng làm việc và không vi phạm đạo đức nghề nghiệp. Trường "
       "hợp chưa có thỏa thuận trong hợp đồng làm việc thì phải được sự đồng ý bằng văn bản của người đứng đầu đơn vị sự nghiệp công lập.")),
    ("K7", "danh_sach_dong", BL,
     U("Điều 90 khoản 1 điểm b", "Bảo quản vật chứng", "Vật chứng là tiền, vàng, bạc, kim khí quý, đá quý, đồ cổ, chất nổ, chất cháy, chất độc, chất "
       "phóng xạ, vũ khí quân dụng phải được giám định ngay sau khi thu thập và phải chuyển ngay để bảo quản tại Kho bạc Nhà nước hoặc cơ quan "
       "chuyên trách khác."),
     U("Điều 206 khoản 5", "Các trường hợp bắt buộc phải trưng cầu giám định", "Bắt buộc phải trưng cầu giám định khi cần xác định: Chất ma tuý, vũ "
       "khí quân dụng, vật liệu nổ, chất cháy, chất độc, chất phóng xạ, tiền giả, vàng, bạc, kim khí quý, đá quý, đồ cổ.")),
    ("K8", "danh_sach_dong", BL,
     U("Điều 252 khoản 5", "Tòa án xác minh, thu thập, bổ sung chứng cứ", "Tòa án tiến hành việc xác minh, thu thập, bổ sung chứng cứ bằng các hoạt "
       "động: Trưng cầu giám định, yêu cầu định giá tài sản ngoài các trường hợp bắt buộc phải trưng cầu giám định, cần định giá tài sản quy định "
       "tại Điều 206 và Điều 215 của Bộ luật này; trưng cầu giám định bổ sung, giám định lại; yêu cầu định giá lại tài sản."),
     U("Điều 451 khoản 1", "Quyết định của Tòa án trong giai đoạn xét xử", "Sau khi thụ lý vụ án, nếu có căn cứ cho rằng bị can, bị cáo không có năng "
       "lực trách nhiệm hình sự thì Tòa án trưng cầu giám định pháp y tâm thần.")),
    ("K9", "pham_vi_ngoai_le", ND98,
     U("Điều 1 khoản 2 điểm đ", "Phạm vi điều chỉnh", "Nghị định này không áp dụng đối với: Các sản phẩm dùng trong y tế với mục đích nghiên cứu "
       "(Research Use Only - RUO), các sản phẩm dùng trong phòng thí nghiệm (Laboratory Use Only - LUO)."),
     U("Điều 48 khoản 1 điểm a", "Giấy phép nhập khẩu", "Các trường hợp phải có giấy phép nhập khẩu: Trang thiết bị y tế chưa có số lưu hành nhập "
       "khẩu chỉ để phục vụ nghiên cứu khoa học, kiểm định, kiểm nghiệm, khảo nghiệm, đánh giá chất lượng hoặc đào tạo hướng dẫn việc sử dụng, "
       "hướng dẫn sửa chữa trang thiết bị y tế.")),
    ("K12", "cung_mot_viec", "Dự thảo Luật Kiến trúc",
     U("Điều 21 khoản 2", "Kiến trúc sư được miễn cấp chứng chỉ hành nghề kiến trúc và đăng ký hành nghề kiến trúc", "Người đã có giải thưởng hạng "
       "Nhất kiến trúc quốc gia, đã đoạt giải thưởng quốc tế; đã chủ nhiệm, chủ trì nhiều đồ án, thiết kế công trình đã được xây dựng."),
     U("Điều 22 khoản 2", "Đăng ký hành nghề kiến trúc", "Người không đăng ký không được đảm nhiệm chức danh chủ nhiệm, chủ trì thiết kế."))]
SPECIAL = [
    ("K6", None, "Dự thảo Luật Đầu tư kinh doanh",
     U("Điều 25 khoản 2", "Lựa chọn nhà đầu tư thực hiện dự án đầu tư", "Việc lựa chọn nhà đầu tư thực hiện dự án đầu tư thông qua đấu giá quyền sử "
       "dụng đất hoặc đấu thầu lựa chọn nhà đầu tư được thực hiện sau khi chấp thuận chủ trương đầu tư, trừ trường hợp dự án đầu tư không thuộc "
       "diện chấp thuận chủ trương đầu tư."),
     U("Điều 26 khoản 1 điểm b", "Dự án không thuộc diện chấp thuận chủ trương đầu tư", "Trừ các dự án quy định tại Điều 27 và Điều 28 của Luật này, "
       "nhà đầu tư không phải thực hiện thủ tục chấp thuận chủ trương đầu tư trong trường hợp nhà đầu tư thực hiện dự án đầu tư trên cơ sở trúng "
       "đấu giá quyền sử dụng đất, trúng đấu thầu lựa chọn nhà đầu tư thực hiện dự án đầu tư có sử dụng đất.")),
    ("K11", "chu_luat", "Dự thảo Luật về văn bản quy phạm pháp luật",
     U("Điều 8 khoản 3", "Văn bản quy định chi tiết", "Dự thảo văn bản quy định chi tiết phải được chuẩn bị và trình đồng thời với dự án luật, pháp "
       "lệnh và phải được ban hành để có hiệu lực cùng thời điểm có hiệu lực của văn bản hoặc điều, khoản, điểm được quy định chi tiết."),
     U("Điều 51 khoản 1", "Thời điểm có hiệu lực của văn bản quy phạm pháp luật", "Thời điểm có hiệu lực toàn bộ hoặc một phần văn bản quy phạm pháp "
       "luật được quy định tại văn bản đó nhưng không sớm hơn 45 ngày kể từ ngày thông qua hoặc ký ban hành đối với văn bản quy phạm pháp luật của "
       "cơ quan nhà nước ở trung ương; không sớm hơn 10 ngày kể từ ngày thông qua hoặc ký ban hành đối với văn bản quy phạm pháp luật của chính "
       "quyền địa phương."))]
FIXED = [
    ("K4T", None, ND60,
     U("Điều 4 khoản 3 điểm b", T43, "Cơ quan chuyên môn thuộc Ủy ban nhân dân cấp tỉnh báo cáo Ủy ban nhân dân cấp tỉnh sửa đổi, bổ sung hoặc ban "
       "hành " + TAIL + " trong phạm vi dự toán được Hội đồng nhân dân tỉnh thông qua."),
     U("Điều 37 khoản 1", T37, K45)),
    ("K10T", None, "Luật Quản lý thuế",
     U("Điều 47 khoản 2", "Khai bổ sung hồ sơ khai thuế", "Khi cơ quan thuế, cơ quan có thẩm quyền đã công bố quyết định thanh tra, kiểm tra thuế tại "
       "trụ sở của người nộp thuế thì người nộp thuế vẫn được khai bổ sung hồ sơ khai thuế; cơ quan thuế thực hiện xử phạt vi phạm hành chính về "
       "quản lý thuế đối với hành vi quy định tại Điều 142 và Điều 143 của Luật này."),
     U("Điều 142 khoản 3", "Hành vi khai sai dẫn đến thiếu số tiền thuế phải nộp hoặc tăng số tiền thuế được miễn, giảm, hoàn, không thu", "Người nộp "
       "thuế khai sai dẫn đến làm thiếu số tiền thuế phải nộp hoặc tăng số tiền thuế được miễn, giảm, hoàn nếu đã khai bổ sung hồ sơ khai thuế và tự "
       "giác khắc phục hậu quả bằng cách nộp đủ số tiền thuế phải nộp trước thời điểm cơ quan thuế công bố quyết định kiểm tra thuế, thanh tra thuế "
       "tại trụ sở của người nộp thuế thì không bị xử phạt vi phạm hành chính về quản lý thuế.")),
    ("K12T", None, KT,
     U("Điều 21 khoản 1", "Điều kiện hành nghề kiến trúc", "Cá nhân đảm nhận chức danh chủ trì thiết kế kiến trúc, cá nhân chịu trách nhiệm chuyên môn "
       "về kiến trúc trong tổ chức hành nghề kiến trúc, kiến trúc sư hành nghề với tư cách cá nhân phải có chứng chỉ hành nghề kiến trúc, trừ trường "
       "hợp quy định tại Điều 31 của Luật này."),
     U("Điều 21 khoản 2", "Điều kiện hành nghề kiến trúc", "Cá nhân không có chứng chỉ hành nghề kiến trúc được tham gia thực hiện dịch vụ kiến trúc "
       "trong tổ chức hành nghề kiến trúc hoặc hợp tác với kiến trúc sư hành nghề với tư cách cá nhân."))]


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    r, out = random.Random(20261216), []
    for grp, items in (("that", REAL), ("dac_biet", SPECIAL), ("da_sua", FIXED)):
        out += [{"id": i, "group": grp, "expected": e, "doc": d, "a": a, "b": b} for i, e, d, a, b in items]
    for f, (name, skip) in DOCS.items():
        cs = [c for c in clauses(os.path.join(sys.argv[1], f)) if c[0] not in skip and 60 <= len(c[3]) <= 900 and DEONTIC.search(c[3])
              and "quy định chi tiết" not in c[3]]
        ps = [(x, y) for x, y in itertools.combinations(cs, 2) if x[0] != y[0]]
        g = {c: grams(c[3]) for c in cs}
        jac = {p: len(g[p[0]] & g[p[1]]) / len(g[p[0]] | g[p[1]]) for p in ps}
        near = sorted((p for p in ps if jac[p] < 0.35), key=lambda p: (-jac[p], p[0][0], p[0][2], p[1][0], p[1][2]))
        pick, used = [], set()
        for p in near:                       # 3 cặp gần nhất, không dùng lại khoản
            if len(pick) < 3 and not (set(p) & used):
                pick.append(("gan", p))
                used |= set(p)
        while len(pick) < 6:
            p = r.choice(ps)
            if not (set(p) & used):
                pick.append(("ngau_nhien", p))
                used |= set(p)
        print(f, len(cs), "khoản")
        for j, (kind, (x, y)) in enumerate(pick):
            out.append({"id": "%s-%s%d" % (f.split(".")[0], kind[0], j), "group": kind, "expected": None, "doc": name, "a": unit(*x), "b": unit(*y)})
    r.shuffle(out)
    json.dump(out, open(os.path.join(HERE, "pairs.json"), "w", encoding="utf-8", newline="\n"), ensure_ascii=False, indent=1)
    print(len(out), "cặp")


if __name__ == "__main__":
    main()
