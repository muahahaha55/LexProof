# Lưu trữ: phiếu duyệt đã áp dụng hoặc đã có lần duyệt sau

Các phiếu dưới đây giữ **nguyên văn** (kể cả tiêu đề và đường dẫn bên trong, có thể trỏ tới tệp cũ; xem lịch sử git). Phiếu đang có hiệu lực, được module `Laws` hoặc báo cáo trỏ tới, vẫn là tệp riêng trong `docs/review/`.

Mục lục:

- [Phiếu duyệt bản dịch: Điều 5 (44/2019/QH14)](#duyet-ban-dich-dieu-5)
- [Phiếu duyệt bản dịch: Điều 15 (44/2019/QH14)](#duyet-ban-dich-dieu-15)
- [Phiếu duyệt bản dịch: Điều 15 (44/2019/QH14)](#duyet-ban-dich-dieu-15-lan-2)
- [Phiếu duyệt bản dịch: Điều 19 (44/2019/QH14)](#duyet-ban-dich-dieu-19)
- [Phiếu duyệt bản dịch: Điều 32 (44/2019/QH14)](#duyet-ban-dich-dieu-32)
- [Phiếu duyệt bảng thuật ngữ: 44/2019/QH14](#duyet-bang-thuat-ngu-44-2019-QH14)
- [Phiếu duyệt bảng thuật ngữ: 44/2019/QH14](#duyet-bang-thuat-ngu-44-2019-QH14-2)
- [Phiếu duyệt bảng thuật ngữ: 44/2019/QH14](#duyet-bang-thuat-ngu-44-2019-QH14-3)
- [Phiếu duyệt bảng thuật ngữ: 44/2019/QH14](#duyet-bang-thuat-ngu-44-2019-QH14-4)
- [Phiếu duyệt bảng thuật ngữ: 44/2019/QH14](#duyet-bang-thuat-ngu-44-2019-QH14-5)
- [Phiếu duyệt cạnh kéo theo: 44/2019/QH14](#duyet-canh-keo-theo-44-2019-QH14)
- [Phiếu duyệt norm suy ra: 44/2019/QH14](#duyet-norm-suy-ra-44-2019-QH14)
- [Vũ Đức Phong  18/11/2026](#ket-qua-doi-chieu-Phong-2026-11-18)
- [Vũ Đức Phong  18/11/2026](#ket-qua-doi-chieu-Phong-2026-11-19)
- [Vũ Đức Phong  20/11/2026](#ket-qua-doi-chieu-Phong-2026-11-20)

<a id="duyet-ban-dich-dieu-5"></a>

# Phiếu duyệt bản dịch: Điều 5 (44/2019/QH14)

Đánh dấu **đúng một** ô ở mỗi hàng bằng cách đổi `☐` thành `☒`. Đọc từng norm với chữ của luật (cột «Trích dẫn» và văn bản gốc). Bác một norm thì phải ghi lý do; norm đó sẽ được ghi là «không mã hóa» kèm lý do của bạn.
Bác một giả định, hoặc không đồng ý để một khoản ngoài phạm vi, thì bản dịch **không** được đưa vào thư viện: phải dịch lại.

Bản dịch: `eval/translate/article5.llm.json`

sha256 bản dịch: bc5feda9f6e12c89df2959c0427ea681e82ade640e1af5452acb8a206e67fedb

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-20

## 1. Norm

| Mã | Nguồn | Trích dẫn | Tính chất | Hành vi | Áp dụng khi | Ngoại lệ | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|---|---|
| N:5.1 | Điều 5 khoản 1 | «Xúi giục, kích động, lôi kéo, ép buộc người khác uống rượu, bia» | cấm | `xui_giuc_ep_buoc_uong_ruou_bia` | luôn áp dụng | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.2 | Điều 5 khoản 2 | «Người chưa đủ 18 tuổi uống rượu, bia» | cấm | `uong_ruou_bia` | «S1 nguoi_uong_chua_du_18_tuoi» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.3a | Điều 5 khoản 3 | «Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi» | cấm | `ban_ruou_bia` | «S2 nguoi_duoc_ban_cung_cap_khuyen_mai_chua_du_18_tuoi» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.3b | Điều 5 khoản 3 | «Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi» | cấm | `cung_cap_ruou_bia` | «S2 nguoi_duoc_ban_cung_cap_khuyen_mai_chua_du_18_tuoi» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.3c | Điều 5 khoản 3 | «Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi» | cấm | `khuyen_mai_ruou_bia` | «S2 nguoi_duoc_ban_cung_cap_khuyen_mai_chua_du_18_tuoi» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.4 | Điều 5 khoản 4 | «Sử dụng lao động là người chưa đủ 18 tuổi trực tiếp tham gia vào việc sản xuất, mua bán rượu, bia» | cấm | `su_dung_lao_dong` | («S3 nguoi_lao_dong_chua_du_18_tuoi» VÀ «S4 lao_dong_truc_tiep_tham_gia_san_xuat_mua_ban_ruou_bia») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.5 | Điều 5 khoản 5 | «uống rượu, bia ngay trước, trong giờ làm việc, học tập và nghỉ giữa giờ làm việc, học tập» | cấm | `uong_ruou_bia` | («S5 nguoi_uong_thuoc_nhom_chu_the_khoan_5» VÀ («S6 thoi_diem_uong = trong_gio_lam_viec_hoc_tap» HOẶC «S6 thoi_diem_uong = nghi_giua_gio_lam_viec_hoc_tap» HOẶC («S6 thoi_diem_uong = ngoai_gio_lam_viec_hoc_tap» VÀ «P1 thoi_diem_la_ngay_truoc_gio_lam_viec_hoc_tap» (khái niệm mở, người dùng tự quyết)))) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.6 | Điều 5 khoản 6 | «Điều khiển phương tiện giao thông mà trong máu hoặc hơi thở có nồng độ cồn» | cấm | `dieu_khien_phuong_tien_giao_thong` | «S7 trong_mau_hoac_hoi_tho_co_nong_do_con» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.7 | Điều 5 khoản 7 | «Quảng cáo rượu có độ cồn từ 15 độ trở lên» | cấm | `quang_cao_ruou_bia` | («S8 loai_san_pham = ruou» VÀ «S9 san_pham_co_do_con_tu_15_do_tro_len») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.8 | Điều 5 khoản 8 | «Cung cấp thông tin không chính xác, sai sự thật về ảnh hưởng của rượu, bia đối với sức khỏe» | cấm | `cung_cap_thong_tin_suc_khoe_ruou_bia` | «S11 thong_tin_khong_chinh_xac_sai_su_that» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.9.1 | Điều 5 khoản 9 nhánh (i) | «Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên» | cấm | `khuyen_mai_ruou_bia` | «S9 san_pham_co_do_con_tu_15_do_tro_len» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.9.2 | Điều 5 khoản 9 nhánh (ii) | «sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức» | cấm | `dung_ruou_bia_de_khuyen_mai` | «S10 ruou_bia_dung_de_khuyen_mai_co_do_con_tu_15_do_tro_len» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.10.1 | Điều 5 khoản 10 nhánh (i) | «Sử dụng nguyên liệu, phụ gia, chất hỗ trợ chế biến không được phép dùng trong thực phẩm» | cấm | `su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia` | «S12 nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.10.2 | Điều 5 khoản 10 nhánh (ii) | «nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm không bảo đảm chất lượng và không rõ nguồn gốc, xuất xứ để sản xuất, pha chế rượu, bia» | cấm | `su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia` | («S13 nguyen_lieu_khong_bao_dam_chat_luong» VÀ «S14 nguyen_lieu_khong_ro_nguon_goc_xuat_xu») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.11.1 | Điều 5 khoản 11 nhánh (i) | «Kinh doanh rượu không có giấy phép hoặc không đăng ký» | cấm | `kinh_doanh_ruou_bia` | («S8 loai_san_pham = ruou» VÀ KHÔNG ((«S15 co_giay_phep_kinh_doanh_ruou» HOẶC «S16 da_dang_ky_kinh_doanh_ruou»))) | — | ☐ Chấp nhận<br>[x] ☐ Bác |thiếu một trong hai (giấy phép hoặc đăng ký) đã vi phạm |
| N:5.11.2 | Điều 5 khoản 11 nhánh (ii) | «bán rượu, bia bằng máy bán hàng tự động» | cấm | `ban_ruou_bia` | «S17 ban_bang_may_ban_hang_tu_dong» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.12.1a | Điều 5 khoản 12 nhánh (i) | «Kinh doanh, tàng trữ, vận chuyển rượu, bia giả, nhập lậu, không bảo đảm chất lượng, không rõ nguồn gốc, xuất xứ» | cấm | `kinh_doanh_ruou_bia` | («S18 ruou_bia_gia» HOẶC «S19 ruou_bia_nhap_lau» HOẶC «S20 ruou_bia_khong_bao_dam_chat_luong» HOẶC «S21 ruou_bia_khong_ro_nguon_goc_xuat_xu») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.12.1b | Điều 5 khoản 12 nhánh (i) | «Kinh doanh, tàng trữ, vận chuyển rượu, bia giả, nhập lậu, không bảo đảm chất lượng, không rõ nguồn gốc, xuất xứ» | cấm | `tang_tru_ruou_bia` | («S18 ruou_bia_gia» HOẶC «S19 ruou_bia_nhap_lau» HOẶC «S20 ruou_bia_khong_bao_dam_chat_luong» HOẶC «S21 ruou_bia_khong_ro_nguon_goc_xuat_xu») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.12.1c | Điều 5 khoản 12 nhánh (i) | «Kinh doanh, tàng trữ, vận chuyển rượu, bia giả, nhập lậu, không bảo đảm chất lượng, không rõ nguồn gốc, xuất xứ» | cấm | `van_chuyen_ruou_bia` | («S18 ruou_bia_gia» HOẶC «S19 ruou_bia_nhap_lau» HOẶC «S20 ruou_bia_khong_bao_dam_chat_luong» HOẶC «S21 ruou_bia_khong_ro_nguon_goc_xuat_xu») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:5.12.2 | Điều 5 khoản 12 nhánh (ii) | «nhập lậu rượu, bia» | cấm | `nhap_lau_ruou_bia` | luôn áp dụng | — | [x] ☐ Chấp nhận<br>☐ Bác |  |

## 2. Giả định của bản dịch

| Mã | Giả định | Quyết định |
|---|---|---|
| A:1 | Ngày hiệu lực 2020-01-01 không có trong văn bản được cung cấp; giá trị lấy từ kiến thức bên ngoài và cần người đối chiếu kiểm tra. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:2 | Tiêu đề Điều 5 («Các hành vi bị nghiêm cấm») được áp dụng cho mọi khoản, nên mọi norm có modality «prohibition» (Quy tắc 7). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:3 | Các khoản 9, 10, 11, 12 chứa nhiều lệnh cấm ngăn bằng dấu «;» được tách thành nhánh (i), (ii) theo thứ tự xuất hiện. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:4 | Khoản 3 và khoản 12 nhánh (i) liệt kê nhiều động từ nên được tách thành một norm cho mỗi động từ (cùng source và quote) để mã «act» thống nhất với các khoản khác (ban_ruou_bia, khuyen_mai_ruou_bia, kinh_doanh_ruou_bia). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:5 | Khoản 2 cấm hành vi của chính người chưa đủ 18 tuổi (người uống), còn khoản 3 cấm hành vi của người bán, cung cấp, khuyến mại cho người chưa đủ 18 tuổi; vì vậy dùng hai atom khác nhau (S1, S2). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:6 | Khoản 5: «giờ làm việc» được hiểu là giờ của nhóm cán bộ, công chức, viên chức, người lao động, lực lượng vũ trang, còn «giờ học tập» là giờ của học sinh, sinh viên; S6 chỉ thời điểm theo lịch của chính người uống. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:7 | Khoản 5: «ngay trước» giờ làm việc, học tập là khái niệm mở về khoảng thời gian, nên được mã hóa thành tham số P1 và không gán giá trị. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:8 | Khoản 6 không nêu ngưỡng, nên mọi nồng độ cồn lớn hơn 0 trong máu hoặc hơi thở đều làm S7 đúng. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:9 | Khoản 7 chỉ nói «rượu», không nói «bia», nên điều kiện có thêm S8 = ruou; quảng cáo bia không thuộc norm 5.7. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:10 | Khoản 9 nhánh (i): cụm «có độ cồn từ 15 độ trở lên» được hiểu là bổ nghĩa cho rượu, bia đang được khuyến mại (S9); nhánh (ii) nói về rượu, bia dùng làm hàng khuyến mại (S10), là atom riêng. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:11 | Khoản 10: phần đuôi «để sản xuất, pha chế rượu, bia» nằm cuối nhánh (ii) được hiểu là áp dụng cho cả nhánh (i); hành vi của cả hai nhánh dùng chung act. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:12 | Khoản 10 nhánh (ii): từ «và» được đọc theo nghĩa đen là hai điều kiện đồng thời (không bảo đảm chất lượng VÀ không rõ nguồn gốc); cách đọc khác (chỉ cần một trong hai) cũng có thể đúng, cần người đối chiếu kiểm tra. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:13 | Khoản 11 nhánh (i): «không có giấy phép hoặc không đăng ký» được hiểu là có giấy phép hoặc có đăng ký thì không vi phạm, nên chỉ cấm khi thiếu cả hai; hình thức nào bắt buộc trong từng trường hợp do điều khác quy định, không có trong văn bản này. | ☐ Chấp nhận<br>[x] ☐ Bác |
| A:14 | Khoản 11 nhánh (i) chỉ áp dụng cho rượu (S8 = ruou); kinh doanh bia không thuộc norm này. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:15 | Khoản 12 nhánh (i): các thuộc tính giả, nhập lậu, không bảo đảm chất lượng, không rõ nguồn gốc xuất xứ là các điều kiện thay thế nhau (or); «không rõ nguồn gốc, xuất xứ» là một atom duy nhất. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:16 | Không khoản nào có cụm «trừ ...», nên mọi «exceptions» đều để rỗng. | [x] ☐ Chấp nhận<br>☐ Bác |

## 3. Khoản để ngoài (`not_encoded`)

| Mã | Khoản | Lý do của bản dịch | Quyết định |
|---|---|---|---|
| X:1 | Điều 5 khoản 13 | Khoản dẫn chiếu tới các hành vi bị nghiêm cấm do luật khác quy định; nội dung không có trong văn bản được cung cấp nên không thể mã hóa thành norm cụ thể. | [x] ☐ Đồng ý để ngoài<br>☐ Không đồng ý |

---

<a id="duyet-ban-dich-dieu-15"></a>

# Phiếu duyệt bản dịch: Điều 15 (44/2019/QH14)

Đánh dấu **đúng một** ô ở mỗi hàng bằng cách đổi `☐` thành `☒`. Đọc từng norm với chữ của luật (cột «Trích dẫn» và văn bản gốc). Bác một norm thì phải ghi lý do; norm đó sẽ được ghi là «không mã hóa» kèm lý do của bạn.
Bác một giả định, hoặc không đồng ý để một khoản ngoài phạm vi, thì bản dịch **không** được đưa vào thư viện: phải dịch lại.

Bản dịch: `eval/translate/article15.llm.json`

sha256 bản dịch: 98241e1293cf2b9b317ffa8915791493b801fe6dae50e8ad69b07ac02545e902

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-20

## 1. Norm

| Mã | Nguồn | Trích dẫn | Tính chất | Hành vi | Áp dụng khi | Ngoại lệ | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|---|---|
| N:15.1 | Điều 15 khoản 1 | «Điều kiện cấp phép sản xuất rượu công nghiệp có độ cồn từ 5,5 độ trở lên bao gồm» | được phép | `duoc_cap_phep_san_xuat_ruou_cong_nghiep` | («S2 san_xuat_ruou_cong_nghiep» VÀ «S1 do_con_tu_5_5_do_tro_len» VÀ «S6 loai_chu_the = doanh_nghiep» VÀ «P1 duoc_thanh_lap_theo_quy_dinh_phap_luat» (khái niệm mở, người dùng tự quyết) VÀ «S7 co_day_chuyen_may_moc_thiet_bi_quy_trinh_cong_nghe» VÀ «P2 day_chuyen_dap_ung_quy_mo_du_kien_san_xuat» (khái niệm mở, người dùng tự quyết) VÀ «P3 bao_dam_dieu_kien_an_toan_thuc_pham» (khái niệm mở, người dùng tự quyết) VÀ «P4 bao_dam_dieu_kien_bao_ve_moi_truong» (khái niệm mở, người dùng tự quyết) VÀ «S8 co_nhan_vien_ky_thuat» VÀ «P5 trinh_do_chuyen_mon_phu_hop_nganh_nghe_san_xuat_ruou» (khái niệm mở, người dùng tự quyết)) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:15.2 | Điều 15 khoản 2 | «Điều kiện cấp phép sản xuất rượu thủ công có độ cồn từ 5,5 độ trở lên nhằm mục đích kinh doanh, trừ trường hợp quy định tại khoản 3 Điều này» | được phép | `duoc_cap_phep_san_xuat_ruou_thu_cong` | («S3 san_xuat_ruou_thu_cong_nham_muc_dich_kinh_doanh» VÀ «S1 do_con_tu_5_5_do_tro_len» VÀ («S6 loai_chu_the = doanh_nghiep» HOẶC «S6 loai_chu_the = hop_tac_xa» HOẶC «S6 loai_chu_the = lien_hiep_hop_tac_xa» HOẶC «S6 loai_chu_the = ho_kinh_doanh») VÀ «P1 duoc_thanh_lap_theo_quy_dinh_phap_luat» (khái niệm mở, người dùng tự quyết) VÀ «P3 bao_dam_dieu_kien_an_toan_thuc_pham» (khái niệm mở, người dùng tự quyết)) | («S4 san_xuat_ruou_thu_cong_ban_cho_co_so_co_giay_phep_de_che_bien_lai» VÀ («S6 loai_chu_the = ho_gia_dinh» HOẶC «S6 loai_chu_the = ca_nhan»)) | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:15.3 | Điều 15 khoản 3 | «Điều kiện đối với hộ gia đình, cá nhân sản xuất rượu thủ công có độ cồn từ 5,5 độ trở lên bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại» | được phép | `san_xuat_ruou_thu_cong_ban_cho_co_so_che_bien_lai` | («S4 san_xuat_ruou_thu_cong_ban_cho_co_so_co_giay_phep_de_che_bien_lai» VÀ «S1 do_con_tu_5_5_do_tro_len» VÀ («S6 loai_chu_the = ho_gia_dinh» HOẶC «S6 loai_chu_the = ca_nhan») VÀ «S9 co_hop_dong_mua_ban_voi_co_so_co_giay_phep_san_xuat_ruou» VÀ «S10 co_dang_ky_voi_ubnd_cap_xa_noi_co_co_so_san_xuat» VÀ «P3 bao_dam_dieu_kien_an_toan_thuc_pham» (khái niệm mở, người dùng tự quyết)) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:15.4 | Điều 15 khoản 4 | «Điều kiện cấp phép mua bán rượu có độ cồn từ 5,5 độ trở lên» | được phép | `duoc_cap_phep_mua_ban_ruou` | («S5 mua_ban_ruou» VÀ «S1 do_con_tu_5_5_do_tro_len» VÀ «S11 co_dang_ky_kinh_doanh» VÀ «P6 dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou» (khái niệm mở, người dùng tự quyết)) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |

## 2. Giả định của bản dịch

| Mã | Giả định | Quyết định |
|---|---|---|
| A:1 | Ngày hiệu lực 2020-01-01 không có trong đoạn chữ được cung cấp; giá trị này lấy theo hiệu lực chung đã biết của Luật 44/2019/QH14, người duyệt cần đối chiếu lại. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:2 | Tiêu đề «Quản lý kinh doanh rượu» không cho biết tính chất cấm, bắt buộc hay cho phép, nên không áp dụng một tính chất chung nào từ tiêu đề cho các khoản. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:3 | Các khoản 1, 2, 4 («Điều kiện cấp phép ... bao gồm:») được biểu diễn là permission: chủ thể được cấp phép khi đáp ứng ĐỦ MỌI điểm (and); chiều ngược lại (thiếu một điểm thì không được cấp phép) không được mã hóa thành norm riêng. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:4 | Khoản 3 không nhắc tới giấy phép; nó được biểu diễn là permission cho chính hoạt động sản xuất thủ công để bán cho cơ sở chế biến lại khi đủ các điểm a và b, không phải là quyền được cấp phép. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:5 | Điểm a khoản 3 gồm hai yêu cầu nối bằng «và» (có hợp đồng mua bán; có đăng ký với UBND cấp xã), nên được tách thành hai atom S9 và S10 và cả hai đều bắt buộc. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:6 | Điểm c khoản 1 được tách thành hai tham số P3 (an toàn thực phẩm) và P4 (bảo vệ môi trường); P3 được dùng lại cho điểm b khoản 2 và điểm b khoản 3 vì đó là cùng một khái niệm, dù «source» của P3 ghi điểm c khoản 1. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:7 | S1 (độ cồn từ 5,5 độ trở lên) xuất hiện ở các khoản 1 đến 4 và được dùng chung một atom, «source» ghi khoản 1. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:8 | Ngoại lệ ở khoản 2 («trừ trường hợp quy định tại khoản 3 Điều này») được hiểu là trường hợp hộ gia đình, cá nhân sản xuất rượu thủ công để bán cho cơ sở có giấy phép chế biến lại; trường hợp này loại khỏi phạm vi norm 15.2 chứ không phải là một quyền. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:9 | Enum S6 chỉ liệt kê các loại chủ thể có tên trong Điều 15; nó không đầy đủ cho mọi chủ thể có thể có. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:10 | Các cụm «được thành lập theo quy định của pháp luật» (điểm a khoản 1, điểm a khoản 2), «theo quy định của pháp luật» về an toàn thực phẩm và môi trường (điểm c khoản 1, điểm b khoản 2, điểm b khoản 3) và «Đăng ký kinh doanh theo quy định của pháp luật» (điểm a khoản 4) dẫn chiếu tới văn bản pháp luật khác, nên không ghi vào «references»; các điều kiện phụ thuộc văn bản khác được để là tham số P1, P3, P4. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:11 | S11 (có đăng ký kinh doanh) được xem là một sự kiện kiểm tra được và đặt trong «situation»; phần «theo quy định của pháp luật» của nó không được mã hóa. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:12 | «đáp ứng quy mô dự kiến sản xuất» (P2) và «trình độ, chuyên môn phù hợp» (P5) là khái niệm mở, nên được để là tham số và không tự quyết giá trị. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:13 | «Đáp ứng điều kiện theo từng loại hình mua bán rượu» (điểm b khoản 4) không được Điều 15 định nghĩa, có thể do Chính phủ quy định theo khoản 5, nên được để là tham số P6. | [x] ☐ Chấp nhận<br>☐ Bác |

## 3. Khoản để ngoài (`not_encoded`)

| Mã | Khoản | Lý do của bản dịch | Quyết định |
|---|---|---|---|
| X:1 | Điều 15 khoản 5 | Khoản này giao Chính phủ quy định chi tiết Điều 15 và quy định việc quản lý kinh doanh rượu có độ cồn dưới 5,5 độ; trong văn bản này không có quy phạm cấm, bắt buộc hay cho phép nào có điều kiện cụ thể. | [x] ☐ Đồng ý để ngoài<br>☐ Không đồng ý |

---

<a id="duyet-ban-dich-dieu-15-lan-2"></a>

# Phiếu duyệt bản dịch: Điều 15 (44/2019/QH14)

Đánh dấu **đúng một** ô ở mỗi hàng bằng cách đổi `☐` thành `☒`. Đọc từng norm với chữ của luật (cột «Trích dẫn» và văn bản gốc). Bác một norm thì phải ghi lý do; norm đó sẽ được ghi là «không mã hóa» kèm lý do của bạn.
Bác một giả định, hoặc không đồng ý để một khoản ngoài phạm vi, thì bản dịch **không** được đưa vào thư viện: phải dịch lại.

Bản dịch: `eval/translate/article15.glossary.llm.json`

sha256 bản dịch: 15600a813f61ac8d4d39d62f1ce5e34c5b6394afe044e76d0b80f12c6eee5709

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: 2d192705747a96340ccb68db20fd11537d1aef5741b16654aa8028f8309a5bfe

## 0. Thuật ngữ bản dịch dùng (chỉ để đọc; duyệt ở phiếu bảng thuật ngữ, trước phiếu này)

- act cap_phep_san_xuat_ruou_cong_nghiep [approved]: cấp giấy phép sản xuất rượu công nghiệp (nguồn: Điều 15 khoản 1)
- act cap_phep_san_xuat_ruou_thu_cong [approved]: cấp giấy phép sản xuất rượu thủ công nhằm mục đích kinh doanh (nguồn: Điều 15 khoản 2)
- act san_xuat_ruou_thu_cong [approved]: sản xuất rượu thủ công (bản thân hành vi sản xuất, không phải việc cấp phép) (nguồn: Điều 15 khoản 3)
- act cap_phep_mua_ban_ruou [approved]: cấp giấy phép mua bán rượu (mua bán hẹp hơn kinh_doanh_ruou_bia, vốn gồm cả sản xuất) (nguồn: Điều 15 khoản 4)
- atom do_con_nguong_5_5 [approved]: độ cồn của rượu so với ngưỡng 5,5 độ (nguồn: Điều 15 khoản 1; Điều 15 khoản 5)
- atom chu_the_la_doanh_nghiep_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm a)
- atom day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien [approved]: có dây chuyền máy móc, thiết bị công nghiệp, quy trình công nghệ sản xuất rượu «đáp ứng quy mô dự kiến sản xuất» (khái niệm mở, luật không định lượng) (nguồn: Điều 15 khoản 1 điểm b)
- atom bao_dam_dieu_kien_an_toan_thuc_pham [approved]: bảo đảm điều kiện về an toàn thực phẩm theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm c; Điều 15 khoản 2 điểm b; Điều 15 khoản 3 điểm b)
- atom bao_dam_dieu_kien_bao_ve_moi_truong [approved]: bảo đảm điều kiện về bảo vệ môi trường theo quy định của pháp luật (nguồn: Điều 15 khoản 1 điểm c)
- atom nhan_vien_ky_thuat_trinh_do_phu_hop [approved]: có nhân viên kỹ thuật có trình độ, chuyên môn «phù hợp» với ngành, nghề sản xuất rượu (khái niệm mở) (nguồn: Điều 15 khoản 1 điểm d)
- atom muc_dich_kinh_doanh [approved]: việc sản xuất rượu nhằm mục đích kinh doanh (nguồn: Điều 15 khoản 2)
- atom chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap [approved]: chủ thể là doanh nghiệp, hợp tác xã, liên hiệp hợp tác xã hoặc hộ kinh doanh được thành lập theo quy định của pháp luật (nguồn: Điều 15 khoản 2 điểm a)
- atom chu_the_la_ho_gia_dinh_ca_nhan [approved]: chủ thể sản xuất là hộ gia đình hoặc cá nhân (khác hộ kinh doanh) (nguồn: Điều 15 khoản 3)
- atom ban_cho_co_so_co_giay_phep_de_che_bien_lai [approved]: rượu sản xuất ra được bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại (nguồn: Điều 15 khoản 3)
- atom co_hop_dong_mua_ban_voi_co_so_co_giay_phep [approved]: có hợp đồng mua bán với cơ sở có giấy phép sản xuất rượu (nguồn: Điều 15 khoản 3 điểm a)
- atom co_dang_ky_voi_ubnd_cap_xa [approved]: có đăng ký với Ủy ban nhân dân cấp xã nơi có cơ sở sản xuất (nguồn: Điều 15 khoản 3 điểm a)
- atom co_dang_ky_kinh_doanh [approved]: đã đăng ký kinh doanh theo quy định của pháp luật (đăng ký kinh doanh chung, khác co_giay_phep_hoac_dang_ky_kinh_doanh_ruou) (nguồn: Điều 15 khoản 4 điểm a)
- atom dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou [approved]: đáp ứng điều kiện theo từng loại hình mua bán rượu (nội dung điều kiện do văn bản khác quy định) (nguồn: Điều 15 khoản 4 điểm b)

Một id dùng ở nhiều điều là **một** khái niệm. Nếu norm dưới đây dùng id theo nghĩa khác giải thích ở trên, hãy bác norm đó và ghi lý do.

Người duyệt: Vũ Đức Phong   

Ngày duyệt (YYYY-MM-DD): 2026-11-25

## 1. Norm

| Mã | Nguồn | Trích dẫn | Tính chất | Hành vi | Áp dụng khi | Ngoại lệ | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|---|---|
| N:15.1 | Điều 15 khoản 1 | «Điều kiện cấp phép sản xuất rượu công nghiệp có độ cồn từ 5,5 độ trở lên bao gồm» | cấm | `cap_phep_san_xuat_ruou_cong_nghiep` | («do_con_nguong_5_5 = từ 5,5 độ trở lên» VÀ KHÔNG ((«chu_the_la_doanh_nghiep_thanh_lap_hop_phap» VÀ «day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien» (khái niệm mở, người dùng tự quyết) VÀ «bao_dam_dieu_kien_an_toan_thuc_pham» VÀ «bao_dam_dieu_kien_bao_ve_moi_truong» VÀ «nhan_vien_ky_thuat_trinh_do_phu_hop» (khái niệm mở, người dùng tự quyết)))) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:15.2 | Điều 15 khoản 2 | «Điều kiện cấp phép sản xuất rượu thủ công có độ cồn từ 5,5 độ trở lên nhằm mục đích kinh doanh, trừ trường hợp quy định tại khoản 3 Điều này, bao gồm» | cấm | `cap_phep_san_xuat_ruou_thu_cong` | («do_con_nguong_5_5 = từ 5,5 độ trở lên» VÀ «muc_dich_kinh_doanh» VÀ KHÔNG ((«chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap» VÀ «bao_dam_dieu_kien_an_toan_thuc_pham»))) | («chu_the_la_ho_gia_dinh_ca_nhan» VÀ «ban_cho_co_so_co_giay_phep_de_che_bien_lai») | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:15.3 | Điều 15 khoản 3 | «Điều kiện đối với hộ gia đình, cá nhân sản xuất rượu thủ công có độ cồn từ 5,5 độ trở lên bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại bao gồm» | cấm | `san_xuat_ruou_thu_cong` | («chu_the_la_ho_gia_dinh_ca_nhan» VÀ «do_con_nguong_5_5 = từ 5,5 độ trở lên» VÀ «ban_cho_co_so_co_giay_phep_de_che_bien_lai» VÀ KHÔNG ((«co_hop_dong_mua_ban_voi_co_so_co_giay_phep» VÀ «co_dang_ky_voi_ubnd_cap_xa» VÀ «bao_dam_dieu_kien_an_toan_thuc_pham»))) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:15.4 | Điều 15 khoản 4 | «Điều kiện cấp phép mua bán rượu có độ cồn từ 5,5 độ trở lên bao gồm» | cấm | `cap_phep_mua_ban_ruou` | («do_con_nguong_5_5 = từ 5,5 độ trở lên» VÀ KHÔNG ((«co_dang_ky_kinh_doanh» VÀ «dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou»))) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |

## 2. Giả định của bản dịch

| Mã | Giả định | Quyết định |
|---|---|---|
| A:1 | Ngày hiệu lực 2020-01-01 không có trong đoạn văn được cung cấp; giá trị này lấy từ kiến thức bên ngoài và người duyệt cần kiểm tra lại. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:2 | Tiêu đề «Quản lý kinh doanh rượu» không cho biết tính chất cấm, bắt buộc hay được phép, nên không áp dụng tính chất nào từ tiêu đề cho các khoản (quy tắc 7). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:3 | Quy tắc 11: mỗi danh sách «Điều kiện ... bao gồm» ở khoản 1, 2, 3, 4 được đọc là điều kiện cần. Hành vi tương ứng bị cấm khi không đủ mọi điểm. Không mã hóa chiều ngược lại («đủ mọi điểm thì được cấp phép»), vì khoản 5 giao Chính phủ quy định chi tiết nên danh sách có thể chưa phải điều kiện đủ. | ☐ Chấp nhận<br>[x] ☐ Bác |đủ mọi điều kiện thì được cấp phép
| A:4 | Ở khoản 1, 2 và 4, hành vi bị điều chỉnh là việc cấp giấy phép (do cơ quan có thẩm quyền thực hiện), không phải bản thân việc sản xuất hay mua bán; luật không nêu cơ quan cấp phép. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:5 | Ở khoản 3, vì luật không nói tới giấy phép, hành vi bị điều chỉnh là chính việc sản xuất rượu thủ công của hộ gia đình, cá nhân để bán cho cơ sở có giấy phép chế biến lại. | ☐ Chấp nhận<br>[x] ☐ Bác |ở ý b có nhắc đến việc "đăng ký với Ủy ban nhân dân cấp xã nơi có cơ sở sản xuất", "đăng ký" tương đương với giấy phép
| A:6 | Atom do_con của bảng có ngưỡng 15 độ, không dùng được cho ngưỡng 5,5 độ của Điều 15. Vì vậy đề xuất atom mới do_con_nguong_5_5 thay vì sửa do_con (quy tắc 14). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:7 | Không dùng kinh_doanh_ruou_bia cho «mua bán rượu» ở khoản 4, vì kinh doanh rộng hơn (gồm cả sản xuất), nên đề xuất act mới cap_phep_mua_ban_ruou. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:8 | Không dùng co_giay_phep_hoac_dang_ky_kinh_doanh_ruou cho khoản 4 điểm a, vì điểm a là đăng ký kinh doanh chung, không phải giấy phép hay đăng ký riêng cho kinh doanh rượu; đề xuất co_dang_ky_kinh_doanh. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:9 | Điều 15 chỉ nói về rượu, không nói về bia. Tên các act mới đã giới hạn ở rượu, nên không thêm điều kiện loai_do_uong. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:10 | Khoản 1 điểm c tách thành hai atom (an toàn thực phẩm; bảo vệ môi trường). Atom an toàn thực phẩm dùng chung cho khoản 1 điểm c, khoản 2 điểm b và khoản 3 điểm b vì chữ giống nhau. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:11 | Khoản 1 điểm b («đáp ứng quy mô dự kiến sản xuất») và điểm d («phù hợp») được coi là khái niệm mở và mã hóa thành tham số; mỗi điểm là một tham số bao trọn điểm đó. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:12 | Khoản 3 điểm a tách thành hai atom (hợp đồng mua bán; đăng ký với UBND cấp xã) vì chữ «và» đòi cả hai. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:13 | Ngoại lệ của khoản 2 («trừ trường hợp quy định tại khoản 3 Điều này») được biểu diễn bằng phạm vi của khoản 3: chủ thể là hộ gia đình, cá nhân và bán cho cơ sở có giấy phép để chế biến lại. Hộ kinh doanh (khoản 2 điểm a) được coi là khác hộ gia đình (khoản 3). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:14 | Các dẫn chiếu ra văn bản khác không ghi vào «references»: «theo quy định của pháp luật» (khoản 1 điểm a, c; khoản 2 điểm a, b; khoản 3 điểm b; khoản 4 điểm a), «theo từng loại hình mua bán rượu» ở khoản 4 điểm b (nội dung do văn bản khác quy định) và «Chính phủ quy định» ở khoản 5. | [x] ☐ Chấp nhận<br>☐ Bác |

## 3. Khoản để ngoài (`not_encoded`)

| Mã | Khoản | Lý do của bản dịch | Quyết định |
|---|---|---|---|
| X:1 | Điều 15 khoản 5 | Khoản 5 giao Chính phủ quy định chi tiết Điều 15 và việc quản lý kinh doanh rượu dưới 5,5 độ. Nó không đặt ra lệnh cấm, nghĩa vụ hay quyền nào có thể mã hóa từ chữ của luật; chỉ dùng làm nguồn cho nhãn «dưới 5,5 độ». | [x] ☐ Đồng ý để ngoài<br>☐ Không đồng ý |

---

<a id="duyet-ban-dich-dieu-19"></a>

# Phiếu duyệt bản dịch: Điều 19 (44/2019/QH14)

Đánh dấu **đúng một** ô ở mỗi hàng bằng cách đổi `☐` thành `☒`. Đọc từng norm với chữ của luật (cột «Trích dẫn» và văn bản gốc). Bác một norm thì phải ghi lý do; norm đó sẽ được ghi là «không mã hóa» kèm lý do của bạn.
Bác một giả định, hoặc không đồng ý để một khoản ngoài phạm vi, thì bản dịch **không** được đưa vào thư viện: phải dịch lại.

Bản dịch: `eval/translate/article19.llm.json`

sha256 bản dịch: 043f2377c73c490ce9c31a4ae11877d6d02039c8acc85ddd10dcacbe1bbb42f3

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-20

## 1. Norm

| Mã | Nguồn | Trích dẫn | Tính chất | Hành vi | Áp dụng khi | Ngoại lệ | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|---|---|
| N:19.1 | Điều 19 khoản 1 | «Cơ sở y tế» | cấm | `ban_ruou_bia` | «S1 Địa điểm là cơ sở y tế» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:19.2 | Điều 19 khoản 2 | «Cơ sở giáo dục» | cấm | `ban_ruou_bia` | «S2 Địa điểm là cơ sở giáo dục» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:19.3 | Điều 19 khoản 3 | «Cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí dành cho người chưa đủ 18 tuổi» | cấm | `ban_ruou_bia` | («S3 Địa điểm là cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí» VÀ «P1 Cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí là nơi dành cho người chưa đủ 18 tuổi» (khái niệm mở, người dùng tự quyết)) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:19.4 | Điều 19 khoản 4 | «Cơ sở cai nghiện, cơ sở giáo dục bắt buộc, trường giáo dưỡng, cơ sở giam giữ phạm nhân và cơ sở giam giữ khác» | cấm | `ban_ruou_bia` | («S4 Địa điểm là cơ sở cai nghiện» HOẶC «S5 Địa điểm là cơ sở giáo dục bắt buộc» HOẶC «S6 Địa điểm là trường giáo dưỡng» HOẶC «S7 Địa điểm là cơ sở giam giữ phạm nhân» HOẶC «S8 Địa điểm là cơ sở giam giữ khác») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:19.5 | Điều 19 khoản 5 | «Cơ sở bảo trợ xã hội» | cấm | `ban_ruou_bia` | «S9 Địa điểm là cơ sở bảo trợ xã hội» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:19.6 | Điều 19 khoản 6 | «Nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập, trừ địa điểm được phép kinh doanh rượu, bia» | cấm | `ban_ruou_bia` | («S10 Địa điểm là nơi làm việc của cơ quan nhà nước» HOẶC «S11 Địa điểm là nơi làm việc của tổ chức chính trị» HOẶC «S12 Địa điểm là nơi làm việc của tổ chức chính trị - xã hội» HOẶC «S13 Địa điểm là nơi làm việc của tổ chức chính trị xã hội - nghề nghiệp» HOẶC «S14 Địa điểm là nơi làm việc của đơn vị sự nghiệp công lập») | «S15 Địa điểm là địa điểm được phép kinh doanh rượu, bia» | [x] ☐ Chấp nhận<br>☐ Bác |  |

## 2. Giả định của bản dịch

| Mã | Giả định | Quyết định |
|---|---|---|
| A:1 | Tiêu đề Điều 19 («Địa điểm không bán rượu, bia») được áp dụng cho cả 6 khoản: mỗi khoản là một lệnh cấm (prohibition) đối với hành vi bán rượu, bia tại địa điểm nêu; act dùng chung là ban_ruou_bia. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:2 | Ngày hiệu lực 2020-01-01 không có trong đoạn văn bản được cung cấp; đây là thông tin ngoài văn bản, cần người đối chiếu xác nhận. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:3 | Mỗi khoản được mã hóa thành một norm, các loại địa điểm liệt kê trong cùng khoản được nối bằng «or» (không tách thành nhiều norm bằng «nhánh»). | [x] ☐ Chấp nhận<br>☐ Bác |
| A:4 | Khoản 3: «dành cho người chưa đủ 18 tuổi» là khái niệm mở nên đặt thành tham số P1, không tự quyết giá trị; đọc cụm này bổ nghĩa cho cả bốn loại (chăm sóc, nuôi dưỡng, vui chơi, giải trí), nên điều kiện là S3 và P1. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:5 | Khoản 4: «cơ sở giam giữ phạm nhân» và «cơ sở giam giữ khác» được tách thành hai atom riêng (S7, S8); «cơ sở giáo dục bắt buộc» được hiểu là một loại cơ sở duy nhất. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:6 | Khoản 6: «trừ địa điểm được phép kinh doanh rượu, bia» là ngoại lệ (exceptions), không phải quyền được phép; việc một địa điểm được phép kinh doanh do quy định khác xác định nên được mã hóa là atom tình huống S15 và không suy ra giá trị. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:7 | Khoản 6: ngoại lệ S15 được áp dụng cho toàn bộ danh sách nơi làm việc trong khoản (cơ quan nhà nước, các tổ chức chính trị, đơn vị sự nghiệp công lập), không chỉ cho mục cuối. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:8 | Chỉ mã hóa hành vi «bán» theo tiêu đề điều; không mở rộng sang các hành vi khác như uống hay mang vào. | [x] ☐ Chấp nhận<br>☐ Bác |

## 3. Khoản để ngoài (`not_encoded`)

| Mã | Khoản | Lý do của bản dịch | Quyết định |
|---|---|---|---|
| — | (không có) | | |

---

<a id="duyet-ban-dich-dieu-32"></a>

# Phiếu duyệt bản dịch: Điều 32 (44/2019/QH14)

Đánh dấu **đúng một** ô ở mỗi hàng bằng cách đổi `☐` thành `☒`. Đọc từng norm với chữ của luật (cột «Trích dẫn» và văn bản gốc). Bác một norm thì phải ghi lý do; norm đó sẽ được ghi là «không mã hóa» kèm lý do của bạn.
Bác một giả định, hoặc không đồng ý để một khoản ngoài phạm vi, thì bản dịch **không** được đưa vào thư viện: phải dịch lại.

Bản dịch: `eval/translate/article32.glossary.llm.json`

sha256 bản dịch: 8ddb67a23ab64dec2398dcf57595c269efc234a335cc8436b44f8ad574d8e736

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: c4d8dcbea47080c86e97ba4e42219d80e0f68f6102ac61fcec9eb85796a06758

## 0. Thuật ngữ bản dịch dùng (chỉ để đọc; duyệt ở phiếu bảng thuật ngữ, trước phiếu này)

- act cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan [approved]: cơ sở kinh doanh cung cấp thông tin đầy đủ, chính xác về hoạt động kinh doanh của mình cho cơ quan có thẩm quyền (khác cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia và cung_cap_ruou_bia) (nguồn: Điều 32 khoản 2)
- act su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia [approved]: sử dụng lao động trực tiếp tham gia vào việc kinh doanh, quảng cáo rượu, bia (rộng hơn su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia vì gồm cả quảng cáo) (nguồn: Điều 32 khoản 3)
- act thu_hoi_xu_ly_ruou_bia [approved]: thu hồi và xử lý rượu, bia (nguồn: Điều 32 khoản 4)
- act niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18 [approved]: niêm yết thông báo không bán rượu, bia cho người chưa đủ 18 tuổi (nguồn: Điều 32 khoản 5 nhánh (i))
- act yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi [approved]: người bán yêu cầu người mua rượu, bia xuất trình giấy tờ chứng minh độ tuổi (nguồn: Điều 32 khoản 5 nhánh (ii))
- act nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien [approved]: nhắc nhở và có hình thức thông tin phù hợp đối với khách hàng về việc không điều khiển phương tiện giao thông (nguồn: Điều 32 khoản 6 nhánh (i))
- act ho_tro_khach_hang_su_dung_phuong_tien_cong_cong [approved]: hỗ trợ khách hàng thuê, sử dụng phương tiện giao thông công cộng (nguồn: Điều 32 khoản 6 nhánh (ii))
- act mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho [approved]: mở mới điểm bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 7)
- atom tuoi_nguoi_lao_dong [approved]: tuổi của người lao động được sử dụng (nguồn: Điều 5 khoản 4)
  - nhãn «từ đủ 18 tuổi trở lên» không có khoản nào nêu; nguồn ghi trong Lean là «Điều 5 khoản 4». Ghi chú: nhãn bù để miền đầy đủ; không khoản nào nêu trực tiếp
- atom ruou_bia_khong_bao_dam_chat_luong [approved]: rượu, bia không bảo đảm chất lượng (nguồn: Điều 5 khoản 12 nhánh (i))
- atom co_yeu_cau_cua_co_quan_co_tham_quyen [approved]: cơ quan có thẩm quyền đã yêu cầu cơ sở cung cấp thông tin về hoạt động kinh doanh (nguồn: Điều 32 khoản 2)
- atom ruou_bia_khong_bao_dam_an_toan_thuc_pham [approved]: rượu, bia không bảo đảm an toàn thực phẩm (khác ruou_bia_khong_bao_dam_chat_luong) (nguồn: Điều 32 khoản 4)
- atom ruou_bia_do_co_so_minh_san_xuat_mua_ban [approved]: rượu, bia do chính cơ sở sản xuất hoặc mua bán (nguồn: Điều 32 khoản 4)
- atom co_so_ban_ruou_bia [approved]: chủ thể là cơ sở bán rượu, bia (nguồn: Điều 32 khoản 5 nhánh (i))
- atom nghi_ngo_ve_do_tuoi_nguoi_mua [approved]: người bán nghi ngờ về độ tuổi của người mua rượu, bia (nguồn: Điều 32 khoản 5 nhánh (ii))
- atom co_so_ban_ruou_bia_tieu_dung_tai_cho [approved]: chủ thể là cơ sở bán rượu, bia để tiêu dùng tại chỗ (nguồn: Điều 32 khoản 6)
- atom khach_hang_da_uong_ruou_bia [approved]: khách hàng đã uống rượu, bia (thời điểm «sau khi uống rượu, bia») (nguồn: Điều 32 khoản 6 nhánh (ii))
- atom mo_moi_ke_tu_ngay_luat_co_hieu_luc [approved]: việc mở mới điểm bán diễn ra kể từ ngày Luật này có hiệu lực (nguồn: Điều 32 khoản 7)
- atom trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te [approved]: điểm bán nằm trong bán kính 100 m tính từ khuôn viên của cơ sở y tế (khác dia_diem_co_so_y_te là địa điểm chính là cơ sở y tế) (nguồn: Điều 32 khoản 7)
- atom trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong [approved]: điểm bán nằm trong bán kính 100 m tính từ khuôn viên của nhà trẻ, trường mẫu giáo, trường mầm non hoặc cơ sở giáo dục phổ thông (hẹp hơn dia_diem_co_so_giao_duc và đo theo khoảng cách) (nguồn: Điều 32 khoản 7)

Một id dùng ở nhiều điều là **một** khái niệm. Nếu norm dưới đây dùng id theo nghĩa khác giải thích ở trên, hãy bác norm đó và ghi lý do.

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-23

## 1. Norm

| Mã | Nguồn | Trích dẫn | Tính chất | Hành vi | Áp dụng khi | Ngoại lệ | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|---|---|
| N:32.2 | Điều 32 khoản 2 | «Cung cấp thông tin đầy đủ, chính xác về hoạt động kinh doanh của cơ sở theo yêu cầu của cơ quan có thẩm quyền» | bắt buộc | `cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan` | «co_yeu_cau_cua_co_quan_co_tham_quyen» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.3 | Điều 32 khoản 3 | «Không sử dụng lao động là người chưa đủ 18 tuổi trực tiếp tham gia vào việc kinh doanh, quảng cáo rượu, bia» | cấm | `su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia` | «tuoi_nguoi_lao_dong = chưa đủ 18 tuổi» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.4 | Điều 32 khoản 4 | «Thu hồi và xử lý rượu, bia không bảo đảm chất lượng, an toàn thực phẩm do cơ sở mình sản xuất, mua bán» | bắt buộc | `thu_hoi_xu_ly_ruou_bia` | («ruou_bia_do_co_so_minh_san_xuat_mua_ban» VÀ («ruou_bia_khong_bao_dam_chat_luong» HOẶC «ruou_bia_khong_bao_dam_an_toan_thuc_pham»)) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.5.i | Điều 32 khoản 5 nhánh (i) | «Cơ sở bán rượu, bia phải niêm yết thông báo không bán rượu, bia cho người chưa đủ 18 tuổi» | bắt buộc | `niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18` | «co_so_ban_ruou_bia» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.5.ii | Điều 32 khoản 5 nhánh (ii) | «Trường hợp nghi ngờ về độ tuổi của người mua rượu, bia thì người bán có quyền yêu cầu người mua xuất trình giấy tờ chứng minh» | được phép | `yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi` | «nghi_ngo_ve_do_tuoi_nguoi_mua» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.6.i | Điều 32 khoản 6 nhánh (i) | «nhắc nhở và có hình thức thông tin phù hợp đối với khách hàng về việc không điều khiển phương tiện giao thông» | bắt buộc | `nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien` | «co_so_ban_ruou_bia_tieu_dung_tai_cho» | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.6.ii | Điều 32 khoản 6 nhánh (ii) | «hỗ trợ khách hàng thuê, sử dụng phương tiện giao thông công cộng sau khi uống rượu, bia» | bắt buộc | `ho_tro_khach_hang_su_dung_phuong_tien_cong_cong` | («co_so_ban_ruou_bia_tieu_dung_tai_cho» VÀ «khach_hang_da_uong_ruou_bia») | — | [x] ☐ Chấp nhận<br>☐ Bác |  |
| N:32.7 | Điều 32 khoản 7 | «không được mở mới điểm bán rượu, bia để tiêu dùng tại chỗ trong bán kính 100 m tính từ khuôn viên của cơ sở y tế, nhà trẻ, trường mẫu giáo, trường mầm non, cơ sở giáo dục phổ thông» | cấm | `mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho` | («mo_moi_ke_tu_ngay_luat_co_hieu_luc» VÀ («trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te» HOẶC «trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong»)) | — | [x] ☐ Chấp nhận<br>☐ Bác |  |

## 2. Giả định của bản dịch

| Mã | Giả định | Quyết định |
|---|---|---|
| A:1 | Ngày hiệu lực 2020-01-01 không có trong đoạn chữ được cung cấp; giá trị này lấy theo điều khoản thi hành của Luật 44/2019/QH14 và cần đối chiếu lại. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:2 | Theo quy tắc 7, tiêu đề «Trách nhiệm của cơ sở kinh doanh rượu, bia» làm các khoản mang tính nghĩa vụ (obligation); riêng khoản 3 («Không sử dụng») và khoản 7 («không được mở mới») mã hóa là prohibition, còn câu «có quyền» ở khoản 5 mã hóa là permission. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:3 | Chủ thể của các khoản 2, 3, 4 là cơ sở kinh doanh rượu, bia (theo tiêu đề điều), nên điều kiện không có atom chủ thể; khoản 5 và khoản 6 tự thu hẹp chủ thể nên dùng atom co_so_ban_ruou_bia và co_so_ban_ruou_bia_tieu_dung_tai_cho. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:4 | Khoản 5 và khoản 6 mỗi khoản có hai norm (không phải lệnh cấm), nhưng vẫn tách thành «nhánh (i)», «nhánh (ii)» để source chỉ đúng đơn vị được mã hóa. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:5 | Khoản 3: act su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia của bảng không gồm «quảng cáo», nên đề xuất act mới; tuổi dùng atom có sẵn tuoi_nguoi_lao_dong với nhãn «chưa đủ 18 tuổi». | [x] ☐ Chấp nhận<br>☐ Bác |
| A:6 | Khoản 4: «không bảo đảm chất lượng, an toàn thực phẩm» được đọc là thiếu một trong hai (or); phần «chất lượng» dùng atom có sẵn ruou_bia_khong_bao_dam_chat_luong, phần an toàn thực phẩm là atom mới. Cụm «theo quy định của pháp luật về an toàn thực phẩm» dẫn chiếu văn bản khác, nên không ghi vào references. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:7 | Khoản 5 nhánh (ii): «nghi ngờ» được coi là một tình huống thực tế về nhận thức của người bán (situation), không phải khái niệm mở cần tham số; người duyệt có thể đổi sang parameter. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:8 | Khoản 6 nhánh (i): chữ «phù hợp» là chuẩn mở về cách thực hiện nghĩa vụ chứ không phải điều kiện để nghĩa vụ áp dụng, nên không đưa vào condition và không tự quyết; nó vẫn nằm trong gloss của act. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:9 | Khoản 6: cụm «sau khi uống rượu, bia» chỉ được gắn vào nghĩa vụ hỗ trợ dùng phương tiện công cộng (nhánh (ii)); nghĩa vụ nhắc nhở ở nhánh (i) áp dụng không có điều kiện đó. Có thể đọc là cụm này gắn cho cả câu. | ☐ Chấp nhận<br>[x] ☐ Bác | cụm «sau khi uống rượu, bia» áp dụng cho cả 2 nhánh  
| A:10 | Khoản 7: «Kể từ ngày Luật này có hiệu lực» được hiểu là chỉ cấm việc mở mới sau ngày hiệu lực; điểm bán đã mở trước đó không bị điều này điều chỉnh. «Luật này» là cả văn bản, không phải một đơn vị điều khoản, nên không ghi vào references. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:11 | Khoản 7: không dùng dia_diem_co_so_y_te và dia_diem_co_so_giao_duc vì hai atom đó nói địa điểm chính là cơ sở, còn khoản này nói khoảng cách 100 m tính từ khuôn viên; ngoài ra danh sách cơ sở giáo dục ở đây (nhà trẻ, mẫu giáo, mầm non, phổ thông) hẹp hơn «cơ sở giáo dục». Vì vậy đề xuất atom mới theo quy tắc 14. | [x] ☐ Chấp nhận<br>☐ Bác |
| A:12 | Không khoản nào của Điều 32 dẫn chiếu tới một điều khoản khác trong cùng Luật, nên mọi references đều rỗng. | [x] ☐ Chấp nhận<br>☐ Bác |

## 3. Khoản để ngoài (`not_encoded`)

| Mã | Khoản | Lý do của bản dịch | Quyết định |
|---|---|---|---|
| X:1 | Điều 32 khoản 1 | Câu đầu chỉ dẫn chiếu tới các văn bản pháp luật khác (điều kiện kinh doanh, quảng cáo, khuyến mại, tài trợ, an toàn thực phẩm, chất lượng, tiêu chuẩn, quy chuẩn, ghi nhãn) nên không có nội dung để mã hóa trong điều này. Câu sau («phải bảo đảm chính xác, khoa học») dùng chuẩn mở «khoa học», không trùng nghĩa với atom thong_tin_khong_chinh_xac_sai_su_that, và bảng không có act «cung cấp thông tin về sản phẩm» (cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia chỉ nói về ảnh hưởng sức khỏe). Để người duyệt quyết định cách đọc, không đoán. | [x] ☐ Đồng ý để ngoài<br>☐ Không đồng ý |

---

<a id="duyet-bang-thuat-ngu-44-2019-QH14"></a>

# Phiếu duyệt bảng thuật ngữ: 44/2019/QH14

Mỗi hàng là một act (hành vi) hoặc một atom (khái niệm dùng trong điều kiện). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`. Đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: giải thích đúng nghĩa của luật, các nguồn đúng, và (với atom có nhãn) các nhãn tách nhau và đủ. Một id dùng ở nhiều điều sẽ là **một** khái niệm: chỉ chấp nhận nếu mọi điều nêu ở «Nguồn» đều nói cùng một thứ.
- **Bác**: sai nghĩa, gộp hai khái niệm khác nhau, hoặc nhãn sai. Phải ghi lý do. Mục bị bác không được dùng nữa.
- **Để sau**: chưa quyết; mục vẫn chưa duyệt và mọi norm dùng nó vẫn bị chặn.

Duyệt bảng đi **trước** phiếu norm: sau khi áp phiếu này, mọi phiếu norm lập trước đó hết hiệu lực (chúng ghim sha256 của bảng).

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: 65f3dc9f47036fd2315d7e2b094d78c0c061da87a1ef70b93a911aab48aba020

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-20

## 1. Mục chờ duyệt

| Mã | Loại | Giải thích | Giá trị | Nguồn | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| T:act:ban_ruou_bia | act | bán rượu, bia (trao đổi có trả tiền) | — | Điều 5 khoản 3; Điều 19 tiêu đề | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cung_cap_ruou_bia | act | cung cấp rượu, bia (gồm cả cho không, tặng — theo ý kiến người duyệt 2026-11-18, Q3) | — | Điều 5 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:khuyen_mai_ruou_bia | act | khuyến mại rượu, bia trong hoạt động kinh doanh | — | Điều 5 khoản 3; Điều 5 khoản 9 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:dung_ruou_bia_lam_qua_khuyen_mai | act | dùng rượu, bia để khuyến mại dưới mọi hình thức (làm quà, hàng tặng) | — | Điều 5 khoản 9 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:ban_ruou_bia_bang_may_tu_dong | act | bán rượu, bia bằng máy bán hàng tự động | — | Điều 5 khoản 11 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:xui_giuc_ep_buoc_uong_ruou_bia | act | xúi giục, kích động, lôi kéo, ép buộc người khác uống rượu, bia | — | Điều 5 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:uong_ruou_bia | act | uống rượu, bia | — | Điều 5 khoản 2; Điều 5 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia | act | sử dụng người lao động trực tiếp tham gia vào việc sản xuất, mua bán rượu, bia | — | Điều 5 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:dieu_khien_phuong_tien_giao_thong | act | điều khiển phương tiện giao thông (mọi loại) | — | Điều 5 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:quang_cao_ruou_bia | act | quảng cáo rượu, bia | — | Điều 5 khoản 7 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia | act | cung cấp thông tin về ảnh hưởng của rượu, bia đối với sức khỏe (khác cung_cap_ruou_bia là cung cấp đồ uống) | — | Điều 5 khoản 8 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia | act | sử dụng nguyên liệu, phụ gia, chất hỗ trợ chế biến để sản xuất, pha chế rượu, bia | — | Điều 5 khoản 10 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:kinh_doanh_ruou_bia | act | kinh doanh rượu, bia | — | Điều 5 khoản 11 nhánh (i); Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:tang_tru_ruou_bia | act | tàng trữ rượu, bia | — | Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:van_chuyen_ruou_bia | act | vận chuyển rượu, bia | — | Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nhap_lau_ruou_bia | act | nhập lậu rượu, bia (bản thân hành vi đưa hàng vào trái phép) | — | Điều 5 khoản 12 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cap_phep_san_xuat_ruou_cong_nghiep | act | cấp giấy phép sản xuất rượu công nghiệp | — | Điều 15 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cap_phep_san_xuat_ruou_thu_cong | act | cấp giấy phép sản xuất rượu thủ công nhằm mục đích kinh doanh | — | Điều 15 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:san_xuat_ruou_thu_cong | act | sản xuất rượu thủ công (bản thân hành vi sản xuất, không phải việc cấp phép) | — | Điều 15 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cap_phep_mua_ban_ruou | act | cấp giấy phép mua bán rượu (mua bán hẹp hơn kinh_doanh_ruou_bia, vốn gồm cả sản xuất) | — | Điều 15 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:tuoi_nguoi_nhan | tình huống | tuổi của người được bán, cung cấp hoặc khuyến mại rượu, bia | «chưa đủ 18 tuổi» (Điều 5 khoản 3)<br>«từ đủ 18 tuổi trở lên» (KHÔNG có nguồn — ghi chú: không khoản nào nêu; là phần bù của «chưa đủ 18 tuổi» (Điều 5 khoản 3), giả định của người mã hóa) | Điều 5 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:do_con | tình huống | độ cồn của rượu, bia (Điều 2 khoản 4 định nghĩa độ cồn) | «dưới 15 độ» (KHÔNG có nguồn — ghi chú: phần bù của «từ 15 độ trở lên» (Điều 5 khoản 9); Điều 11 có tiêu đề «có độ cồn dưới 15 độ». Chưa tách ngưỡng 5,5 độ của Điều 12, 13, 15)<br>«từ 15 độ trở lên» (Điều 5 khoản 9) | Điều 2 khoản 4; Điều 5 khoản 9 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_co_so_y_te | tình huống | địa điểm là cơ sở y tế | đúng / sai | Điều 19 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_co_so_giao_duc | tình huống | địa điểm là cơ sở giáo dục | đúng / sai | Điều 19 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_cham_soc_vui_choi | tình huống | địa điểm là cơ sở hoặc khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí | đúng / sai | Điều 19 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_cai_nghien_giam_giu | tình huống | địa điểm là cơ sở cai nghiện, cơ sở giáo dục bắt buộc, trường giáo dưỡng, cơ sở giam giữ phạm nhân hoặc cơ sở giam giữ khác | đúng / sai | Điều 19 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_bao_tro_xa_hoi | tình huống | địa điểm là cơ sở bảo trợ xã hội | đúng / sai | Điều 19 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_noi_lam_viec_co_quan | tình huống | địa điểm là nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập | đúng / sai | Điều 19 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_duoc_phep_kinh_doanh | tình huống | địa điểm được phép kinh doanh rượu, bia (ngoại lệ của Điều 19 khoản 6) | đúng / sai | Điều 19 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:danh_cho_nguoi_chua_du_18 | tham số | địa điểm «dành cho» người chưa đủ 18 tuổi (khái niệm mở, luật không định nghĩa) | đúng / sai | Điều 19 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:tuoi_nguoi_uong | tình huống | tuổi của người uống rượu, bia | «chưa đủ 18 tuổi» (Điều 5 khoản 2)<br>«từ đủ 18 tuổi trở lên» (KHÔNG có nguồn — ghi chú: nhãn bù để miền đầy đủ; không khoản nào nêu trực tiếp) | Điều 5 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:tuoi_nguoi_lao_dong | tình huống | tuổi của người lao động được sử dụng | «chưa đủ 18 tuổi» (Điều 5 khoản 4)<br>«từ đủ 18 tuổi trở lên» (KHÔNG có nguồn — ghi chú: nhãn bù để miền đầy đủ; không khoản nào nêu trực tiếp) | Điều 5 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5 | tình huống | người uống là cán bộ, công chức, viên chức, người lao động trong các cơ quan, tổ chức, sĩ quan, hạ sĩ quan, quân nhân chuyên nghiệp, chiến sĩ, người làm việc trong lực lượng vũ trang nhân dân, học sinh hoặc sinh viên | đúng / sai | Điều 5 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ngay_truoc_gio_lam_viec_hoc_tap | tham số | thời điểm uống là «ngay trước» giờ làm việc, học tập của người đó (khái niệm mở, luật không định lượng) | đúng / sai | Điều 5 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_gio_lam_viec_hoc_tap | tình huống | thời điểm uống nằm trong giờ làm việc, học tập của người đó | đúng / sai | Điều 5 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nghi_giua_gio_lam_viec_hoc_tap | tình huống | thời điểm uống là lúc nghỉ giữa giờ làm việc, học tập của người đó | đúng / sai | Điều 5 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_nong_do_con_trong_mau_hoac_hoi_tho | tình huống | trong máu hoặc hơi thở của người điều khiển có nồng độ cồn | đúng / sai | Điều 5 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:loai_do_uong | tình huống | đồ uống là rượu hay bia | «rượu» (Điều 5 khoản 7)<br>«bia» (Điều 5 khoản 12 nhánh (ii)) | Điều 5 khoản 7; Điều 5 khoản 11 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:thong_tin_khong_chinh_xac_sai_su_that | tình huống | thông tin được cung cấp không chính xác, sai sự thật | đúng / sai | Điều 5 khoản 8 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham | tình huống | nguyên liệu, phụ gia, chất hỗ trợ chế biến được sử dụng là loại không được phép dùng trong thực phẩm | đúng / sai | Điều 5 khoản 10 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguyen_lieu_khong_bao_dam_chat_luong | tình huống | nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm được sử dụng không bảo đảm chất lượng | đúng / sai | Điều 5 khoản 10 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguyen_lieu_khong_ro_nguon_goc_xuat_xu | tình huống | nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm được sử dụng không rõ nguồn gốc, xuất xứ | đúng / sai | Điều 5 khoản 10 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_hoac_dang_ky_kinh_doanh_ruou | tình huống | người kinh doanh rượu có giấy phép hoặc đã đăng ký theo hình thức mà loại hình kinh doanh đó phải có | đúng / sai | Điều 5 khoản 11 nhánh (i) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |thiếu một trong hai đã vi phạm |
| T:atom:ruou_bia_gia | tình huống | rượu, bia là hàng giả | đúng / sai | Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_bia_nhap_lau | tình huống | rượu, bia là hàng nhập lậu | đúng / sai | Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_bia_khong_bao_dam_chat_luong | tình huống | rượu, bia không bảo đảm chất lượng | đúng / sai | Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_bia_khong_ro_nguon_goc_xuat_xu | tình huống | rượu, bia không rõ nguồn gốc, xuất xứ | đúng / sai | Điều 5 khoản 12 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:do_con_nguong_5_5 | tình huống | độ cồn của rượu so với ngưỡng 5,5 độ | «dưới 5,5 độ» (Điều 15 khoản 5)<br>«từ 5,5 độ trở lên» (Điều 15 khoản 1) | Điều 15 khoản 1; Điều 15 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:chu_the_la_doanh_nghiep_thanh_lap_hop_phap | tình huống | chủ thể là doanh nghiệp được thành lập theo quy định của pháp luật | đúng / sai | Điều 15 khoản 1 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien | tham số | có dây chuyền máy móc, thiết bị công nghiệp, quy trình công nghệ sản xuất rượu «đáp ứng quy mô dự kiến sản xuất» (khái niệm mở, luật không định lượng) | đúng / sai | Điều 15 khoản 1 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:bao_dam_dieu_kien_an_toan_thuc_pham | tình huống | bảo đảm điều kiện về an toàn thực phẩm theo quy định của pháp luật | đúng / sai | Điều 15 khoản 1 điểm c; Điều 15 khoản 2 điểm b; Điều 15 khoản 3 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:bao_dam_dieu_kien_bao_ve_moi_truong | tình huống | bảo đảm điều kiện về bảo vệ môi trường theo quy định của pháp luật | đúng / sai | Điều 15 khoản 1 điểm c | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nhan_vien_ky_thuat_trinh_do_phu_hop | tham số | có nhân viên kỹ thuật có trình độ, chuyên môn «phù hợp» với ngành, nghề sản xuất rượu (khái niệm mở) | đúng / sai | Điều 15 khoản 1 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:muc_dich_kinh_doanh | tình huống | việc sản xuất rượu nhằm mục đích kinh doanh | đúng / sai | Điều 15 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap | tình huống | chủ thể là doanh nghiệp, hợp tác xã, liên hiệp hợp tác xã hoặc hộ kinh doanh được thành lập theo quy định của pháp luật | đúng / sai | Điều 15 khoản 2 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:chu_the_la_ho_gia_dinh_ca_nhan | tình huống | chủ thể sản xuất là hộ gia đình hoặc cá nhân (khác hộ kinh doanh) | đúng / sai | Điều 15 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ban_cho_co_so_co_giay_phep_de_che_bien_lai | tình huống | rượu sản xuất ra được bán cho cơ sở có giấy phép sản xuất rượu để chế biến lại | đúng / sai | Điều 15 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_hop_dong_mua_ban_voi_co_so_co_giay_phep | tình huống | có hợp đồng mua bán với cơ sở có giấy phép sản xuất rượu | đúng / sai | Điều 15 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_dang_ky_voi_ubnd_cap_xa | tình huống | có đăng ký với Ủy ban nhân dân cấp xã nơi có cơ sở sản xuất | đúng / sai | Điều 15 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_dang_ky_kinh_doanh | tình huống | đã đăng ký kinh doanh theo quy định của pháp luật (đăng ký kinh doanh chung, khác co_giay_phep_hoac_dang_ky_kinh_doanh_ruou) | đúng / sai | Điều 15 khoản 4 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou | tình huống | đáp ứng điều kiện theo từng loại hình mua bán rượu (nội dung điều kiện do văn bản khác quy định) | đúng / sai | Điều 15 khoản 4 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |

## 2. Đã quyết trước đây (chỉ để đọc)

- (không có)

---

<a id="duyet-bang-thuat-ngu-44-2019-QH14-2"></a>

# Phiếu duyệt bảng thuật ngữ: 44/2019/QH14

Mỗi hàng là một act (hành vi) hoặc một atom (khái niệm dùng trong điều kiện). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`. Đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: giải thích đúng nghĩa của luật, các nguồn đúng, và (với atom có nhãn) các nhãn tách nhau và đủ. Một id dùng ở nhiều điều sẽ là **một** khái niệm: chỉ chấp nhận nếu mọi điều nêu ở «Nguồn» đều nói cùng một thứ.
- **Bác**: sai nghĩa, gộp hai khái niệm khác nhau, hoặc nhãn sai. Phải ghi lý do. Mục bị bác không được dùng nữa.
- **Để sau**: chưa quyết; mục vẫn chưa duyệt và mọi norm dùng nó vẫn bị chặn.

Duyệt bảng đi **trước** phiếu norm: sau khi áp phiếu này, mọi phiếu norm lập trước đó hết hiệu lực (chúng ghim sha256 của bảng).

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: 64232e3a838fccaf65f99fa47d6179a65d16a16711da8486a93c262343830f12

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-21

## 1. Mục chờ duyệt

| Mã | Loại | Giải thích | Giá trị | Nguồn | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| T:atom:co_giay_phep_kinh_doanh_ruou | tình huống | người kinh doanh rượu có giấy phép (yêu cầu «có giấy phép» của Điều 5 khoản 11 nhánh (i), xét riêng, không gộp với việc đăng ký) | đúng / sai | Điều 5 khoản 11 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_dang_ky_kinh_doanh_ruou | tình huống | người kinh doanh rượu đã đăng ký (yêu cầu ngược với «không đăng ký» của Điều 5 khoản 11 nhánh (i), xét riêng, không gộp với giấy phép; khác co_dang_ky_kinh_doanh là đăng ký kinh doanh chung) | đúng / sai | Điều 5 khoản 11 nhánh (i) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |trùng với co_dang_ky_kinh_doanh |

## 2. Đã quyết trước đây (chỉ để đọc)

- `act:ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:khuyen_mai_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dung_ruou_bia_lam_qua_khuyen_mai` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:ban_ruou_bia_bang_may_tu_dong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:xui_giuc_ep_buoc_uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dieu_khien_phuong_tien_giao_thong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:quang_cao_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:kinh_doanh_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:tang_tru_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:van_chuyen_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:nhap_lau_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_cong_nghiep` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_mua_ban_ruou` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_y_te` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cham_soc_vui_choi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cai_nghien_giam_giu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_bao_tro_xa_hoi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_noi_lam_viec_co_quan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_duoc_phep_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:danh_cho_nguoi_chua_du_18` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_lao_dong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ngay_truoc_gio_lam_viec_hoc_tap` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:trong_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nghi_giua_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_nong_do_con_trong_mau_hoac_hoi_tho` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:loai_do_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:thong_tin_khong_chinh_xac_sai_su_that` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_hoac_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-20: thiếu một trong hai đã vi phạm
- `atom:ruou_bia_gia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_nhap_lau` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con_nguong_5_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_doanh_nghiep_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_an_toan_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_bao_ve_moi_truong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nhan_vien_ky_thuat_trinh_do_phu_hop` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:muc_dich_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_ho_gia_dinh_ca_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ban_cho_co_so_co_giay_phep_de_che_bien_lai` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_hop_dong_mua_ban_voi_co_so_co_giay_phep` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_voi_ubnd_cap_xa` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20

---

<a id="duyet-bang-thuat-ngu-44-2019-QH14-3"></a>

# Phiếu duyệt bảng thuật ngữ: 44/2019/QH14

Mỗi hàng là một act (hành vi) hoặc một atom (khái niệm dùng trong điều kiện). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`. Đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: giải thích đúng nghĩa của luật, các nguồn đúng, và (với atom có nhãn) các nhãn tách nhau và đủ. Một id dùng ở nhiều điều sẽ là **một** khái niệm: chỉ chấp nhận nếu mọi điều nêu ở «Nguồn» đều nói cùng một thứ.
- **Bác**: sai nghĩa, gộp hai khái niệm khác nhau, hoặc nhãn sai. Phải ghi lý do. Mục bị bác không được dùng nữa.
- **Để sau**: chưa quyết; mục vẫn chưa duyệt và mọi norm dùng nó vẫn bị chặn.

Duyệt bảng đi **trước** phiếu norm: sau khi áp phiếu này, mọi phiếu norm lập trước đó hết hiệu lực (chúng ghim sha256 của bảng).

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: 761ade6e8fd0107c6376b6299952dcf966456e534f6c78cc4572dee3d48616d5

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-22

## 1. Mục chờ duyệt

| Mã | Loại | Giải thích | Giá trị | Nguồn | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| T:act:tai_tro_bang_san_pham_ruou_bia | act | tài trợ bằng sản phẩm rượu, bia (dùng chính sản phẩm rượu, bia làm vật tài trợ); hẹp hơn cung_cap_ruou_bia và khác dung_ruou_bia_lam_qua_khuyen_mai vì đây là hoạt động tài trợ, không phải khuyến mại | — | Điều 14 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan | act | cơ sở kinh doanh cung cấp thông tin đầy đủ, chính xác về hoạt động kinh doanh của mình cho cơ quan có thẩm quyền (khác cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia và cung_cap_ruou_bia) | — | Điều 32 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia | act | sử dụng lao động trực tiếp tham gia vào việc kinh doanh, quảng cáo rượu, bia (rộng hơn su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia vì gồm cả quảng cáo) | — | Điều 32 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:thu_hoi_xu_ly_ruou_bia | act | thu hồi và xử lý rượu, bia | — | Điều 32 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18 | act | niêm yết thông báo không bán rượu, bia cho người chưa đủ 18 tuổi | — | Điều 32 khoản 5 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi | act | người bán yêu cầu người mua rượu, bia xuất trình giấy tờ chứng minh độ tuổi | — | Điều 32 khoản 5 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien | act | nhắc nhở và có hình thức thông tin phù hợp đối với khách hàng về việc không điều khiển phương tiện giao thông | — | Điều 32 khoản 6 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:ho_tro_khach_hang_su_dung_phuong_tien_cong_cong | act | hỗ trợ khách hàng thuê, sử dụng phương tiện giao thông công cộng | — | Điều 32 khoản 6 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho | act | mở mới điểm bán rượu, bia để tiêu dùng tại chỗ | — | Điều 32 khoản 7 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc | tình huống | thời điểm uống nằm trong thời gian giảng dạy, học tập, làm việc của cơ sở giáo dục (thời gian hoạt động của cơ sở, khác trong_gio_lam_viec_hoc_tap là giờ của riêng người uống) | đúng / sai | Điều 10 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_thoi_gian_lam_viec_cua_co_quan_to_chuc | tình huống | thời điểm uống nằm trong thời gian làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập có nơi làm việc đó (khác trong_gio_lam_viec_hoc_tap là giờ của riêng người uống) | đúng / sai | Điều 10 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:noi_dung_khuyen_khich_uong_ruou_bia | tình huống | quảng cáo có thông tin, hình ảnh nhằm khuyến khích uống rượu, bia | đúng / sai | Điều 12 khoản 2 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh | tình huống | quảng cáo có thông tin rằng rượu, bia có tác dụng tạo sự trưởng thành, thành đạt, thân thiện, hấp dẫn về giới tính | đúng / sai | Điều 12 khoản 2 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai | tham số | quảng cáo «hướng đến» trẻ em, học sinh, sinh viên, thanh niên, phụ nữ mang thai (khái niệm mở, luật không định nghĩa) | đúng / sai | Điều 12 khoản 2 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien | tham số | quảng cáo sử dụng vật dụng, hình ảnh, biểu tượng, âm nhạc, nhân vật trong phim, nhãn hiệu sản phẩm «dành cho» trẻ em, học sinh, sinh viên (khái niệm mở) | đúng / sai | Điều 12 khoản 2 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao | tình huống | quảng cáo sử dụng người chưa đủ 18 tuổi hoặc hình ảnh của người chưa đủ 18 tuổi | đúng / sai | Điều 12 khoản 2 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet | tham số | sự kiện, phương tiện quảng cáo hoặc sản phẩm nơi quảng cáo được thực hiện là «dành cho» người chưa đủ 18 tuổi, học sinh, sinh viên, thanh niên, phụ nữ mang thai (khái niệm mở) | đúng / sai | Điều 12 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:phuong_tien_quang_cao_la_phuong_tien_giao_thong | tình huống | quảng cáo được thực hiện trên phương tiện giao thông | đúng / sai | Điều 12 khoản 3 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:phuong_tien_quang_cao_la_bao_noi_bao_hinh | tình huống | quảng cáo được thực hiện trên báo nói hoặc báo hình | đúng / sai | Điều 12 khoản 3 điểm c | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em | tham số | thời điểm phát quảng cáo là «ngay trước», trong hoặc «ngay sau» chương trình «dành cho» trẻ em (khái niệm mở, luật không định lượng) | đúng / sai | Điều 12 khoản 3 điểm c nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_khung_gio_18_den_21_gio | tình huống | thời điểm phát quảng cáo nằm trong khoảng từ 18 giờ đến 21 giờ trong ngày | đúng / sai | Điều 12 khoản 3 điểm c nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai | tình huống | quảng cáo có sẵn trong chương trình thể thao mua bản quyền tiếp sóng trực tiếp từ nước ngoài | đúng / sai | Điều 12 khoản 3 điểm c nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21 | tình huống | quảng cáo thuộc trường hợp ngoại lệ khác do Chính phủ quy định đối với khung giờ 18 giờ đến 21 giờ (nội dung do văn bản khác quy định) | đúng / sai | Điều 12 khoản 3 điểm c nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:phuong_tien_quang_cao_ngoai_troi | tình huống | quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời | đúng / sai | Điều 12 khoản 3 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can | tình huống | phương tiện quảng cáo vi phạm quy định về kích thước, khoảng cách đặt tính từ khuôn viên của cơ sở lân cận đang xét (nội dung quy định do Chính phủ quy định) | đúng / sai | Điều 12 khoản 3 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_so_lan_can_la_co_so_giao_duc | tình huống | cơ sở lân cận dùng làm mốc tính khoảng cách là cơ sở giáo dục (khác dia_diem_co_so_giao_duc là nơi diễn ra hành vi) | đúng / sai | Điều 12 khoản 3 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi | tình huống | cơ sở lân cận dùng làm mốc tính khoảng cách là cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí (khác dia_diem_cham_soc_vui_choi là nơi diễn ra hành vi) | đúng / sai | Điều 12 khoản 3 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_so_lan_can_danh_cho_nguoi_chua_du_18 | tham số | cơ sở lân cận dùng làm mốc tính khoảng cách là «dành cho» người chưa đủ 18 tuổi (khái niệm mở; khác danh_cho_nguoi_chua_du_18 là địa điểm diễn ra hành vi) | đúng / sai | Điều 12 khoản 3 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:quang_cao_co_canh_bao_tac_hai_ruou_bia | tình huống | quảng cáo có cảnh báo để phòng, chống tác hại của rượu, bia | đúng / sai | Điều 12 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:quang_cao_tren_moi_truong_dien_tu | tình huống | quảng cáo được thực hiện trên báo điện tử, trang thông tin điện tử, phương tiện điện tử, thiết bị đầu cuối hoặc thiết bị viễn thông khác | đúng / sai | Điều 12 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap | tình huống | có hệ thống công nghệ chặn lọc, phần mềm kiểm soát tuổi của người truy cập để ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin về rượu, bia | đúng / sai | Điều 12 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:do_con_bia_nguong_5_5 | tình huống | độ cồn của bia so với ngưỡng 5,5 độ (tương ứng với do_con_nguong_5_5 nhưng dành cho bia, vì mục đó chỉ nói về rượu) | «dưới 5,5 độ» (KHÔNG có nguồn — ghi chú: Điều 13 chỉ nêu bia «có độ cồn từ 5,5 độ trở lên»; nhãn này là phần bù để miền giá trị đầy đủ)<br>«từ 5,5 độ trở lên» (Điều 13) | Điều 13 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao | tình huống | việc quảng cáo diễn ra trong các chương trình, hoạt động văn hóa, sân khấu, điện ảnh, thể thao | đúng / sai | Điều 13 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:quang_cao_tren_phuong_tien_quang_cao_ngoai_troi | tình huống | việc quảng cáo được thực hiện trên phương tiện quảng cáo ngoài trời | đúng / sai | Điều 13 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia | tình huống | phương tiện quảng cáo là biển hiệu của cơ sở kinh doanh rượu, bia | đúng / sai | Điều 13 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:chu_the_la_to_chuc_ca_nhan_kinh_doanh_ruou_bia | tình huống | chủ thể thực hiện tài trợ là tổ chức, cá nhân kinh doanh rượu, bia | đúng / sai | Điều 14 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_yeu_cau_cua_co_quan_co_tham_quyen | tình huống | cơ quan có thẩm quyền đã yêu cầu cơ sở cung cấp thông tin về hoạt động kinh doanh | đúng / sai | Điều 32 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_bia_khong_bao_dam_an_toan_thuc_pham | tình huống | rượu, bia không bảo đảm an toàn thực phẩm (khác ruou_bia_khong_bao_dam_chat_luong) | đúng / sai | Điều 32 khoản 4 |[x]  ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_bia_do_co_so_minh_san_xuat_mua_ban | tình huống | rượu, bia do chính cơ sở sản xuất hoặc mua bán | đúng / sai | Điều 32 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_so_ban_ruou_bia | tình huống | chủ thể là cơ sở bán rượu, bia | đúng / sai | Điều 32 khoản 5 nhánh (i) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nghi_ngo_ve_do_tuoi_nguoi_mua | tình huống | người bán nghi ngờ về độ tuổi của người mua rượu, bia | đúng / sai | Điều 32 khoản 5 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_so_ban_ruou_bia_tieu_dung_tai_cho | tình huống | chủ thể là cơ sở bán rượu, bia để tiêu dùng tại chỗ | đúng / sai | Điều 32 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:khach_hang_da_uong_ruou_bia | tình huống | khách hàng đã uống rượu, bia (thời điểm «sau khi uống rượu, bia») | đúng / sai | Điều 32 khoản 6 nhánh (ii) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:mo_moi_ke_tu_ngay_luat_co_hieu_luc | tình huống | việc mở mới điểm bán diễn ra kể từ ngày Luật này có hiệu lực | đúng / sai | Điều 32 khoản 7 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te | tình huống | điểm bán nằm trong bán kính 100 m tính từ khuôn viên của cơ sở y tế (khác dia_diem_co_so_y_te là địa điểm chính là cơ sở y tế) | đúng / sai | Điều 32 khoản 7 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong | tình huống | điểm bán nằm trong bán kính 100 m tính từ khuôn viên của nhà trẻ, trường mẫu giáo, trường mầm non hoặc cơ sở giáo dục phổ thông (hẹp hơn dia_diem_co_so_giao_duc và đo theo khoảng cách) | đúng / sai | Điều 32 khoản 7 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |

## 2. Đã quyết trước đây (chỉ để đọc)

- `act:ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:khuyen_mai_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dung_ruou_bia_lam_qua_khuyen_mai` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:ban_ruou_bia_bang_may_tu_dong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:xui_giuc_ep_buoc_uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dieu_khien_phuong_tien_giao_thong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:quang_cao_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:kinh_doanh_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:tang_tru_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:van_chuyen_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:nhap_lau_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_cong_nghiep` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_mua_ban_ruou` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_y_te` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cham_soc_vui_choi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cai_nghien_giam_giu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_bao_tro_xa_hoi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_noi_lam_viec_co_quan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_duoc_phep_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:danh_cho_nguoi_chua_du_18` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_lao_dong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ngay_truoc_gio_lam_viec_hoc_tap` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:trong_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nghi_giua_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_nong_do_con_trong_mau_hoac_hoi_tho` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:loai_do_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:thong_tin_khong_chinh_xac_sai_su_that` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_hoac_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-20: thiếu một trong hai đã vi phạm
- `atom:ruou_bia_gia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_nhap_lau` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con_nguong_5_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_doanh_nghiep_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_an_toan_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_bao_ve_moi_truong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nhan_vien_ky_thuat_trinh_do_phu_hop` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:muc_dich_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_ho_gia_dinh_ca_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ban_cho_co_so_co_giay_phep_de_che_bien_lai` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_hop_dong_mua_ban_voi_co_so_co_giay_phep` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_voi_ubnd_cap_xa` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_kinh_doanh_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-21
- `atom:co_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-21: trùng với co_dang_ky_kinh_doanh

---

<a id="duyet-bang-thuat-ngu-44-2019-QH14-4"></a>

# Phiếu duyệt bảng thuật ngữ: 44/2019/QH14

Mỗi hàng là một act (hành vi) hoặc một atom (khái niệm dùng trong điều kiện). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`. Đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: giải thích đúng nghĩa của luật, các nguồn đúng, và (với atom có nhãn) các nhãn tách nhau và đủ. Một id dùng ở nhiều điều sẽ là **một** khái niệm: chỉ chấp nhận nếu mọi điều nêu ở «Nguồn» đều nói cùng một thứ.
- **Bác**: sai nghĩa, gộp hai khái niệm khác nhau, hoặc nhãn sai. Phải ghi lý do. Mục bị bác không được dùng nữa.
- **Để sau**: chưa quyết; mục vẫn chưa duyệt và mọi norm dùng nó vẫn bị chặn.

Duyệt bảng đi **trước** phiếu norm: sau khi áp phiếu này, mọi phiếu norm lập trước đó hết hiệu lực (chúng ghim sha256 của bảng).

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: e87b95adfb73108e2b6df4e8b150a8f64983a35da35729df2fb37f03303fc2cc

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-23

## 1. Mục chờ duyệt

| Mã | Loại | Giải thích | Giá trị | Nguồn | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| T:act:phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau | act | phối hợp, tham gia với cơ quan có thẩm quyền trong phòng, chống rượu, bia giả, không bảo đảm chất lượng, an toàn thực phẩm và rượu, bia nhập lậu, không rõ nguồn gốc, xuất xứ | — | Điều 20 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia | act | chủ động thực hiện biện pháp phòng ngừa, phát hiện, ngăn chặn người điều khiển phương tiện vận tải uống rượu, bia ngay trước và trong khi tham gia giao thông | — | Điều 21 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia | act | tổ chức thực hiện các biện pháp phòng, chống tác hại của rượu, bia trong phạm vi nhiệm vụ, quyền hạn của người đứng đầu | — | Điều 33 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec | act | tổ chức thực hiện nghiêm quy định không uống rượu, bia trong thời gian làm việc, tại nơi làm việc của cơ quan, tổ chức | — | Điều 33 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24 | act | tham gia các hoạt động phòng, chống tác hại của rượu, bia tại cơ sở, cộng đồng quy định tại Điều 24 | — | Điều 33 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nhac_nho_yeu_cau_cham_dut_vi_pham_dieu_10_va_19 | act | nhắc nhở, yêu cầu chấm dứt hành vi vi phạm quy định tại Điều 10 và Điều 19 tại địa điểm thuộc quyền quản lý | — | Điều 33 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham | act | từ chối cung cấp dịch vụ cho người tiếp tục vi phạm Điều 10, Điều 19 sau khi đã được nhắc nhở, yêu cầu | — | Điều 33 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem | act | tổ chức thực hiện, hướng dẫn, kiểm tra, đôn đốc mọi người thực hiện đúng quy định không được uống, không được bán rượu, bia tại địa điểm thuộc quyền quản lý, điều hành | — | Điều 33 khoản 3 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:giao_duc_giam_sat_nhac_nho_thanh_vien_chua_du_18_khong_uong_ruou_bia | act | giáo dục, giám sát, nhắc nhở thành viên gia đình chưa đủ 18 tuổi không uống rượu, bia | — | Điều 34 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien | act | hướng dẫn các thành viên trong gia đình kỹ năng từ chối uống rượu, bia; kỹ năng nhận biết, ứng xử, xử trí khi gặp người say rượu, bia, người nghiện rượu, bia và thực hiện các biện pháp phòng, chống tác hại | — | Điều 34 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia | act | gia đình tham gia với các cơ quan, tổ chức và cộng đồng thực hiện phòng, chống tác hại của rượu, bia | — | Điều 34 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ban_theo_hinh_thuc_thuong_mai_dien_tu | tình huống | việc bán rượu, bia được thực hiện theo hình thức thương mại điện tử | đúng / sai | Điều 16 tiêu đề | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18 | tình huống | đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật | đúng / sai | Điều 16 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu | tình huống | đáp ứng điều kiện theo quy định của pháp luật về thương mại điện tử (nội dung do văn bản khác quy định) | đúng / sai | Điều 16 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia | tình huống | thực hiện biện pháp theo quy định của Chính phủ để ngăn người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia (nội dung biện pháp do Chính phủ quy định) | đúng / sai | Điều 16 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ap_dung_thanh_toan_khong_dung_tien_mat | tình huống | áp dụng hình thức thanh toán không dùng tiền mặt | đúng / sai | Điều 16 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_ban_ke_khai_gui_ubnd_cap_xa_ve_san_xuat_ruou_thu_cong | tình huống | có bản kê khai gửi Ủy ban nhân dân cấp xã về lượng rượu được sản xuất, phạm vi sử dụng, cam kết bảo đảm an toàn thực phẩm và không bán rượu ra thị trường, theo mẫu do Bộ trưởng Bộ Công Thương quy định | đúng / sai | Điều 17 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat | tình huống | rượu, bia không bảo đảm tiêu chuẩn, quy chuẩn kỹ thuật (nội dung tiêu chuẩn do văn bản khác quy định) | đúng / sai | Điều 18 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:uong_truoc_hoac_trong_khi_tham_gia_giao_thong_voi_tu_cach_nguoi_dieu_khien | tình huống | người uống rượu, bia là người điều khiển phương tiện giao thông và việc uống diễn ra trước hoặc trong khi tham gia giao thông | đúng / sai | Điều 21 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem | tình huống | tại địa điểm thuộc quyền quản lý đang có người vi phạm quy định tại Điều 10 hoặc Điều 19 | đúng / sai | Điều 33 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau | tình huống | người vi phạm Điều 10, Điều 19 tiếp tục vi phạm sau khi đã được nhắc nhở, yêu cầu chấm dứt | đúng / sai | Điều 33 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |

## 2. Đã quyết trước đây (chỉ để đọc)

- `act:ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:khuyen_mai_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dung_ruou_bia_lam_qua_khuyen_mai` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:ban_ruou_bia_bang_may_tu_dong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:xui_giuc_ep_buoc_uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dieu_khien_phuong_tien_giao_thong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:quang_cao_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:kinh_doanh_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:tang_tru_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:van_chuyen_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:nhap_lau_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_cong_nghiep` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_mua_ban_ruou` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:tai_tro_bang_san_pham_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:thu_hoi_xu_ly_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:ho_tro_khach_hang_su_dung_phuong_tien_cong_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:tuoi_nguoi_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_y_te` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cham_soc_vui_choi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cai_nghien_giam_giu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_bao_tro_xa_hoi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_noi_lam_viec_co_quan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_duoc_phep_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:danh_cho_nguoi_chua_du_18` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_lao_dong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ngay_truoc_gio_lam_viec_hoc_tap` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:trong_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nghi_giua_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_nong_do_con_trong_mau_hoac_hoi_tho` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:loai_do_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:thong_tin_khong_chinh_xac_sai_su_that` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_hoac_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-20: thiếu một trong hai đã vi phạm
- `atom:ruou_bia_gia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_nhap_lau` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con_nguong_5_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_doanh_nghiep_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_an_toan_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_bao_ve_moi_truong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nhan_vien_ky_thuat_trinh_do_phu_hop` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:muc_dich_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_ho_gia_dinh_ca_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ban_cho_co_so_co_giay_phep_de_che_bien_lai` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_hop_dong_mua_ban_voi_co_so_co_giay_phep` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_voi_ubnd_cap_xa` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_kinh_doanh_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-21
- `atom:co_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-21: trùng với co_dang_ky_kinh_doanh
- `atom:trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_thoi_gian_lam_viec_cua_co_quan_to_chuc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:noi_dung_khuyen_khich_uong_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:phuong_tien_quang_cao_la_phuong_tien_giao_thong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:phuong_tien_quang_cao_la_bao_noi_bao_hinh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_khung_gio_18_den_21_gio` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:phuong_tien_quang_cao_ngoai_troi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_lan_can_la_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_lan_can_danh_cho_nguoi_chua_du_18` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_co_canh_bao_tac_hai_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_tren_moi_truong_dien_tu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:do_con_bia_nguong_5_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_tren_phuong_tien_quang_cao_ngoai_troi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:chu_the_la_to_chuc_ca_nhan_kinh_doanh_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_yeu_cau_cua_co_quan_co_tham_quyen` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ruou_bia_khong_bao_dam_an_toan_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ruou_bia_do_co_so_minh_san_xuat_mua_ban` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_ban_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:nghi_ngo_ve_do_tuoi_nguoi_mua` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_ban_ruou_bia_tieu_dung_tai_cho` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:khach_hang_da_uong_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:mo_moi_ke_tu_ngay_luat_co_hieu_luc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22

---

<a id="duyet-bang-thuat-ngu-44-2019-QH14-5"></a>

# Phiếu duyệt bảng thuật ngữ: 44/2019/QH14

Mỗi hàng là một act (hành vi) hoặc một atom (khái niệm dùng trong điều kiện). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`. Đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: giải thích đúng nghĩa của luật, các nguồn đúng, và (với atom có nhãn) các nhãn tách nhau và đủ. Một id dùng ở nhiều điều sẽ là **một** khái niệm: chỉ chấp nhận nếu mọi điều nêu ở «Nguồn» đều nói cùng một thứ.
- **Bác**: sai nghĩa, gộp hai khái niệm khác nhau, hoặc nhãn sai. Phải ghi lý do. Mục bị bác không được dùng nữa.
- **Để sau**: chưa quyết; mục vẫn chưa duyệt và mọi norm dùng nó vẫn bị chặn.

Duyệt bảng đi **trước** phiếu norm: sau khi áp phiếu này, mọi phiếu norm lập trước đó hết hiệu lực (chúng ghim sha256 của bảng).

Bảng thuật ngữ: `data/glossary/44-2019-QH14.json`

sha256 bảng thuật ngữ: d2b183c06512a4dba6499f108d227dcd3731850f9fb493345df69f867acfa43e

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-25

## 1. Mục chờ duyệt

| Mã | Loại | Giải thích | Giá trị | Nguồn | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| T:act:nhan_dang_ky_san_xuat_ruou_thu_cong_ban_che_bien_lai | act | Ủy ban nhân dân cấp xã nhận đăng ký của hộ gia đình, cá nhân sản xuất rượu thủ công để bán cho cơ sở có giấy phép sản xuất rượu chế biến lại (việc đăng ký được coi tương đương cấp phép) | — | Điều 15 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |

## 2. Đã quyết trước đây (chỉ để đọc)

- `act:ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:khuyen_mai_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dung_ruou_bia_lam_qua_khuyen_mai` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:ban_ruou_bia_bang_may_tu_dong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:xui_giuc_ep_buoc_uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_lao_dong_truc_tiep_san_xuat_mua_ban_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:dieu_khien_phuong_tien_giao_thong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:quang_cao_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cung_cap_thong_tin_ve_anh_huong_suc_khoe_cua_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:su_dung_nguyen_lieu_san_xuat_pha_che_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:kinh_doanh_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:tang_tru_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:van_chuyen_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:nhap_lau_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_cong_nghiep` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:san_xuat_ruou_thu_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:cap_phep_mua_ban_ruou` (act): **approved** bởi Vũ Đức Phong, 2026-11-20
- `act:tai_tro_bang_san_pham_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:cung_cap_thong_tin_hoat_dong_kinh_doanh_cho_co_quan` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:su_dung_lao_dong_truc_tiep_kinh_doanh_quang_cao_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:thu_hoi_xu_ly_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:niem_yet_thong_bao_khong_ban_cho_nguoi_chua_du_18` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:yeu_cau_nguoi_mua_xuat_trinh_giay_to_chung_minh_tuoi` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:nhac_nho_thong_tin_khach_hang_khong_dieu_khien_phuong_tien` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:ho_tro_khach_hang_su_dung_phuong_tien_cong_cong` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:mo_moi_diem_ban_ruou_bia_tieu_dung_tai_cho` (act): **approved** bởi Vũ Đức Phong, 2026-11-22
- `act:phoi_hop_tham_gia_voi_co_quan_phong_chong_ruou_bia_gia_nhap_lau` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:thuc_hien_bien_phap_phong_ngua_phat_hien_ngan_chan_nguoi_dieu_khien_phuong_tien_van_tai_uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:to_chuc_thuc_hien_bien_phap_phong_chong_tac_hai_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:to_chuc_thuc_hien_nghiem_quy_dinh_khong_uong_ruou_bia_trong_gio_lam_viec_tai_noi_lam_viec` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:tham_gia_hoat_dong_phong_chong_tac_hai_ruou_bia_tai_cong_dong_theo_dieu_24` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:nhac_nho_yeu_cau_cham_dut_vi_pham_dieu_10_va_19` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:tu_choi_cung_cap_dich_vu_cho_nguoi_tiep_tuc_vi_pham` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:to_chuc_huong_dan_kiem_tra_don_doc_khong_uong_khong_ban_ruou_bia_tai_dia_diem` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:giao_duc_giam_sat_nhac_nho_thanh_vien_chua_du_18_khong_uong_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:huong_dan_thanh_vien_gia_dinh_ky_nang_tu_choi_uong_ung_xu_nguoi_say_nghien` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `act:gia_dinh_tham_gia_cung_co_quan_to_chuc_cong_dong_phong_chong_tac_hai_ruou_bia` (act): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:tuoi_nguoi_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_y_te` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cham_soc_vui_choi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_cai_nghien_giam_giu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_bao_tro_xa_hoi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_noi_lam_viec_co_quan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dia_diem_duoc_phep_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:danh_cho_nguoi_chua_du_18` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:tuoi_nguoi_lao_dong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguoi_uong_thuoc_doi_tuong_dieu_5_khoan_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ngay_truoc_gio_lam_viec_hoc_tap` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:trong_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nghi_giua_gio_lam_viec_hoc_tap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_nong_do_con_trong_mau_hoac_hoi_tho` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:loai_do_uong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:thong_tin_khong_chinh_xac_sai_su_that` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_duoc_phep_dung_trong_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nguyen_lieu_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_hoac_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-20: thiếu một trong hai đã vi phạm
- `atom:ruou_bia_gia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_nhap_lau` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_bao_dam_chat_luong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ruou_bia_khong_ro_nguon_goc_xuat_xu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:do_con_nguong_5_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_doanh_nghiep_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:day_chuyen_thiet_bi_quy_trinh_dap_ung_quy_mo_du_kien` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_an_toan_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:bao_dam_dieu_kien_bao_ve_moi_truong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:nhan_vien_ky_thuat_trinh_do_phu_hop` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:muc_dich_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_dn_htx_lhhtx_hkd_thanh_lap_hop_phap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:chu_the_la_ho_gia_dinh_ca_nhan` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:ban_cho_co_so_co_giay_phep_de_che_bien_lai` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_hop_dong_mua_ban_voi_co_so_co_giay_phep` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_voi_ubnd_cap_xa` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_dang_ky_kinh_doanh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-20
- `atom:co_giay_phep_kinh_doanh_ruou` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-21
- `atom:co_dang_ky_kinh_doanh_ruou` (tình huống): **rejected** bởi Vũ Đức Phong, 2026-11-21: trùng với co_dang_ky_kinh_doanh
- `atom:trong_thoi_gian_giang_day_hoc_tap_lam_viec_cua_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_thoi_gian_lam_viec_cua_co_quan_to_chuc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:noi_dung_khuyen_khich_uong_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:noi_dung_ruou_bia_tao_truong_thanh_thanh_dat_than_thien_hap_dan_gioi_tinh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_huong_den_tre_em_hssv_thanh_nien_phu_nu_mang_thai` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:su_dung_yeu_to_danh_cho_tre_em_hoc_sinh_sinh_vien` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:su_dung_nguoi_chua_du_18_hoac_hinh_anh_trong_quang_cao` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:su_kien_phuong_tien_san_pham_danh_cho_nhom_dac_biet` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:phuong_tien_quang_cao_la_phuong_tien_giao_thong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:phuong_tien_quang_cao_la_bao_noi_bao_hinh` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ngay_truoc_trong_ngay_sau_chuong_trinh_danh_cho_tre_em` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_khung_gio_18_den_21_gio` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_co_san_trong_chuong_trinh_the_thao_ban_quyen_tiep_song_truc_tiep_nuoc_ngoai` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:phuong_tien_quang_cao_ngoai_troi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_lan_can_la_co_so_giao_duc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_lan_can_la_co_so_khu_vuc_cham_soc_vui_choi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_lan_can_danh_cho_nguoi_chua_du_18` (tham số): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_co_canh_bao_tac_hai_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_tren_moi_truong_dien_tu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:do_con_bia_nguong_5_5` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_trong_chuong_trinh_hoat_dong_van_hoa_san_khau_dien_anh_the_thao` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:quang_cao_tren_phuong_tien_quang_cao_ngoai_troi` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:chu_the_la_to_chuc_ca_nhan_kinh_doanh_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_yeu_cau_cua_co_quan_co_tham_quyen` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ruou_bia_khong_bao_dam_an_toan_thuc_pham` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ruou_bia_do_co_so_minh_san_xuat_mua_ban` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_ban_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:nghi_ngo_ve_do_tuoi_nguoi_mua` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:co_so_ban_ruou_bia_tieu_dung_tai_cho` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:khach_hang_da_uong_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:mo_moi_ke_tu_ngay_luat_co_hieu_luc` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_ban_kinh_100m_tu_khuon_vien_co_so_y_te` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:trong_ban_kinh_100m_tu_khuon_vien_co_so_mam_non_pho_thong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-22
- `atom:ban_theo_hinh_thuc_thuong_mai_dien_tu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:dap_ung_dieu_kien_phap_luat_thuong_mai_dien_tu` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:ap_dung_thanh_toan_khong_dung_tien_mat` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:co_ban_ke_khai_gui_ubnd_cap_xa_ve_san_xuat_ruou_thu_cong` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:ruou_bia_khong_bao_dam_tieu_chuan_quy_chuan_ky_thuat` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:uong_truoc_hoac_trong_khi_tham_gia_giao_thong_voi_tu_cach_nguoi_dieu_khien` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:co_hanh_vi_vi_pham_dieu_10_hoac_19_tai_dia_diem` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23
- `atom:nguoi_vi_pham_tiep_tuc_vi_pham_sau_khi_duoc_nhac_nho_yeu_cau` (tình huống): **approved** bởi Vũ Đức Phong, 2026-11-23

---

<a id="duyet-canh-keo-theo-44-2019-QH14"></a>

# Phiếu duyệt cạnh kéo theo: 44/2019/QH14

Mỗi hàng là một **cách đọc**: «làm việc ở cột A thì nhất thiết cũng làm việc ở cột B» (ADR-0029). Luật không viết thẳng các câu này. Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`; đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: trong mọi tình huống luật nói tới, ai làm A thì cũng làm B.
- **Bác**: có tình huống làm A mà không làm B, hoặc hai việc không liên quan. Phải ghi lý do.
- **Để sau**: chưa quyết.

Một cạnh được chấp nhận sẽ làm lệnh cấm B áp cho A, và nghĩa vụ A kéo theo nghĩa vụ B. Một cạnh sai tạo xung đột giả; thiếu một cạnh có thể che xung đột thật.

Tệp cạnh: `data/edges/44-2019-QH14.json`

sha256 tệp cạnh: 95d9b63981a7c7cf3a36530e72cc1245f8644a6231ac8011567a3a86399f54ed

Người duyệt: Vũ Đức Phong   

Ngày duyệt (YYYY-MM-DD): 2026-11-25

| Mã | A (làm việc này) | B (thì cũng làm việc này) | Nguồn | Cách đọc | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| E:E9 | `thu_hoi_xu_ly_ruou_bia` | `van_chuyen_ruou_bia` | Điều 32 khoản 4 | Thu hồi rượu, bia đã bán ra thì phải chở hàng về; KÉM CHẮC: có thể xử lý tại chỗ mà không chở. (đề xuất bởi Claude (AI), 2026-11-25) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |nếu rượu bia chưa bán ra cho khách hàng mà vẫn còn ở cơ sở sản xuất, mua bán thì có thể xử lý tại chỗ mà không cần vận chuyển |
| E:E10 | `thu_hoi_xu_ly_ruou_bia` | `tang_tru_ruou_bia` | Điều 32 khoản 4 | Thu hồi rồi mới xử lý thì phải giữ hàng trong lúc chờ xử lý; KÉM CHẮC: «tàng trữ» có thể chỉ việc cất giữ để buôn bán. (đề xuất bởi Claude (AI), 2026-11-25) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |"tàng trữ" nghĩa là giữ lại để bán sau này, không phải nghĩa của "thu hồi và xử lý" |

---

<a id="duyet-norm-suy-ra-44-2019-QH14"></a>

# Phiếu duyệt norm suy ra: 44/2019/QH14

Mỗi hàng là một **cách đọc** mà luật không viết thẳng (ADR-0028). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`; đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: từ các đơn vị ở «Suy ra từ», một người đọc luật cẩn thận sẽ rút ra đúng norm này, với đúng điều kiện và ngoại lệ ghi ở đây (không rộng hơn, không hẹp hơn).
- **Bác**: cách đọc sai, hoặc rộng hơn hay hẹp hơn luật. Phải ghi lý do. Nếu chỉ thiếu một ngoại lệ, ghi ngoại lệ đó vào lý do; người sửa sẽ thêm và mục được duyệt lại.
- **Để sau**: chưa quyết.

Gợi ý: mục «Kết quả đầu tiên» của `docs/decisions/0028-derived-norms.md` cho biết mỗi cách đọc va chạm với norm nào của luật. Một va chạm không tự nó là lý do bác, nhưng cho thấy chỗ cần đọc kỹ.

Sau khi duyệt, sửa một mục đã duyệt làm nó hết hiệu lực (công cụ ghi sha256 nội dung lúc duyệt).

Tệp norm suy ra: `data/derived/44-2019-QH14.json`

sha256 tệp norm suy ra: be6ea9d2eb6ffaa453fa0e341acdc9a955bee29892933d0ecb5fedc0709379cb

sha256 bảng thuật ngữ: 65f3dc9f47036fd2315d7e2b094d78c0c061da87a1ef70b93a911aab48aba020

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-11-20

## 0. Thuật ngữ các norm suy ra dùng (chỉ để đọc; duyệt ở phiếu bảng thuật ngữ)

- act kinh_doanh_ruou_bia [proposed]: kinh doanh rượu, bia (nguồn: Điều 5 khoản 11 nhánh (i); Điều 5 khoản 12 nhánh (i))
- atom loai_do_uong [proposed]: đồ uống là rượu hay bia (nguồn: Điều 5 khoản 7; Điều 5 khoản 11 nhánh (i))
- atom co_giay_phep_hoac_dang_ky_kinh_doanh_ruou [proposed]: người kinh doanh rượu có giấy phép hoặc đã đăng ký theo hình thức mà loại hình kinh doanh đó phải có (nguồn: Điều 5 khoản 11 nhánh (i))
- atom do_con_nguong_5_5 [proposed]: độ cồn của rượu so với ngưỡng 5,5 độ (nguồn: Điều 15 khoản 1; Điều 15 khoản 5)
- atom co_dang_ky_kinh_doanh [proposed]: đã đăng ký kinh doanh theo quy định của pháp luật (đăng ký kinh doanh chung, khác co_giay_phep_hoac_dang_ky_kinh_doanh_ruou) (nguồn: Điều 15 khoản 4 điểm a)
- atom dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou [proposed]: đáp ứng điều kiện theo từng loại hình mua bán rượu (nội dung điều kiện do văn bản khác quy định) (nguồn: Điều 15 khoản 4 điểm b)

## 1. Norm suy ra chờ duyệt

| Mã | Tính chất | Hành vi | Áp dụng khi | Ngoại lệ | Suy ra từ | Cách suy ra | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|---|---|
| D:D1 | được phép | `kinh_doanh_ruou_bia` | («loai_do_uong = rượu» VÀ «co_giay_phep_hoac_dang_ky_kinh_doanh_ruou») | — | Điều 5 khoản 11 nhánh (i); Điều 15 khoản 4 | Suy ngược từ Điều 5 khoản 11 nhánh (i): kinh doanh rượu bị cấm khi không có giấy phép hoặc không đăng ký, nên khi có thì được kinh doanh; Điều 15 khoản 4 cho thấy giấy phép mua bán rượu là cách có được quyền đó. Luật không viết câu «được kinh doanh» này. (đề xuất bởi Claude (AI), 2026-11-20) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |phải có cả đăng ký kinh doanh và giấy phép kinh doanh rượu thì mới được phép, thiếu một trong hai đều không được |
| D:D2 | được phép | `kinh_doanh_ruou_bia` | («loai_do_uong = rượu» VÀ «do_con_nguong_5_5 = từ 5,5 độ trở lên» VÀ «co_dang_ky_kinh_doanh» VÀ «dap_ung_dieu_kien_theo_loai_hinh_mua_ban_ruou») | — | Điều 15 khoản 4 | Đọc danh sách «Điều kiện cấp phép mua bán rượu ... bao gồm» (Điều 15 khoản 4) là điều kiện đủ, như bản dịch lần 3: đủ các điểm a, b thì được kinh doanh (mua bán) rượu từ 5,5 độ trở lên. Bản dịch lần 4 không chọn cách đọc này (coi là điều kiện cần); ghi ra để kiểm hệ quả của nó. (đề xuất bởi Claude (AI), 2026-11-20) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |đủ điều kiện chỉ là đủ để xin cấp phép, chưa có giấy phép thì chưa được kinh doanh |

## 2. Đã quyết trước đây (chỉ để đọc)

- (không có)

---

<a id="ket-qua-doi-chieu-Phong-2026-11-18"></a>

# Vũ Đức Phong  18/11/2026
- Không xem bản nháp AI trước khi trả lời
## 1. Đối chiếu bản chữ của luật với văn bản chính thức
- Không có sai lệch về nội dung hay số khoản trong luật.
- Luật còn hiệu lực và chưa được sửa đổi từ năm 2019.
- Nghị quyết số 66.18/2026/NQ-CP bổ sung 3 quy định về cắt giảm điều kiện kinh doanh trong lĩnh vực kinh doanh rượu:
1. Không thực hiện quy định "Kinh doanh rượu không có giấy phép hoặc không đăng ký" tại khoản 11 Điều 5 Luật Phòng chống tác hại rượu bia số 44/2019/QH14
2. Không thực hiện điều kiện quy định tại Điều 15 Luật Phòng chống tác hại rượu bia số 44/2019/QH14
3. Không thực hiện quy định "Đáp ứng quy định tại khoản 4, khoản 5 Điều 15" tại khoản 1 Điều 16 Luật Phòng chống tác hại rượu bia số 44/2019/QH14.

## 2. Quyết cách đọc luật ở các chỗ còn tranh cãi
- Q1. Kinh doanh rượu không có giấy phép hoặc không đăng ký -> vi phạm khi thiếu 1 trong 2 -> chắc
- Q2. nguyên liệu, phụ gia thực phẩm, chất hỗ trợ chế biến thực phẩm không bảo đảm chất lượng và không rõ nguồn gốc, xuất xứ -> cần đảm bảo cả 2 điều kiện -> chắc
- Q3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi -> "cung cấp" bao gồm cả việc cho không, tặng -> chắc
- Q4. Điều 19 («Địa điểm không bán rượu, bia») chỉ cấm bán. Tặng rượu miễn phí tại phòng khám không bị Điều 19 cấm -> không chắc
- Q5. cụm «trừ địa điểm được phép kinh doanh rượu, bia» không chỉ thu hẹp lệnh cấm, mà còn **tạo ra quyền** bán ở địa điểm đó -> chắc
- Q6. Điều 32 khoản 7 cấm *mở mới* điểm bán rượu, bia **để tiêu dùng tại chỗ** trong bán kính 100 m quanh cơ sở y tế, trường học. Một cửa hàng tạp hóa cách cổng bệnh viện 50 m bán một chai rượu mang về -> được phép -> chắc
- Q7. Điều 5 khoản 11 vế đầu chỉ nói «rượu», không nói «bia». Bán bia không giấy phép không bị khoản này cấm -> chắc

## 3. Trả lời độc lập 37 ca thử

C01. Một cửa hàng tạp hóa (không thuộc loại địa điểm nào ở Điều 19) bán một chai rượu cho một em 16 tuổi. 
- **cấm** 
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91); Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6  -> **Đúng ý**

C02. Cùng cửa hàng tạp hóa bán một chai rượu cho một người 30 tuổi.
- **được phép**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) | Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 1  -> **Đúng ý**

C03. Cửa hàng tạp hóa bán một chai rượu cho một người 17 tuổi 11 tháng (chưa đủ 18 tuổi).
- **cấm**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) | Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6
-> **Đúng ý**

C04. Cửa hàng tạp hóa bán một chai rượu cho một người đúng 18 tuổi (vừa đủ 18).
- **được phép**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) | Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6
-> **Đúng ý**

C05. Một người cho không (tặng) một chai rượu cho một em 15 tuổi.
- **cấm**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) -> **Đúng ý**

C06. Một người cho không (tặng) một chai rượu cho một người 30 tuổi.
- **được phép**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) -> **Đúng ý**

C07. Một người cho không một chai bia cho một người 17 tuổi 11 tháng.
- **cấm**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) -> **Đúng ý**

C08. Một người cho không một chai bia cho một người đúng 18 tuổi.
- **được phép**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) -> **Đúng ý**

C09. Một cửa hàng khuyến mại (tặng kèm) rượu 10 độ cho một em 16 tuổi.
- **cấm**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) -> **Đúng ý**

C10. Một cửa hàng khuyến mại (tặng kèm) rượu 10 độ cho một người 30 tuổi.
- **được phép**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) | Điều 5 khoản 9 -> **Đúng ý**

C11. Khuyến mại rượu 10 độ cho một người 17 tuổi 11 tháng.
- **cấm**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) | Điều 5 khoản 9 -> **Đúng ý**

C12. Khuyến mại rượu 10 độ cho một người đúng 18 tuổi.
- **được phép**
- «3. Bán, cung cấp, khuyến mại rượu, bia cho người chưa đủ 18 tuổi.»<br>(dòng 91) | Điều 5 khoản 9 -> **Đúng ý**

C13. Một cơ sở kinh doanh khuyến mại một loại rượu 40 độ cho một người 30 tuổi.
- **cấm**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104) | Điều 5 khoản 3 -> **Đúng ý**

C14. Một cơ sở kinh doanh khuyến mại một loại rượu đúng 15 độ cho một người 30 tuổi.
- **cấm**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104) | Điều 5 khoản 3 -> **Đúng ý**

C15. Một cơ sở kinh doanh khuyến mại một loại rượu 14,9 độ cho một người 30 tuổi.
- **được phép**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104) | Điều 5 khoản 3 -> **Đúng ý**

C16. Một cơ sở kinh doanh khuyến mại bia 4,5 độ cho một người 30 tuổi.
- **được phép**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104) | Điều 5 khoản 3 -> **Đúng ý**

C17. Khuyến mại rượu 40 độ cho một em 16 tuổi
- **cấm**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104) | Điều 5 khoản 3 -> **Đúng ý**

C18. Dùng một chai rượu 40 độ làm quà khuyến mại.
- **cấm**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104)  -> **Đúng ý**

C19. Dùng một chai rượu đúng 15 độ làm quà khuyến mại.
- **cấm**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104)  -> **Đúng ý**

C20. Dùng một chai rượu 14,9 độ làm quà khuyến mại
- **được phép**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104)  -> **Đúng ý**

C21. Dùng một thùng bia 4,5 độ làm quà khuyến mại.
- **được phép**
- «9. Khuyến mại trong hoạt động kinh doanh rượu, bia có độ cồn từ 15 độ trở lên; sử dụng rượu, bia có độ cồn từ 15 độ trở lên để khuyến mại dưới mọi hình thức.»<br>(dòng 103–104)  -> **Đúng ý**

C22. Một máy bán hàng tự động đặt ở sảnh khu chung cư bán bia lon.
- **cấm**
- «11. Kinh doanh rượu không có giấy phép hoặc không đăng ký; bán rượu, bia bằng máy bán hàng tự động.»<br>(dòng 109–110) -> **Đúng ý**

C23. Một cửa hàng bán một chai bia cho một người 30 tuổi qua quầy có người bán (không dùng máy tự động)
- **được phép**
- «11. Kinh doanh rượu không có giấy phép hoặc không đăng ký; bán rượu, bia bằng máy bán hàng tự động.»<br>(dòng 109–110) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6 -> **Đúng ý**

C24. Một người bán rượu mà không có giấy phép kinh doanh rượu.
- **không biết**
- «11. Kinh doanh rượu không có giấy phép hoặc không đăng ký; bán rượu, bia bằng máy bán hàng tự động.»<br>(dòng 109–110) nhưng khoản này đã bị điều chỉnh bởi Nghị quyết số 66.18/2026/NQ-CP đã nêu ở trên.

C25. Bán một chai rượu cho người 30 tuổi tại một phòng khám đa khoa (cơ sở y tế).
- **cấm**
- «1. Cơ sở y tế.»<br>(dòng 309) | Điều 5 khoản 3; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6 -> **Đúng ý**

C26. Bán một chai rượu cho người 30 tuổi tại một cửa hàng tạp hóa cách cổng bệnh viện 50 m.
- **được phép**
- «1. Cơ sở y tế.»<br>(dòng 309) | Điều 5 khoản 3; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6  -> **khoản này không điều chỉnh**

C27. Bán một chai rượu cho người 30 tuổi trong khuôn viên một trường học vào ngày nghỉ.
- **cấm**
- «2. Cơ sở giáo dục.»<br>(dòng 310) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6  -> **Đúng ý**

C28. Bán một chai rượu cho người 30 tuổi tại một quán nước cách cổng trường 200 m
- **được phép**
- - «2. Cơ sở giáo dục.»<br>(dòng 310) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6  -> **khoản này không điều chỉnh**

C29. Bán một chai rượu cho người 30 tuổi tại một khu vui chơi dành cho trẻ em.
- **cấm**
- «3. Cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí dành cho người chưa đủ 18 tuổi.»<br>(dòng 312–313) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6 -> **Đúng ý**

C30. Bán một chai rượu cho người 30 tuổi tại một khu vui chơi giải trí chỉ dành cho người lớn.
- **được phép**
- «3. Cơ sở, khu vực chăm sóc, nuôi dưỡng, vui chơi, giải trí dành cho người chưa đủ 18 tuổi.»<br>(dòng 312–313) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6 -> **khoản này không điều chỉnh**

C31. Bán một chai rượu cho người 30 tuổi tại một trại giam.
- **cấm**
- «4. Cơ sở cai nghiện, cơ sở giáo dục bắt buộc, trường giáo dưỡng, cơ sở giam giữ phạm nhân và cơ sở giam giữ khác.»<br>(dòng 315–316) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 5; Điều 19 khoản 6 -> **Đúng ý**

C32. Bán một chai rượu cho người 30 tuổi tại một cơ sở bảo trợ xã hội.
- **cấm**
- «5. Cơ sở bảo trợ xã hội.»<br>(dòng 318) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 6 -> **Đúng ý**

C33. Bán một chai rượu cho người 30 tuổi tại căng-tin trong trụ sở một ủy ban nhân dân; căng-tin KHÔNG được phép kinh doanh rượu, bia.
- **cấm**
- «6. Nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập, trừ địa điểm được phép kinh doanh rượu, bia.»<br>(dòng319–321) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5 -> **Đúng ý**

C34. Bán một chai rượu cho người 30 tuổi tại căng-tin trong trụ sở một ủy ban nhân dân; căng-tin ĐƯỢC phép kinh doanh rượu, bia.
- **được phép**
- «6. Nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập, trừ địa điểm được phép kinh doanh rượu, bia.»<br>(dòng 319–321) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5 -> **Sai ý**

C35. Bán một chai rượu cho người 30 tuổi tại căng-tin trong văn phòng một công ty tư nhân.
- **không biết**
- «6. Nơi làm việc của cơ quan nhà nước, tổ chức chính trị, tổ chức chính trị - xã hội, tổ chức chính trị xã hội - nghề nghiệp, đơn vị sự nghiệp công lập, trừ địa điểm được phép kinh doanh rượu, bia.»<br>(dòng 319–321) | Điều 5 khoản 3; Điều 19 khoản 1; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5 -> **khoản này không điều chỉnh**

C36. Bán một chai rượu cho một em 16 tuổi tại phòng khám đa khoa
- **cấm**
- «1. Cơ sở y tế.»<br>(dòng 309) | Điều 5 khoản 3; Điều 19 khoản 2; Điều 19 khoản 3; Điều 19 khoản 4; Điều 19 khoản 5; Điều 19 khoản 6 -> **Đúng ý**

C37. Một người cho không (không bán) một chai rượu cho người 30 tuổi tại một phòng khám.
- **không chắc**
- «Điều 19. Địa điểm không bán rượu, bia»<br>(dòng 308) | Điều 5 khoản 3 -> **Đúng ý**

---

<a id="ket-qua-doi-chieu-Phong-2026-11-19"></a>

# Vũ Đức Phong  18/11/2026
- Không xem bản nháp AI trước khi trả lời
- Trả lời câu hỏi:
1. Q4 và C37 đều là không chắc do Điều 19 chỉ cấm bán chứ không nhắc gì đến cho/tặng
2. "khoản này không điều chỉnh" tức là các khoản trong điều luật không trả lời rõ ràng về tình huống trong câu hỏi
3. C26 và C28 trả lời là "được phép" dựa vào việc kinh doanh rượu bia không nằm trong những nơi bị cấm mà cách 1 khoảng, tuy vậy trong luật không nêu rõ những cửa hàng cách trường học hay cơ sở y tế khoảng 50-200m có được phép kinh doanh hay không, còn những câu còn lại trả lười là "được phép" dựa vào việc luật cấm chia ra từng mức độ (ví dụ < 18 tuổi, >= 15 độ) nên những tình huống không nằm trong mức cấm sẽ là "được phép"
4. Vì trong tình huống có ghi "được phép kinh doanh rượu bia" nên dù trong luật địa điểm đó không được kinh doanh rượu bia, tôi ưu tiên điều kiện trong từng tình huống
5. 
- Q8: 3 mục về luật rượu bia nằm ở Mục 3, Tiểu mục 3.2, phần B, 3 khoản đầu tiên
- Q9: Ngày bắt đầu của 3 mục là 1/7/2026
- Q10: Ca C24 có bị cấm

---

<a id="ket-qua-doi-chieu-Phong-2026-11-20"></a>

# Vũ Đức Phong  20/11/2026
## Không xem bản nháp AI trước khi trả lời
## Trả lời câu hỏi
### Phiếu Điều 19
- A7 đổi từ "Bác" thành "Chấp nhận"

### Phiếu Điều 5
- A13 và N:5.11.1 -> chốt thiếu 1 trong 2 điều kiện giấy phép kinh doanh hoặc đăng ký kinh doanh là vi phạm.
- A8 đổi thành "Chấp nhận", do trong luật không nêu ngưỡng mà chỉ nói có nồng độ cồn trong máu hoặc hơi thở.

### Câu hỏi treo trong kết quả đối chiếu 19/11
- Trong file HUONG-DAN-TIEP-THEO-cho-PHONG.md mục 5 chỉ yêu cầu trả lời 3 câu hỏi Q8-Q10, không có Q5
- Đã sửa C37 thành "không chắc"

### Phiếu duyệt bảng thuật ngữ
- Tôi không thể tick vào ô "Chấp nhận" hoặc "Bác" nên sẽ chỉ để lại ô ý kiến của tôi và xóa những ô khác

### Phiếu duyệt norm suy ra
- Tôi không thể tick vào ô "Chấp nhận", "Bác" hoặc "Để sau" nên sẽ chỉ để lại ô ý kiến của tôi và xóa những ô khác
- Lý do cho "Bác" hoặc "Để sau" được để trong dấu ngoặc đơn ngay sau ý kiến.

---
