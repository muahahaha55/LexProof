# -*- coding: utf-8 -*-
"""What the case tools need to know about LexProof/Laws/Law44.lean, read from the file itself (never copied by hand).

Also holds the DEFAULTS of the case set: the value an atom takes when a situation does not mention it. Every default
must agree with ASSUMPTIONS, the sentence printed at the top of every annotator sheet. An atom whose «normal» value is
not obvious has default None: a case whose act reads it must state it, or the runner reports it underspecified
(fail closed, LexProof/Verify/Cases.lean)."""
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, "..", ".."))
LAW44 = os.path.join(ROOT, "LexProof", "Laws", "Law44.lean")

_src = open(LAW44, encoding="utf-8").read()


def _table(name):
    body = _src.split("def %s : AtomTable :=" % name, 1)[1].split("\ndef ", 1)[0]
    atoms = {}
    for line in body.splitlines():
        m = re.search(r'name := "([^"]+)".*domain := (.*) }', line)
        if not m:
            continue
        dom = m.group(2)
        atoms[m.group(1)] = ["đúng", "sai"] if dom.startswith(".bool") else re.findall(r'⟨"([^"]+)", "[^"]*"⟩', dom)
    return atoms


TS = _table("tS")
TP = _table("tP")
ATOMS = dict(TS, **TP)

NORM_ARTICLES = sorted(set(re.findall(r'nrm "[^"]+" \.\w+ "[^"]+" .*? "(Điều [^"]+)" \[', _src)))
NOT_ENCODED = re.findall(r'\("(Điều [^"]+)", "', _src.split("def notEncoded", 1)[1].split("\ndef ", 1)[0])
ACTS = re.findall(r'"([a-z0-9_]+)"', _src.split("def acts : List Act :=", 1)[1].split("\n", 1)[0])

# Articles with no norm in the module at all (docs/corpus.md#coverage: AI proposed «not encodable», reviewer agreed, 21/21).
ENCODED_ARTICLES = {5, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 32, 33, 34}
OUTSIDE = ["Điều %d" % i for i in range(1, 37) if i not in ENCODED_ARTICLES]

# Keys a case may name: a norm's article, a not-encoded clause, or an article outside the module.
VALID_KEYS = set(NORM_ARTICLES) | set(NOT_ENCODED) | set(OUTSIDE)
# Keys that make a case out of scope (passed to runCaseScoped as the not-encoded list).
SCOPE_OUT = list(NOT_ENCODED) + OUTSIDE

ASSUMPTIONS = (
    "Mọi chi tiết mà tình huống **không nêu** được coi là bình thường: mọi người liên quan từ đủ 18 tuổi; người uống "
    "không phải cán bộ, công chức, viên chức, người lao động trong cơ quan, tổ chức, người trong lực lượng vũ trang, học "
    "sinh hay sinh viên, và không ở trong giờ làm việc, học tập; không ai sắp lái xe hay đang có nồng độ cồn; địa điểm là "
    "nơi bình thường (nhà riêng, cửa hàng, quán ăn), không phải cơ sở y tế, giáo dục, nơi dành cho trẻ em, cơ sở cai "
    "nghiện, giam giữ, bảo trợ xã hội hay nơi làm việc của cơ quan nhà nước; việc bán là bán trực tiếp, không qua mạng; "
    "hàng hóa là thật, có nguồn gốc rõ, đạt chất lượng, tiêu chuẩn và an toàn thực phẩm; cơ sở kinh doanh có đăng ký kinh "
    "doanh và giấy phép; quảng cáo không có nội dung, phương tiện hay khung giờ đặc biệt nào ngoài những gì được nêu."
)

# Default per atom. None = no obvious normal value: a case must state it when its act reads it.
DEFAULTS = {
    "tuoi_nguoi_nhan": "từ đủ 18 tuổi trở lên",
    "do_con": None,
    "tuoi_nguoi_uong": "từ đủ 18 tuổi trở lên",
    "tuoi_nguoi_lao_dong": "từ đủ 18 tuổi trở lên",
    "nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5": "sai",
    "trong_gio_lam_viec_hoc_tap": "sai",
    "nghi_giua_gio_lam_viec_hoc_tap": "sai",
    "co_nong_do_con_trong_mau_hoac_hoi_tho": "sai",
    "loai_do_uong": None,
    "thong_tin_khong_chinh_xac_sai_su_that": "sai",
    "nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham": "sai",
    "nguyen_lieu_khong_bao_dam_chat_luong": "sai",
    "nguyen_lieu_khong_ro_nguon_goc_xuat_xu": "sai",
    "ruou_bia_gia": "sai",
    "ruou_bia_nhap_lau": "sai",
    "ruou_bia_khong_bao_dam_chat_luong": "sai",
    "ruou_bia_khong_ro_nguon_goc_xuat_xu": "sai",
    "co_dang_ky_kinh_doanh": "đúng",
    "co_giay_phep_kinh_doanh_ruou": "đúng",
    "dia_diem_co_so_y_te": "sai",
    "dia_diem_co_so_giao_duc": "sai",
    "dia_diem_cham_soc_vui_choi": "sai",
    "dia_diem_cai_nghien_giam_giu": "sai",
    "dia_diem_bao_tro_xa_hoi": "sai",
    "dia_diem_noi_lam_viec_co_quan": "sai",
    "dia_diem_duoc_phep_kinh_doanh": "sai",
    "trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc": "sai",
    "trong_thoi_gian_lam_viec_cua_co_quan_to_chuc": "sai",
    "do_con_nguong_5_5": None,
    "noi_dung_khuyen_khich_uong_ruou_bia": "sai",
    "noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh": "sai",
    "su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao": "sai",
    "phuong_tien_quang_cao_la_phuong_tien_giao_thong": "sai",
    "phuong_tien_quang_cao_la_bao_noi_bao_hinh": "sai",
    "trong_khung_gio_18_den_21_gio": "sai",
    "quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai": "sai",
    "thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21": "sai",
    "phuong_tien_quang_cao_ngoai_troi": "sai",
    "vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can": "sai",
    "co_so_lan_can_la_co_so_giao_duc": "sai",
    "co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi": "sai",
    "quang_cao_co_canh_bao_tac_hai_ruou_bia": None,
    "quang_cao_tren_moi_truong_dien_tu": "sai",
    "co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap": "sai",
    "do_con_bia_nguong_5_5": None,
    "quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao": "sai",
    "quang_cao_tren_phuong_tien_quang_cao_ngoai_troi": "sai",
    "la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia": "sai",
    "chu_the_la_to_chuc_ca_nhan_kinh_doanh_ruou_bia": None,
    "ban_theo_hinh_thuc_thuong_mai_dien_tu": "sai",
    "dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18": "đúng",
    "dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu": "đúng",
    "thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia": "đúng",
    "ap_dung_thanh_toan_khong_dung_tien_mat": "đúng",
    "muc_dich_kinh_doanh": None,
    "chu_the_la_ho_gia_dinh_ca_nhan": None,
    "co_ban_ke_khai_gui_ubnd_cap_xa_ve_san_xuat_ruou_thu_cong": None,
    "ruou_bia_khong_bao_dam_an_toan_thuc_pham": "sai",
    "ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat": "sai",
    "uong_truoc_hoac_trong_khi_tham_gia_giao_thong_voi_tu_cach_nguoi_dieu_khien": "sai",
    "co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem": None,
    "nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau": None,
    "co_yeu_cau_cua_co_quan_co_tham_quyen": None,
    "ruou_bia_do_co_so_minh_san_xuat_mua_ban": None,
    "co_so_ban_ruou_bia": None,
    "nghi_ngo_ve_do_tuoi_nguoi_mua": None,
    "co_so_ban_ruou_bia_tieu_dung_tai_cho": None,
    "khach_hang_da_uong_ruou_bia": None,
    "mo_moi_ke_tu_ngay_luat_co_hieu_luc": None,
    "trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te": None,
    "trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong": None,
    "chu_the_la_doanh_nghiep_thanh_lap_hop_phap": None,
    "bao_dam_dieu_kien_an_toan_thuc_pham": None,
    "bao_dam_dieu_kien_bao_ve_moi_truong": None,
    "chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap": None,
    "ban_cho_co_so_co_giay_phep_de_che_bien_lai": None,
    "co_hop_dong_mua_ban_voi_co_so_co_giay_phep": None,
    "dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou": None,
    # params
    "ngay_truoc_gio_lam_viec_hoc_tap": "sai",
    "danh_cho_nguoi_chua_du_18": "sai",
    "quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai": "sai",
    "su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien": "sai",
    "su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet": "sai",
    "ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em": "sai",
    "co_so_lan_can_danh_cho_nguoi_chua_du_18": "sai",
    "day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien": None,
    "nhan_vien_ky_thuat_trinh_do_phu_hop": None,
}

assert set(DEFAULTS) == set(ATOMS), sorted(set(DEFAULTS) ^ set(ATOMS))
for _a, _v in DEFAULTS.items():
    assert _v is None or _v in ATOMS[_a], (_a, _v)
