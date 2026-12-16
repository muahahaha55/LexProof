# -*- coding: utf-8 -*-
"""Các ca «mâu thuẫn đã biết» K4–K12 đã mã hóa (AI soạn, CHƯA AI DUYỆT). Quy tắc mã hóa E1–E6: README.md.

Mỗi ca: nguồn, chữ luật, và tối đa ba bản mã hóa:
  L  theo chữ, không thêm cách đọc nào;
  N  thêm cách đọc mà người nêu mâu thuẫn ngầm dùng (`reading` ghi thẳng cách đọc đó);
  T  sau khi sửa: luật đã sửa nếu có, nếu không thì phương án người nêu đề nghị; dùng cùng cách đọc với N.
"""


def b(name, source):
    return {"name": name, "source": source, "domain": "bool"}


def enum(name, source, *labels):
    return {"name": name, "source": source, "domain": [{"label": x, "source": source} for x in labels]}


def s(name, value=None):
    return {"sit": name, "value": value} if value else {"sit": name}


def no(c):
    return {"not": c}


def al(*cs):
    return {"and": list(cs)}


def an(*cs):
    return {"or": list(cs)}


OB, PR, PE = "obligation", "prohibition", "permission"


def n(i, modality, act, cond, source, exc=()):
    return {"id": i, "modality": modality, "act": act, "condition": cond, "exceptions": list(exc), "source": source}


CASES = []


def case(**k):
    CASES.append(k)


# ------------------------------------------------------------------ K4
case(id="K4", doc="60/2021/NĐ-CP", doc_type="decree", date="2021-06-21",
     title="Nghị định 60/2021/NĐ-CP, Điều 4 khoản 3 điểm b với Điều 37 khoản 1",
     claimed="Báo Đại biểu Nhân dân, 04/12/2023: «ngay trong cùng một văn bản cũng đã có những quy định “vênh” nhau»",
     url="https://daibieunhandan.vn/khac-phuc-nhung-diem-venh-10325782.html",
     text=["4.3.b: Cơ quan chuyên môn thuộc Ủy ban nhân dân cấp tỉnh báo cáo Ủy ban nhân dân cấp tỉnh để trình Hội đồng nhân dân "
           "cấp tỉnh sửa đổi, bổ sung hoặc ban hành danh mục dịch vụ sự nghiệp công sử dụng ngân sách nhà nước",
           "37.1: [Trách nhiệm của Ủy ban nhân dân cấp tỉnh] Ban hành, sửa đổi, bổ sung danh mục dịch vụ sự nghiệp công sử dụng ngân "
           "sách nhà nước thuộc phạm vi quản lý của địa phương theo quy định tại Điều 4 Nghị định này"],
     fixed="Nghị định 111/2025/NĐ-CP sửa 4.3.b: «báo cáo Ủy ban nhân dân cấp tỉnh sửa đổi, bổ sung hoặc ban hành danh mục» "
           "(bỏ «để trình Hội đồng nhân dân»)",
     atoms=[],
     L=[n("4.3.b", OB, "trinh_hoi_dong_nhan_dan_ban_hanh_danh_muc", "true", "Điều 4 khoản 3 điểm b"),
        n("37.1", OB, "uy_ban_nhan_dan_tu_ban_hanh_danh_muc", "true", "Điều 37 khoản 1")],
     reading="Phải trình Hội đồng nhân dân ban hành thì Ủy ban nhân dân không được tự ban hành.",
     N=[n("4.3.b", PR, "uy_ban_nhan_dan_tu_ban_hanh_danh_muc", "true", "Điều 4 khoản 3 điểm b"),
        n("37.1", OB, "uy_ban_nhan_dan_tu_ban_hanh_danh_muc", "true", "Điều 37 khoản 1")],
     T_kind="luật đã sửa",
     T=[n("4.3.b", OB, "uy_ban_nhan_dan_tu_ban_hanh_danh_muc", "true", "Điều 4 khoản 3 điểm b"),
        n("37.1", OB, "uy_ban_nhan_dan_tu_ban_hanh_danh_muc", "true", "Điều 37 khoản 1")])

# ------------------------------------------------------------------ K5
A5 = [b("phap_luat_nganh_khong_cam", "Điều 13 khoản 1"), b("khong_xung_dot_loi_ich", "Điều 13 khoản 1"),
      b("khong_vi_pham_dao_duc_nghe_nghiep", "Điều 13 khoản 1"),
      enum("thoa_thuan_trong_hop_dong_lam_viec", "Điều 13 khoản 1", "có, và không trái", "có, và trái", "chưa có"),
      b("duoc_dong_y_bang_van_ban", "Điều 13 khoản 1")]
C5 = al(s("phap_luat_nganh_khong_cam"), s("khong_xung_dot_loi_ich"), s("khong_vi_pham_dao_duc_nghe_nghiep"),
        an(s("thoa_thuan_trong_hop_dong_lam_viec", "có, và không trái"),
           al(s("thoa_thuan_trong_hop_dong_lam_viec", "chưa có"), s("duoc_dong_y_bang_van_ban"))))
case(id="K5", doc="DT-VC", doc_type="law", date="2025-12-10",
     title="Dự thảo Luật Viên chức (sửa đổi), bản trình thông qua 10/12/2025, Điều 8 khoản 5 với Điều 13 khoản 1",
     claimed="Đại biểu Nguyễn Thị Sửu, thảo luận tổ 22/10/2025 (về bản dự thảo tháng 10)",
     url="https://daibieunhandan.vn/de-xuat-them-hinh-thuc-thu-viec-de-tuyen-dung-vien-chuc-tot-hon-10392401.html",
     text=["8.5: Viên chức chỉ được ký kết hợp đồng làm việc với 01 đơn vị sự nghiệp công lập và chịu sự quản lý của đơn vị đó.",
           "13.1: Được ký hợp đồng lao động hoặc hợp đồng dịch vụ với cơ quan, tổ chức, đơn vị khác nếu pháp luật về ngành, lĩnh vực "
           "không cấm, bảo đảm không xung đột lợi ích […], không trái với thỏa thuận tại hợp đồng làm việc và không vi phạm đạo đức "
           "nghề nghiệp. Trường hợp chưa có thỏa thuận […] thì phải được sự đồng ý bằng văn bản của người đứng đầu."],
     fixed="Không sửa: bản trình thông qua vẫn giữ cả hai khoản. Đại biểu đề nghị thêm vào 8.5: được ký hợp đồng khác ngoài đơn vị "
           "nếu cơ quan có thẩm quyền cho phép.",
     atoms=A5,
     L=[n("8.5", PR, "ky_them_hop_dong_lam_viec_voi_don_vi_thu_hai", "true", "Điều 8 khoản 5"),
        n("13.1", PE, "ky_hop_dong_lao_dong_hoac_dich_vu_voi_don_vi_khac", C5, "Điều 13 khoản 1")],
     reading="«Hợp đồng làm việc» ở 8.5 và «hợp đồng lao động hoặc hợp đồng dịch vụ» ở 13.1 là cùng một việc: ký hợp đồng để làm "
             "cho đơn vị khác.",
     N=[n("8.5", PR, "ky_hop_dong_lam_cho_don_vi_khac", "true", "Điều 8 khoản 5"),
        n("13.1", PE, "ky_hop_dong_lam_cho_don_vi_khac", C5, "Điều 13 khoản 1")],
     T_kind="đề nghị của người nêu",
     T=[n("8.5", PR, "ky_hop_dong_lam_cho_don_vi_khac", "true", "Điều 8 khoản 5", [s("duoc_dong_y_bang_van_ban")]),
        n("13.1", PE, "ky_hop_dong_lam_cho_don_vi_khac", al(C5, s("duoc_dong_y_bang_van_ban")), "Điều 13 khoản 1")])

# ------------------------------------------------------------------ K6
A6 = [enum("hinh_thuc_lua_chon_nha_dau_tu", "Điều 25 khoản 1", "đấu giá quyền sử dụng đất", "đấu thầu lựa chọn nhà đầu tư",
           "chấp thuận nhà đầu tư"),
      b("du_an_thuoc_dieu_27_hoac_28", "Điều 26 khoản 1")]
DG = an(s("hinh_thuc_lua_chon_nha_dau_tu", "đấu giá quyền sử dụng đất"), s("hinh_thuc_lua_chon_nha_dau_tu", "đấu thầu lựa chọn nhà đầu tư"))
MIEN6 = al(DG, no(s("du_an_thuoc_dieu_27_hoac_28")))
ACT6 = "dau_gia_dau_thau_khi_chua_co_chap_thuan_chu_truong"
F6 = [n("25.2", PR, ACT6, DG, "Điều 25 khoản 2", [MIEN6]), n("26.1.b", PE, ACT6, MIEN6, "Điều 26 khoản 1 điểm b")]
case(id="K6", doc="DT-DTKD", doc_type="law", date="2025-08-29",
     title="Dự thảo Luật Đầu tư kinh doanh, bản 29/8/2025, Điều 25 khoản 2 với Điều 26 khoản 1 điểm b",
     claimed="VCCI góp ý dự thảo, 22/9/2025",
     url="https://www.vcci.com.vn/tin-tuc/du-thao-luat-dau-tu-kinh-doanh-lo-ngai-phinh-giay-phep-con",
     text=["25.2: Việc lựa chọn nhà đầu tư […] theo quy định tại điểm a và điểm b khoản 1 Điều này [đấu giá, đấu thầu] được thực hiện "
           "sau khi chấp thuận chủ trương đầu tư, trừ trường hợp dự án đầu tư không thuộc diện chấp thuận chủ trương đầu tư.",
           "26.1.b: Trừ các dự án quy định tại Điều 27 và Điều 28 của Luật này, nhà đầu tư không phải thực hiện thủ tục chấp thuận chủ "
           "trương đầu tư [khi] trúng đấu giá quyền sử dụng đất, trúng đấu thầu lựa chọn nhà đầu tư"],
     fixed="Không cần sửa 25.2: câu «trừ trường hợp…» có sẵn ở bản 29/8/2025 và giữ nguyên ở bản trình thông qua 11/12/2025. "
           "Chưa biết VCCI góp ý trên đúng bản này hay không.",
     atoms=A6, L=F6,
     reading="Bỏ qua câu «trừ trường hợp…» của 25.2, như cách VCCI tóm tắt khoản này.",
     N=[n("25.2", PR, ACT6, DG, "Điều 25 khoản 2"), F6[1]],
     T_kind="chữ luật đầy đủ (bản 11/12/2025 giống)", T=F6)

# ------------------------------------------------------------------ K7
A7 = [enum("vat_chung", "Điều 90 khoản 1 điểm b", "tiền", "vàng, bạc, kim khí quý, đá quý, đồ cổ", "chất nổ, chất cháy, chất độc, vũ khí",
           "vật khác"),
      b("co_can_cu_nghi_la_tien_gia", "Điều 206 khoản 5")]
TIEN, NGHI = s("vat_chung", "tiền"), s("co_can_cu_nghi_la_tien_gia")
LIST7 = an(TIEN, s("vat_chung", "vàng, bạc, kim khí quý, đá quý, đồ cổ"), s("vat_chung", "chất nổ, chất cháy, chất độc, vũ khí"))
ACT7 = "khong_trung_cau_giam_dinh_vat_chung"
B7 = n("206.5", PR, ACT7, an(al(TIEN, NGHI), s("vat_chung", "vàng, bạc, kim khí quý, đá quý, đồ cổ"),
                             s("vat_chung", "chất nổ, chất cháy, chất độc, vũ khí")), "Điều 206 khoản 5")
E7 = n("206.5.ngoai", PE, ACT7, al(TIEN, no(NGHI)), "Điều 206 khoản 5")
case(id="K7", doc="101/2015/QH13", doc_type="law", date="2018-01-01",
     title="Bộ luật Tố tụng hình sự 2015, Điều 90 khoản 1 điểm b với Điều 206 khoản 5",
     claimed="Trang của Viện kiểm sát nhân dân tối cao, 13/8/2024",
     url="https://vksndtc.gov.vn/tin-tuc/cong-tac-kiem-sat/kien-nghi-hoan-thien-mot-so-quy-dinh-cua-bo-luat-t-d10-t12394.html",
     text=["90.1.b: Vật chứng là tiền, vàng, bạc, kim khí quý, đá quý, đồ cổ, chất nổ, chất cháy, chất độc, chất phóng xạ, vũ khí quân "
           "dụng phải được giám định ngay sau khi thu thập",
           "206.5: Bắt buộc phải trưng cầu giám định khi cần xác định: Chất ma tuý, vũ khí quân dụng, […] tiền giả, vàng, bạc, kim khí quý"],
     fixed="Chưa sửa (chưa kiểm luật sửa đổi 2025). Người nêu đề nghị 90.1.b: với tiền, chỉ giám định khi có căn cứ cho rằng là tiền giả.",
     atoms=A7,
     L=[n("90.1.b", PR, ACT7, LIST7, "Điều 90 khoản 1 điểm b"), B7],
     reading="Danh sách ở Điều 206 là đóng: tiền không bị nghi là giả thì được phép không giám định.",
     N=[n("90.1.b", PR, ACT7, LIST7, "Điều 90 khoản 1 điểm b"), B7, E7],
     T_kind="đề nghị của người nêu",
     T=[n("90.1.b", PR, ACT7, B7["condition"], "Điều 90 khoản 1 điểm b"), B7, E7])

# ------------------------------------------------------------------ K8
A8 = [b("co_can_cu_cho_rang_bi_cao_khong_co_nang_luc_trach_nhiem_hinh_su", "Điều 451 khoản 1"),
      b("thuoc_truong_hop_bat_buoc_o_dieu_206", "Điều 206")]
NL, BB = s("co_can_cu_cho_rang_bi_cao_khong_co_nang_luc_trach_nhiem_hinh_su"), s("thuoc_truong_hop_bat_buoc_o_dieu_206")
ACT8 = "toa_an_tu_trung_cau_giam_dinh"
P8, O8 = n("252.5", PE, ACT8, no(BB), "Điều 252 khoản 5"), n("451.1", OB, ACT8, NL, "Điều 451 khoản 1")
case(id="K8", doc="101/2015/QH13", doc_type="law", date="2018-01-01",
     title="Bộ luật Tố tụng hình sự 2015, Điều 252 khoản 5 (dẫn Điều 206) với Điều 451 khoản 1",
     claimed="Võ Minh Tuấn (Tòa án Quân sự Khu vực 1 Quân khu 5), Tạp chí Luật sư Việt Nam, 21/10/2025",
     url="https://lsvn.vn/trung-cau-giam-dinh-phap-y-tam-than-va-bien-phap-bat-buoc-chua-benh-vuong-mac-bat-cap-va-kien-nghi-a164888.html",
     text=["252.5: [Tòa án xác minh, thu thập, bổ sung chứng cứ bằng] Trưng cầu giám định […] ngoài các trường hợp bắt buộc phải trưng "
           "cầu giám định […] quy định tại Điều 206",
           "451.1: Sau khi thụ lý vụ án, nếu có căn cứ cho rằng bị can, bị cáo không có năng lực trách nhiệm hình sự thì Tòa án trưng cầu "
           "giám định pháp y tâm thần."],
     fixed="Chưa sửa (chưa kiểm luật sửa đổi 2025). Người nêu đề nghị bỏ cụm «ngoài các trường hợp bắt buộc… Điều 206» ở 252.5.",
     atoms=A8, L=[P8, O8],
     reading="Cụm «ngoài các trường hợp bắt buộc…» nghĩa là trong các trường hợp của Điều 206, Tòa án không được tự trưng cầu.",
     N=[P8, n("252.5.ngoai", PR, ACT8, BB, "Điều 252 khoản 5"), O8],
     T_kind="đề nghị của người nêu", T=[n("252.5", PE, ACT8, "true", "Điều 252 khoản 5"), O8])

# ------------------------------------------------------------------ K9
A9 = [b("chua_co_so_luu_hanh", "Điều 48 khoản 1 điểm a"), b("nhap_chi_de_nghien_cuu_kiem_dinh_dao_tao", "Điều 48 khoản 1 điểm a"),
      b("san_pham_ruo_hoac_luo", "Điều 1 khoản 2 điểm đ")]
C9, RUO = al(s("chua_co_so_luu_hanh"), s("nhap_chi_de_nghien_cuu_kiem_dinh_dao_tao")), s("san_pham_ruo_hoac_luo")
ACT9 = "nhap_khau_khong_co_giay_phep"
case(id="K9", doc="98/2021/NĐ-CP", doc_type="decree", date="2022-01-01",
     title="Nghị định 98/2021/NĐ-CP, Điều 1 khoản 2 điểm đ với Điều 48 khoản 1 điểm a",
     claimed="Công ty AstraZeneca Việt Nam, qua Diễn đàn Doanh nghiệp, 04/8/2025",
     url="https://diendandoanhnghiep.vn/nhan-dien-ach-tac-phap-luat-kinh-doanh-chong-cheo-quy-dinh-ve-nhap-khau-thiet-bi-y-te-10158516.html",
     text=["1.2.đ: Nghị định này không áp dụng đối với: Các sản phẩm dùng trong y tế với mục đích nghiên cứu (Research Use Only - RUO), "
           "các sản phẩm dùng trong phòng thí nghiệm (Laboratory Use Only - LUO).",
           "48.1.a: Các trường hợp phải có giấy phép nhập khẩu: Trang thiết bị y tế chưa có số lưu hành nhập khẩu chỉ để phục vụ nghiên "
           "cứu khoa học, kiểm định, kiểm nghiệm, khảo nghiệm, đánh giá chất lượng hoặc đào tạo"],
     fixed="Chưa biết.",
     atoms=A9, L=[n("48.1.a", PR, ACT9, C9, "Điều 48 khoản 1 điểm a", [RUO])],
     reading="Điều 1 khoản 2 là một quy định ngang hàng «không phải xin phép», không phải ngoại lệ chung của cả Nghị định.",
     N=[n("48.1.a", PR, ACT9, C9, "Điều 48 khoản 1 điểm a"), n("1.2.đ", PE, ACT9, RUO, "Điều 1 khoản 2 điểm đ")],
     T_kind=None, T=None)

# ------------------------------------------------------------------ K10
A10 = [enum("thoi_diem_khai_bo_sung", "Điều 49 khoản 2", "trước khi công bố quyết định thanh tra, kiểm tra",
            "trong khi thanh tra, kiểm tra", "sau kết luận")]
TRUOC = s("thoi_diem_khai_bo_sung", "trước khi công bố quyết định thanh tra, kiểm tra")
TRONG = s("thoi_diem_khai_bo_sung", "trong khi thanh tra, kiểm tra")
ACT10 = "xu_phat_nguoi_nop_thue_da_khai_bo_sung"
L10 = [n("49.2", PE, ACT10, TRONG, "Điều 49 khoản 2"), n("145.3", PR, ACT10, "true", "Điều 145 khoản 3")]
case(id="K10", doc="DT-QLT", doc_type="law", date="2018-01-01",
     title="Dự thảo Luật Quản lý thuế (sửa đổi) (trước Luật 38/2019), Điều 49 khoản 2 với Điều 145 khoản 3",
     claimed="VCCI góp ý dự thảo (trang VIB Online)",
     url="https://vibonline.com.vn/bao_cao/vcci_-gop-y-du-thao-luat-quan-ly-thue-sua-doi",
     text=["49.2 (theo trích dẫn của VCCI): trong thời gian cơ quan thuế thực hiện thanh tra, kiểm tra […] có khai bổ sung hồ sơ khai thuế, "
           "thì hồ sơ khai bổ sung này không là căn cứ để người nộp thuế không bị xử lý vi phạm pháp luật về thuế",
           "145.3 (theo trích dẫn của VCCI, phần đầu bị lược): «… không bị xử phạm vi phạm thủ tục hành chính thuế, thiếu thuế, trốn thuế»"],
     fixed="Luật 38/2019/QH14: 47.2 xử phạt khi khai bổ sung sau khi đã công bố quyết định thanh tra; 142.3 không xử phạt nếu đã khai bổ "
           "sung và nộp đủ trước thời điểm đó.",
     atoms=A10, L=L10, L_note="KHÔNG TÌM ĐƯỢC bản dự thảo; điều kiện của 145.3 bị nguồn lược bỏ, nên kết quả L tính là «không biết».",
     reading="Như trích dẫn: 145.3 không có điều kiện về thời điểm.", N=L10,
     T_kind="luật đã thông qua",
     T=[n("47.2", OB, ACT10, TRONG, "Điều 47 khoản 2"), n("142.3", PR, ACT10, TRUOC, "Điều 142 khoản 3")])

# ------------------------------------------------------------------ K11
A11 = [enum("so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao", "Điều 51 khoản 1",
            "dưới 5 ngày", "từ 5 đến dưới 10 ngày", "từ 10 đến dưới 45 ngày", "từ 45 ngày trở lên"),
       enum("co_quan_ban_hanh_van_ban_chi_tiet", "Điều 51 khoản 1", "trung ương", "địa phương"),
       enum("thu_tuc_ban_hanh_van_ban_chi_tiet", "Điều 51 khoản 2", "thông thường",
            "rút gọn hoặc đặc biệt, áp dụng trực tiếp", "rút gọn hoặc đặc biệt, còn văn bản chi tiết hoặc hướng dẫn"),
       b("van_ban_giao_co_quy_dinh_khac_ve_hieu_luc", "Điều 8")]
D = "so_ngay_tu_khi_ky_den_thoi_diem_co_hieu_luc_cua_noi_dung_duoc_giao"
TW, DP = s("co_quan_ban_hanh_van_ban_chi_tiet", "trung ương"), s("co_quan_ban_hanh_van_ban_chi_tiet", "địa phương")
TT = "thu_tuc_ban_hanh_van_ban_chi_tiet"
U5, U10, U45 = s(D, "dưới 5 ngày"), s(D, "từ 5 đến dưới 10 ngày"), s(D, "từ 10 đến dưới 45 ngày")
THUONG = al(s(TT, "thông thường"), an(al(TW, an(U5, U10, U45)), al(DP, an(U5, U10))))
RG = al(s(TT, "rút gọn hoặc đặc biệt, còn văn bản chi tiết hoặc hướng dẫn"), an(al(TW, an(U5, U10)), al(DP, U5)))
ACT11 = "cho_van_ban_chi_tiet_co_hieu_luc_cung_thoi_diem_voi_noi_dung_duoc_giao"
L11 = [n("8.3", OB, ACT11, "true", "Điều 8 khoản 3"), n("51.1", PR, ACT11, THUONG, "Điều 51 khoản 1"),
       n("51.2.a", PE, ACT11, s(TT, "rút gọn hoặc đặc biệt, áp dụng trực tiếp"), "Điều 51 khoản 2 điểm a"),
       n("51.2.b", PR, ACT11, RG, "Điều 51 khoản 2 điểm b")]
case(id="K11", doc="DT-VBQPPL", doc_type="law", date="2026-08-14",
     title="Dự thảo Luật về văn bản quy phạm pháp luật, bản 14/8/2026, Điều 51 khoản 2, khoản 3 với Điều 8 khoản 3",
     claimed="PGS.TS. Đinh Dũng Sỹ, xaydungchinhsach.chinhphu.vn, 22/8/2026",
     url="https://xaydungchinhsach.chinhphu.vn/trao-doi-gop-y-du-an-luat-ve-van-ban-quy-pham-phap-luat-119260822095104709.htm",
     text=["8.3: Dự thảo văn bản quy định chi tiết […] phải được ban hành để có hiệu lực cùng thời điểm có hiệu lực của văn bản hoặc điều, "
           "khoản, điểm được quy định chi tiết.",
           "51.1: […] không sớm hơn 45 ngày kể từ ngày thông qua hoặc ký ban hành đối với văn bản […] ở trung ương; không sớm hơn 10 ngày "
           "[…] đối với văn bản […] của chính quyền địa phương, trừ trường hợp quy định tại khoản 2 Điều này.",
           "51.2: […] rút gọn và trong trường hợp đặc biệt […]: a) Các văn bản được áp dụng trực tiếp, không có văn bản quy định chi tiết, "
           "hướng dẫn thi hành thì có thể có hiệu lực ngay […]; b) Các văn bản không thuộc […] điểm a […] không sớm hơn 10 ngày [trung "
           "ương] và 05 ngày [địa phương]",
           "51.3 (không mã hóa: nói về nội dung được giao, không phải văn bản chi tiết, và có ngoại lệ cho văn bản chi tiết ban hành kịp)"],
     fixed="Luật 32/2026/QH16: 8.1.b thêm «trừ văn bản hoặc điều, khoản, điểm giao quy định chi tiết có quy định khác»; 63.2 cho văn bản rút "
           "gọn có hiệu lực từ ngày ký (bỏ mốc 10 và 05 ngày); 63.1 giữ mốc 45 và 10 ngày.",
     atoms=A11, L=L11, reading="Không cần cách đọc nào thêm.", N=None,
     T_kind="luật đã thông qua",
     T=[n("8.1.b", OB, ACT11, "true", "Điều 8 khoản 1 điểm b", [s("van_ban_giao_co_quy_dinh_khac_ve_hieu_luc")]),
        n("63.1", PR, ACT11, THUONG, "Điều 63 khoản 1"),
        n("63.2", PE, ACT11, no(s(TT, "thông thường")), "Điều 63 khoản 2")])

# ------------------------------------------------------------------ K12
A12 = [b("co_giai_thuong_hoac_da_chu_nhiem_chu_tri_nhieu_do_an", "Điều 21 khoản 2"), b("da_dang_ky_hanh_nghe", "Điều 22 khoản 2"),
       b("co_chung_chi_hanh_nghe", "Điều 21 khoản 1")]
G12, DK = s("co_giai_thuong_hoac_da_chu_nhiem_chu_tri_nhieu_do_an"), s("da_dang_ky_hanh_nghe")
case(id="K12", doc="DT-KT", doc_type="law", date="2018-01-01",
     title="Dự thảo Luật Kiến trúc (bản VCCI góp ý, trước Luật 40/2019), Điều 21 khoản 2 với Điều 22 khoản 2",
     claimed="VCCI góp ý dự thảo (trang VIB Online)",
     url="https://vibonline.com.vn/bao_cao/gop-y-du-thao-luat-kien-truc",
     text=["21.2 (theo trích dẫn của VCCI; điều về người được miễn cấp chứng chỉ và đăng ký): Người đã có giải thưởng hạng Nhất kiến trúc quốc "
           "gia, đã đoạt giải thưởng quốc tế; đã chủ nhiệm, chủ trì nhiều đồ án, thiết kế công trình đã được xây dựng",
           "22.2 (theo trích dẫn của VCCI): Người không đăng ký không được đảm nhiệm chức danh chủ nhiệm, chủ trì thiết kế"],
     fixed="Luật 40/2019/QH14 bỏ đăng ký hành nghề và bỏ nhóm được miễn; 21.1: cá nhân chủ trì thiết kế phải có chứng chỉ.",
     atoms=A12,
     L=[n("21.2", PE, "hanh_nghe_khi_chua_dang_ky", G12, "Điều 21 khoản 2"),
        n("22.2", PR, "chu_nhiem_chu_tri_khi_chua_dang_ky", "true", "Điều 22 khoản 2")],
     reading="Được miễn đăng ký hành nghề thì được làm chủ nhiệm, chủ trì thiết kế khi chưa đăng ký.",
     N=[n("21.2", PE, "chu_nhiem_chu_tri_khi_chua_dang_ky", G12, "Điều 21 khoản 2"),
        n("22.2", PR, "chu_nhiem_chu_tri_khi_chua_dang_ky", "true", "Điều 22 khoản 2")],
     T_kind="luật đã thông qua",
     T=[n("21.1", PR, "chu_tri_thiet_ke", no(s("co_chung_chi_hanh_nghe")), "Điều 21 khoản 1"),
        n("21.2", PE, "tham_gia_dich_vu_kien_truc", no(s("co_chung_chi_hanh_nghe")), "Điều 21 khoản 2")])
