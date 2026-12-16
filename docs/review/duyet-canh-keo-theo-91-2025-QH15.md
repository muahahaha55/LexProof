# Phiếu duyệt cạnh kéo theo: 91/2025/QH15

Mỗi hàng là một **cách đọc**: «làm việc ở cột A thì nhất thiết cũng làm việc ở cột B» (ADR-0029). Luật không viết thẳng các câu này. Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`; đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: trong mọi tình huống luật nói tới, ai làm A thì cũng làm B.
- **Bác**: có tình huống làm A mà không làm B, hoặc hai việc không liên quan. Phải ghi lý do.
- **Để sau**: chưa quyết.

Một cạnh được chấp nhận sẽ làm lệnh cấm B áp cho A, và nghĩa vụ A kéo theo nghĩa vụ B. Một cạnh sai tạo xung đột giả; thiếu một cạnh có thể che xung đột thật.

Tệp cạnh: `data/edges/91-2025-QH15.json`

sha256 tệp cạnh: 7aca403a44abf8d03a2fb42ad6dc6fffcc05ef345cccaaa7cdea551519f12392

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-12-16

| Mã | A (làm việc này) | B (thì cũng làm việc này) | Nguồn | Cách đọc | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| E:E1 | `thu_thap_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «thu thập» là một hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E2 | `phan_tich_tong_hop_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «phân tích, tổng hợp» là hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E3 | `chinh_sua_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «chỉnh sửa» là hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E4 | `xoa_huy_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «xóa, hủy» là hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E5 | `cung_cap_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «cung cấp» là hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E6 | `cong_khai_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «công khai» là hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E7 | `chuyen_giao_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 2 khoản 6 | Điều 2 khoản 6 kể «chuyển giao» là hoạt động xử lý dữ liệu cá nhân. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E8 | `xu_ly_du_lieu_de_kinh_doanh_dich_vu_quang_cao` | `xu_ly_du_lieu_ca_nhan` | Điều 28 khoản 3 | Điều 28 khoản 3 gọi chính việc này là «xử lý dữ liệu cá nhân của khách hàng để kinh doanh dịch vụ quảng cáo». (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E9 | `chuyen_du_lieu_ca_nhan_xuyen_bien_gioi` | `xu_ly_du_lieu_ca_nhan` | Điều 20 khoản 1 | Chuyển dữ liệu ra hệ thống hay người ở nước ngoài là «hoạt động khác tác động đến dữ liệu cá nhân» (Điều 2 khoản 6); điểm c của Điều 20 khoản 1 nói thẳng là «để xử lý». KÉM CHẮC với điểm a, b: luật không gọi chúng là xử lý. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E10 | `tai_nhan_dang_du_lieu_ca_nhan` | `xu_ly_du_lieu_ca_nhan` | Điều 14 khoản 6 điểm b | Tái nhận dạng là tác động lên dữ liệu đã khử nhận dạng để nó lại xác định được người: một «hoạt động khác tác động đến dữ liệu cá nhân» (Điều 2 khoản 6). (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E11 | `khoi_phuc_du_lieu_da_xoa_huy` | `xu_ly_du_lieu_ca_nhan` | Điều 14 khoản 4 | Khôi phục dữ liệu đã xóa, hủy là «hoạt động khác tác động đến dữ liệu cá nhân» (Điều 2 khoản 6). (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E12 | `cham_diem_xep_hang_tin_dung` | `xu_ly_du_lieu_ca_nhan` | Điều 27 khoản 1 điểm b | Dùng thông tin tín dụng của chủ thể để chấm điểm, xếp hạng là phân tích, tổng hợp dữ liệu cá nhân, tức là xử lý. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E13 | `theo_doi_dinh_vi` | `thu_thap_du_lieu_ca_nhan` | Điều 31 khoản 3 điểm a | Theo dõi định vị là thu được dữ liệu vị trí cá nhân (Điều 31 khoản 1 định nghĩa), tức là thu thập. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E14 | `theo_doi_hoat_dong_nguoi_dung` | `thu_thap_du_lieu_ca_nhan` | Điều 29 khoản 4 | Điều 28 khoản 8 điểm a nói «thu thập dữ liệu cá nhân thông qua việc theo dõi»: theo dõi hoạt động người dùng là một cách thu thập. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E15 | `nghe_len_ghi_am_doc_tin_nhan` | `thu_thap_du_lieu_ca_nhan` | Điều 29 khoản 5 | Nghe lén, ghi âm cuộc gọi, đọc tin nhắn là lấy được nội dung gắn với một người: một cách thu thập. KÉM CHẮC: nội dung cuộc gọi có phải luôn là dữ liệu cá nhân không thì luật không nói. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E16 | `ghi_am_ghi_hinh_noi_cong_cong` | `thu_thap_du_lieu_ca_nhan` | Điều 32 khoản 1 | Điều 32 khoản 1 nói «xử lý dữ liệu cá nhân thu được từ hoạt động ghi âm, ghi hình»: ghi âm, ghi hình là thu thập. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E17 | `tiep_nhan_du_lieu_ca_nhan` | `thu_thap_du_lieu_ca_nhan` | Điều 37 khoản 2 điểm a | Bên xử lý tiếp nhận dữ liệu từ bên kiểm soát là có được dữ liệu, gần với thu thập. KÉM CHẮC: luật dùng hai chữ khác nhau («tiếp nhận», «thu thập») có thể có chủ ý. (đề xuất bởi Claude (AI), 2026-12-10) | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| E:E18 | `mua_ban_du_lieu_ca_nhan` | `chuyen_giao_du_lieu_ca_nhan` | Điều 17 khoản 2 | Bán dữ liệu là chuyển dữ liệu cho người khác. KÉM CHẮC: Điều 17 khoản 2 tách hai khái niệm (chuyển giao trong các trường hợp khoản 1 «không được xác định là mua, bán»), có thể luật coi «chuyển giao» là một chế định riêng chứ không phải mọi việc đưa dữ liệu đi. Đây là câu hỏi (a) đã gửi người duyệt ở phiếu bảng thuật ngữ. (đề xuất bởi Claude (AI), 2026-12-10) | ☐ Chấp nhận<br>[x] ☐ Bác<br>☐ Để sau |chuyển giao và mua bán là 2 khái niệm riêng |
