# Khóa bộ ca `Law44`, đợt 1 (KHÔNG gửi cho người gán nhãn)

> ## ⚠ BẢN NHÁP — CHƯA AI DUYỆT
>
> Tệp do `python eval/law44-cases/build.py run` sinh ra; không sửa tay. Cột «AI» là nhãn của AI soạn ca, đọc từ chữ của luật, **không** phải đáp án chuẩn. Đáp án chuẩn là nhãn của người gán nhãn, thu sau. Cột «Mã hóa» là câu trả lời của module `LexProof/Laws/Law44.lean`, tính bằng `runCaseScoped` (`LexProof/Verify/CasesScoped.lean`); **«noNormApplies» chỉ có nghĩa là không norm nào của module áp dụng, không có nghĩa là hợp pháp**, và luôn đi kèm trạng thái phạm vi.

Nguồn: `eval/law44-cases/cases_draft.py`, sha256 `784339573fa48c6fcf410aca109ad72418f9bc8d02d51c08e5722f97e79e0419`; module `LexProof/Laws/Law44.lean`, sha256 `5a49c83541b7fec13a6f1dee82efb817a6604ccb8d69a473f39665343e5cf2bb`.

## Tóm tắt

| | Số ca |
|---|---|
| Tổng | 70 |
| Ngoài phạm vi (`outOfScope`: khoản không mã hóa hoặc điều ngoài module) | 6 |
| Không chạy được (thiếu atom hoặc sai khóa) | 0 |
| Trong phạm vi, mã hóa trả lời **giống** nhãn AI | 64 |
| Trong phạm vi, mã hóa trả lời **khác** nhãn AI | 0 |

Khóa không có trong module (`unmentionedKeys`): không có.

Giống hay khác nhãn AI **không** nói mã hóa đúng hay sai: cả hai đều là bản đọc chưa duyệt. Ca khác nhau là chỗ nên xem trước khi có nhãn người gán. **Người soạn đợt 1 (AI) đã đọc module trước khi soạn ca**, nên tỉ lệ trùng khớp với nhãn AI gần như không có giá trị bằng chứng; giá trị của bộ ca nằm ở nhãn độc lập của người gán nhãn.

## Từng ca

| Ca | Mã phiếu | Khóa | Loại | Phạm vi | AI | Mã hóa | Norm áp dụng | Atom tình huống nêu | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| L01 | Q03 | Điều 5 khoản 1 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.1 | (chỉ mặc định) |  |
| L02 | Q48 | Điều 5 khoản 2 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.2 | tuoi_nguoi_uong = chưa đủ 18 tuổi |  |
| L03 | Q56 | Điều 5 khoản 2 | negativeControl | trong phạm vi | noNormApplies (high) | noNormApplies | — | (chỉ mặc định) | Chỉ có nghĩa là không quy định nào của luật điều chỉnh; không khẳng định gì thêm. |
| L04 | Q42 | Điều 5 khoản 3 | boundary | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.3a | tuoi_nguoi_nhan = chưa đủ 18 tuổi |  |
| L05 | Q51 | Điều 5 khoản 3 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.3b | tuoi_nguoi_nhan = chưa đủ 18 tuổi |  |
| L06 | Q24 | Điều 5 khoản 3 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.3c | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; tuoi_nguoi_nhan = chưa đủ 18 tuổi |  |
| L07 | Q34 | Điều 5 khoản 4 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.4 | tuoi_nguoi_lao_dong = chưa đủ 18 tuổi |  |
| L08 | Q17 | Điều 5 khoản 5 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.5 | nghi_giua_gio_lam_viec_hoc_tap = đúng; nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5 = đúng |  |
| L09 | Q28 | Điều 5 khoản 5 | negativeControl | trong phạm vi | noNormApplies (high) | noNormApplies | — | nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5 = đúng |  |
| L10 | Q06 | Điều 5 khoản 5 | boundary | trong phạm vi | forbidden (medium) | forbidden | Điều 5:5.5 | ngay_truoc_gio_lam_viec_hoc_tap = đúng; nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5 = đúng | «ngay trước» giờ học là khái niệm mở; ở đây chọn khoảng 30 phút. |
| L11 | Q62 | Điều 5 khoản 6 | boundary | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.6 | co_nong_do_con_trong_mau_hoac_hoi_tho = đúng |  |
| L12 | Q70 | Điều 5 khoản 7 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.7 | co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap = đúng; do_con = từ 15 độ trở lên; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; quang_cao_tren_moi_truong_dien_tu = đúng |  |
| L13 | Q14 | Điều 5 khoản 8 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.8 | thong_tin_khong_chinh_xac_sai_su_that = đúng |  |
| L14 | Q39 | Điều 5 khoản 9 nhánh (i) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.9.i | do_con = từ 15 độ trở lên; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu |  |
| L15 | Q59 | Điều 5 khoản 9 nhánh (ii) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.9.ii | do_con = từ 15 độ trở lên; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu |  |
| L16 | Q65 | Điều 11 | negativeControl | **NGOÀI PHẠM VI** (Điều 11) | noNormApplies (medium) | noNormApplies | — | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia | Theo chữ của luật này chỉ có dẫn chiếu sang pháp luật về khuyến mại; không có cấm trực tiếp. |
| L17 | Q66 | Điều 5 khoản 10 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.10 | nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham = đúng |  |
| L18 | Q09 | Điều 5 khoản 10 | boundary | trong phạm vi | noNormApplies (low) | noNormApplies | — | nguyen_lieu_khong_bao_dam_chat_luong = đúng | Phụ thuộc chữ «và» trong «không bảo đảm chất lượng và không rõ nguồn gốc»: đọc là cả hai cùng lúc thì không bị cấm; đọc là liệt kê thì bị cấm. |
| L19 | Q36 | Điều 5 khoản 11 nhánh (i) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.11.i | co_giay_phep_kinh_doanh_ruou = sai; do_con = từ 15 độ trở lên; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu |  |
| L20 | Q30 | Điều 5 khoản 11 nhánh (i) | boundary | trong phạm vi | noNormApplies (medium) | noNormApplies | — | co_giay_phep_kinh_doanh_ruou = sai; do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia | Chữ của luật nói «kinh doanh rượu» không có giấy phép, không nói bia. |
| L21 | Q32 | Điều 5 khoản 11 nhánh (i) | negativeControl | trong phạm vi | noNormApplies (high) | noNormApplies | — | do_con = từ 15 độ trở lên; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu |  |
| L22 | Q44 | Điều 5 khoản 11 nhánh (ii) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.11.ii | (chỉ mặc định) |  |
| L23 | Q16 | Điều 5 khoản 12 nhánh (i) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.12.i.b | ruou_bia_nhap_lau = đúng |  |
| L24 | Q04 | Điều 5 khoản 12 nhánh (i) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 5:5.12.i.c | ruou_bia_gia = đúng |  |
| L25 | Q13 | Điều 18 | positive | **NGOÀI PHẠM VI** (Điều 18) | forbidden (high) | forbidden | Điều 18:18.1 | do_con = từ 15 độ trở lên; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu; ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat = đúng |  |
| L26 | Q12 | Điều 10 khoản 1 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 10:10.1 | dia_diem_co_so_y_te = đúng |  |
| L27 | Q63 | Điều 10 khoản 2 | boundary | trong phạm vi | noNormApplies (medium) | noNormApplies | — | dia_diem_co_so_giao_duc = đúng |  |
| L28 | Q10 | Điều 10 khoản 6 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 10:10.6 | dia_diem_noi_lam_viec_co_quan = đúng; trong_thoi_gian_lam_viec_cua_co_quan_to_chuc = đúng |  |
| L29 | Q27 | Điều 10 khoản 6 | exception | trong phạm vi | noNormApplies (medium) | noNormApplies | — | dia_diem_duoc_phep_kinh_doanh = đúng; dia_diem_noi_lam_viec_co_quan = đúng; trong_thoi_gian_lam_viec_cua_co_quan_to_chuc = đúng |  |
| L30 | Q60 | Điều 10 khoản 7 | boundary | **NGOÀI PHẠM VI** (Điều 10 khoản 7) | noNormApplies (low) | noNormApplies | — | (chỉ mặc định) | Danh mục địa điểm công cộng do văn bản khác quy định; chỉ từ luật này không quyết được. |
| L31 | Q31 | Điều 12 khoản 3 điểm c nhánh (ii) | positive | trong phạm vi | forbidden (high) | forbidden | Điều 12:12.3.c.ii | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; phuong_tien_quang_cao_la_bao_noi_bao_hinh = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; trong_khung_gio_18_den_21_gio = đúng |  |
| L32 | Q35 | Điều 12 khoản 3 điểm c nhánh (ii) | exception | trong phạm vi | noNormApplies (high) | noNormApplies | — | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; phuong_tien_quang_cao_la_bao_noi_bao_hinh = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai = đúng; trong_khung_gio_18_den_21_gio = đúng |  |
| L33 | Q47 | Điều 12 khoản 3 điểm c nhánh (ii) | negativeControl | trong phạm vi | noNormApplies (high) | noNormApplies | — | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; phuong_tien_quang_cao_la_bao_noi_bao_hinh = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng |  |
| L34 | Q18 | Điều 12 khoản 4 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 12:12.4 | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; quang_cao_co_canh_bao_tac_hai_ruou_bia = sai |  |
| L35 | Q58 | Điều 12 khoản 3 điểm b | positive | trong phạm vi | forbidden (high) | forbidden | Điều 12:12.3.b | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; phuong_tien_quang_cao_la_phuong_tien_giao_thong = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng |  |
| L36 | Q46 | Điều 12 khoản 5 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 12:12.5 | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; quang_cao_tren_moi_truong_dien_tu = đúng |  |
| L37 | Q55 | Điều 12 khoản 2 điểm b | positive | trong phạm vi | forbidden (high) | forbidden | Điều 12:12.2.b | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao = đúng |  |
| L38 | Q61 | Điều 12 khoản 2 điểm a | positive | trong phạm vi | forbidden (high) | forbidden | Điều 12:12.2.a | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = dưới 5,5 độ; do_con_nguong_5_5 = dưới 5,5 độ; loai_do_uong = bia; noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng |  |
| L39 | Q57 | Điều 13 khoản 1 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 13:13.1 | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao = đúng |  |
| L40 | Q40 | Điều 13 khoản 2 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 13:13.2 | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = bia; phuong_tien_quang_cao_ngoai_troi = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; quang_cao_tren_phuong_tien_quang_cao_ngoai_troi = đúng |  |
| L41 | Q19 | Điều 13 khoản 2 | exception | trong phạm vi | noNormApplies (medium) | noNormApplies | — | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia = đúng; loai_do_uong = bia; phuong_tien_quang_cao_ngoai_troi = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng; quang_cao_tren_phuong_tien_quang_cao_ngoai_troi = đúng |  |
| L42 | Q22 | Điều 13 | positive | trong phạm vi | forbidden (medium) | forbidden | Điều 13:13.dan.12.2.a | do_con = dưới 15 độ; do_con_bia_nguong_5_5 = từ 5,5 độ trở lên; do_con_nguong_5_5 = từ 5,5 độ trở lên; loai_do_uong = rượu; noi_dung_khuyen_khich_uong_ruou_bia = đúng; quang_cao_co_canh_bao_tac_hai_ruou_bia = đúng | Rượu 5,5–dưới 15 độ phải tuân thủ cả quy định chung về nội dung quảng cáo, qua dẫn chiếu. |
| L43 | Q05 | Điều 14 | positive | **NGOÀI PHẠM VI** (Điều 14) | forbidden (high) | forbidden | Điều 14:14.1 | chu_the_la_to_chuc_ca_nhan_kinh_doanh_ruou_bia = đúng |  |
| L44 | Q69 | Điều 15 khoản 1 | positive | trong phạm vi | explicitlyPermitted (medium) | explicitlyPermitted | Điều 15:15.1.p | bao_dam_dieu_kien_an_toan_thuc_pham = đúng; bao_dam_dieu_kien_bao_ve_moi_truong = đúng; chu_the_la_doanh_nghiep_thanh_lap_hop_phap = đúng; day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien = đúng; do_con_nguong_5_5 = từ 5,5 độ trở lên; nhan_vien_ky_thuat_trinh_do_phu_hop = đúng |  |
| L45 | Q21 | Điều 15 khoản 1 | boundary | trong phạm vi | forbidden (medium) | forbidden | Điều 15:15.1 | bao_dam_dieu_kien_an_toan_thuc_pham = đúng; bao_dam_dieu_kien_bao_ve_moi_truong = đúng; chu_the_la_doanh_nghiep_thanh_lap_hop_phap = đúng; day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien = đúng; do_con_nguong_5_5 = từ 5,5 độ trở lên; nhan_vien_ky_thuat_trinh_do_phu_hop = sai |  |
| L46 | Q43 | Điều 15 khoản 4 | positive | trong phạm vi | explicitlyPermitted (medium) | explicitlyPermitted | Điều 15:15.4.p | co_dang_ky_kinh_doanh = đúng; dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou = đúng; do_con_nguong_5_5 = từ 5,5 độ trở lên |  |
| L47 | Q52 | Điều 15 khoản 4 | boundary | trong phạm vi | noNormApplies (low) | noNormApplies | — | co_dang_ky_kinh_doanh = đúng; dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou = đúng; do_con_nguong_5_5 = dưới 5,5 độ | Điều kiện cấp phép trong luật chỉ nói rượu từ 5,5 độ; rượu dưới 5,5 độ do Chính phủ quy định. |
| L48 | Q26 | Điều 16 khoản 4 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 16:16.4 | ap_dung_thanh_toan_khong_dung_tien_mat = sai; ban_theo_hinh_thuc_thuong_mai_dien_tu = đúng |  |
| L49 | Q64 | Điều 16 khoản 4 | negativeControl | trong phạm vi | noNormApplies (high) | noNormApplies | — | ban_theo_hinh_thuc_thuong_mai_dien_tu = đúng |  |
| L50 | Q25 | Điều 17 khoản 1 | positive | **NGOÀI PHẠM VI** (Điều 17 khoản 1) | forbidden (low) | forbidden | Điều 17:17.1 | chu_the_la_ho_gia_dinh_ca_nhan = đúng; co_ban_ke_khai_gui_ubnd_cap_xa_ve_san_xuat_ruou_thu_cong = sai; muc_dich_kinh_doanh = sai | Luật viết thành nghĩa vụ phải có bản kê khai; không chắc đây là cấm sản xuất hay chỉ là nghĩa vụ kê khai. |
| L51 | Q41 | Điều 17 khoản 1 | negativeControl | **NGOÀI PHẠM VI** (Điều 17 khoản 1) | noNormApplies (medium) | noNormApplies | — | chu_the_la_ho_gia_dinh_ca_nhan = đúng; co_ban_ke_khai_gui_ubnd_cap_xa_ve_san_xuat_ruou_thu_cong = đúng; muc_dich_kinh_doanh = sai |  |
| L52 | Q54 | Điều 19 khoản 1 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 19:19.1 | dia_diem_co_so_y_te = đúng |  |
| L53 | Q20 | Điều 19 khoản 2 | boundary | trong phạm vi | noNormApplies (medium) | noNormApplies | — | (chỉ mặc định) |  |
| L54 | Q45 | Điều 19 khoản 3 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 19:19.3 | danh_cho_nguoi_chua_du_18 = đúng; dia_diem_cham_soc_vui_choi = đúng |  |
| L55 | Q33 | Điều 19 khoản 3 | boundary | trong phạm vi | noNormApplies (medium) | noNormApplies | — | dia_diem_cham_soc_vui_choi = đúng |  |
| L56 | Q50 | Điều 20 khoản 2 | positive | trong phạm vi | required (medium) | required | Điều 20:20.2 | (chỉ mặc định) |  |
| L57 | Q11 | Điều 21 khoản 1 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 21:21.1 | uong_truoc_hoac_trong_khi_tham_gia_giao_thong_voi_tu_cach_nguoi_dieu_khien = đúng |  |
| L58 | Q07 | Điều 32 khoản 5 nhánh (i) | positive | trong phạm vi | required (high) | required | Điều 32:32.5.i | co_so_ban_ruou_bia = đúng |  |
| L59 | Q01 | Điều 32 khoản 5 nhánh (ii) | positive | trong phạm vi | explicitlyPermitted (high) | explicitlyPermitted | Điều 32:32.5.ii | nghi_ngo_ve_do_tuoi_nguoi_mua = đúng |  |
| L60 | Q37 | Điều 32 khoản 5 nhánh (ii) | boundary | trong phạm vi | noNormApplies (medium) | noNormApplies | — | nghi_ngo_ve_do_tuoi_nguoi_mua = sai |  |
| L61 | Q08 | Điều 32 khoản 7 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 32:32.7 | mo_moi_ke_tu_ngay_luat_co_hieu_luc = đúng; trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong = đúng; trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te = sai |  |
| L62 | Q68 | Điều 32 khoản 7 | boundary | trong phạm vi | noNormApplies (high) | noNormApplies | — | mo_moi_ke_tu_ngay_luat_co_hieu_luc = đúng; trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong = sai; trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te = sai |  |
| L63 | Q02 | Điều 32 khoản 7 | boundary | trong phạm vi | noNormApplies (medium) | noNormApplies | — | mo_moi_ke_tu_ngay_luat_co_hieu_luc = sai; trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong = sai; trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te = đúng |  |
| L64 | Q38 | Điều 32 khoản 6 nhánh (i) | positive | trong phạm vi | required (high) | required | Điều 32:32.6.i | co_so_ban_ruou_bia_tieu_dung_tai_cho = đúng; khach_hang_da_uong_ruou_bia = đúng |  |
| L65 | Q29 | Điều 32 khoản 3 | positive | trong phạm vi | forbidden (high) | forbidden | Điều 32:32.3 | tuoi_nguoi_lao_dong = chưa đủ 18 tuổi |  |
| L66 | Q49 | Điều 32 khoản 4 | positive | trong phạm vi | required (high) | required | Điều 32:32.4 | ruou_bia_do_co_so_minh_san_xuat_mua_ban = đúng; ruou_bia_khong_bao_dam_an_toan_thuc_pham = đúng |  |
| L67 | Q23 | Điều 32 khoản 2 | positive | trong phạm vi | required (high) | required | Điều 32:32.2 | co_yeu_cau_cua_co_quan_co_tham_quyen = đúng |  |
| L68 | Q15 | Điều 33 khoản 3 điểm a nhánh (i) | positive | trong phạm vi | required (high) | required | Điều 33:33.3.a.i | co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem = đúng |  |
| L69 | Q67 | Điều 33 khoản 3 điểm a nhánh (ii) | positive | trong phạm vi | required (medium) | required | Điều 33:33.3.a.ii | nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau = đúng |  |
| L70 | Q53 | Điều 34 khoản 1 nhánh (i) | positive | trong phạm vi | required (high) | required | Điều 34:34.1.i | (chỉ mặc định) |  |

## Giả định mặc định (in ở đầu mọi phiếu)

Mọi chi tiết mà tình huống **không nêu** được coi là bình thường: mọi người liên quan từ đủ 18 tuổi; người uống không phải cán bộ, công chức, viên chức, người lao động trong cơ quan, tổ chức, người trong lực lượng vũ trang, học sinh hay sinh viên, và không ở trong giờ làm việc, học tập; không ai sắp lái xe hay đang có nồng độ cồn; địa điểm là nơi bình thường (nhà riêng, cửa hàng, quán ăn), không phải cơ sở y tế, giáo dục, nơi dành cho trẻ em, cơ sở cai nghiện, giam giữ, bảo trợ xã hội hay nơi làm việc của cơ quan nhà nước; việc bán là bán trực tiếp, không qua mạng; hàng hóa là thật, có nguồn gốc rõ, đạt chất lượng, tiêu chuẩn và an toàn thực phẩm; cơ sở kinh doanh có đăng ký kinh doanh và giấy phép; quảng cáo không có nội dung, phương tiện hay khung giờ đặc biệt nào ngoài những gì được nêu.
