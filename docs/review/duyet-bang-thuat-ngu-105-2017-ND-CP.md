# Phiếu duyệt bảng thuật ngữ: 105/2017/NĐ-CP

Mỗi hàng là một act (hành vi) hoặc một atom (khái niệm dùng trong điều kiện). Đánh dấu **đúng một** ô bằng cách đổi `☐` thành `☒`. Đừng xóa lựa chọn hay cột nào.

- **Chấp nhận**: giải thích đúng nghĩa của luật, các nguồn đúng, và (với atom có nhãn) các nhãn tách nhau và đủ. Một id dùng ở nhiều điều sẽ là **một** khái niệm: chỉ chấp nhận nếu mọi điều nêu ở «Nguồn» đều nói cùng một thứ.
- **Bác**: sai nghĩa, gộp hai khái niệm khác nhau, hoặc nhãn sai. Phải ghi lý do. Mục bị bác không được dùng nữa.
- **Để sau**: chưa quyết; mục vẫn chưa duyệt và mọi norm dùng nó vẫn bị chặn.

Duyệt bảng đi **trước** phiếu norm: sau khi áp phiếu này, mọi phiếu norm lập trước đó hết hiệu lực (chúng ghim sha256 của bảng).

Bảng thuật ngữ: `data/glossary/105-2017-ND-CP.json`

sha256 bảng thuật ngữ: d79daf57b80fd4abbad472ac51daa1075baa4626afb9adfaeea243f803298538

Người duyệt: Vũ Đức Phong

Ngày duyệt (YYYY-MM-DD): 2026-12-13

## 1. Mục chờ duyệt

| Mã | Loại | Giải thích | Giá trị | Nguồn | Quyết định | Lý do (bắt buộc nếu bác) |
|---|---|---|---|---|---|---|
| T:act:kinh_doanh_ruou | act | kinh doanh rượu nói chung (Điều 1 khoản 1: sản xuất, nhập khẩu, phân phối, bán buôn, bán lẻ, bán tiêu dùng tại chỗ). Dùng khi khoản nói «kinh doanh rượu» chung | — | Điều 4; Điều 7 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:san_xuat_ruou_cong_nghiep | act | sản xuất rượu công nghiệp (trên dây chuyền máy móc, Điều 3 khoản 2) | — | Điều 4; Điều 8 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:san_xuat_ruou_thu_cong_kinh_doanh | act | sản xuất rượu thủ công nhằm mục đích kinh doanh | — | Điều 4; Điều 9 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:san_xuat_ruou_thu_cong_ban_che_bien_lai | act | sản xuất rượu thủ công để bán cho doanh nghiệp có Giấy phép sản xuất rượu công nghiệp để chế biến lại | — | Điều 4; Điều 10 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:phan_phoi_ruou | act | phân phối rượu | — | Điều 4; Điều 11 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:ban_buon_ruou | act | bán buôn rượu | — | Điều 4; Điều 12 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:ban_le_ruou | act | bán lẻ rượu | — | Điều 4; Điều 13; Điều 15 khoản 2; Điều 16 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:ban_ruou_tieu_dung_tai_cho | act | bán rượu tiêu dùng tại chỗ (bán trực tiếp cho người mua để tiêu dùng tại địa điểm bán, Điều 3 khoản 5) | — | Điều 4; Điều 14; Điều 15 khoản 2; Điều 16 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:ban_ruou | act | bán rượu cho một người mua cụ thể (người mua và cách bán là atom); dùng cho các khoản nói ai được bán cho ai | — | Điều 7 khoản 5; Điều 15 khoản 1; Điều 16 khoản 1; Điều 17 khoản 4; Điều 18 khoản 2 điểm b; Điều 30 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:mua_ruou | act | mua rượu (người bán là atom) | — | Điều 15 khoản 3; Điều 15 khoản 4; Điều 18 khoản 1 điểm a; Điều 18 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nhap_khau_ruou | act | nhập khẩu rượu (rượu thành phẩm hay bán thành phẩm là atom) | — | Điều 18 khoản 2 điểm a; Điều 30 khoản 1; Điều 30 khoản 2; Điều 31 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:luu_thong_ruou | act | đưa rượu ra lưu thông trên thị trường (trưng bày, mua, bán, lưu thông, tiêu thụ) | — | Điều 5 khoản 1; Điều 7 khoản 4; Điều 31 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cong_bo_hop_quy_hoac_phu_hop_attp | act | công bố hợp quy (rượu đã có quy chuẩn kỹ thuật) hoặc công bố phù hợp quy định an toàn thực phẩm (chưa có quy chuẩn), và đăng ký bản công bố với cơ quan có thẩm quyền | — | Điều 5 khoản 1; Điều 5 khoản 2; Điều 17 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:dan_tem_ghi_nhan_ruou | act | dán tem và ghi nhãn hàng hóa rượu | — | Điều 6 khoản 1; Điều 17 khoản 1; Điều 30 khoản 3 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:su_dung_nguyen_lieu_san_xuat_ruou | act | dùng cồn, nguyên liệu để sản xuất, pha chế rượu (loại nguyên liệu là atom) | — | Điều 7 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:cho_thue_muon_giay_phep | act | cho thuê, cho mượn Giấy phép kinh doanh rượu | — | Điều 7 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:quang_cao_khuyen_mai_ruou | act | quảng cáo, khuyến mại rượu | — | Điều 7 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:dang_ky_san_xuat_thu_cong_voi_ubnd_xa | act | đăng ký sản xuất rượu thủ công với Ủy ban nhân dân cấp xã | — | Điều 4; Điều 17 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:lam_thu_tuc_cap_phep_thu_cong_kinh_doanh | act | làm thủ tục cấp Giấy phép sản xuất rượu thủ công nhằm mục đích kinh doanh | — | Điều 10 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:xuat_trinh_hop_dong_khi_kiem_tra | act | xuất trình hợp đồng mua bán rượu với doanh nghiệp có giấy phép sản xuất công nghiệp khi bị kiểm tra trong lúc vận chuyển | — | Điều 17 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:niem_yet_ban_sao_giay_phep | act | niêm yết bản sao hợp lệ giấy phép tại các địa điểm bán rượu | — | Điều 18 khoản 1 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:bao_cao_tinh_hinh_kinh_doanh_ruou | act | gửi báo cáo tình hình sản xuất, kinh doanh rượu hằng năm (thời hạn trước 20/01 chưa mã hóa) | — | Điều 15 khoản 6; Điều 16 khoản 4; Điều 18 khoản 1 điểm c; Điều 32 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nop_ho_so_sua_doi_giay_phep | act | gửi hồ sơ đề nghị cấp sửa đổi, bổ sung giấy phép | — | Điều 26 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nop_ho_so_cap_lai_giay_phep | act | nộp hồ sơ đề nghị cấp lại giấy phép do hết hạn (trước khi hết hạn 30 ngày; thời hạn chưa mã hóa) | — | Điều 27 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:nop_lai_giay_phep_bi_thu_hoi | act | nộp bản gốc giấy phép cho cơ quan đã ra quyết định thu hồi (trong 05 ngày làm việc; thời hạn chưa mã hóa) | — | Điều 33 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:act:thu_hoi_giay_phep | act | cơ quan cấp phép thu hồi giấy phép | — | Điều 33 khoản 1; Điều 33 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:loai_chu_the | tình huống | loại tổ chức của người thực hiện | «doanh nghiệp» (Điều 8 khoản 1)<br>«hợp tác xã, liên hiệp hợp tác xã» (Điều 9 khoản 1)<br>«hộ kinh doanh» (Điều 9 khoản 1)<br>«tổ chức, cá nhân khác» (KHÔNG có nguồn — ghi chú: phần bù: không thuộc ba loại trên (ví dụ cá nhân không đăng ký kinh doanh)) | Điều 8 khoản 1; Điều 9 khoản 1; Điều 13 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:duoc_thanh_lap_theo_phap_luat | tình huống | tổ chức được thành lập theo quy định của pháp luật | đúng / sai | Điều 8 khoản 1; Điều 9 khoản 1; Điều 11 khoản 1; Điều 12 khoản 1; Điều 13 khoản 1; Điều 14 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_san_xuat_cong_nghiep | tình huống | có Giấy phép sản xuất rượu công nghiệp | đúng / sai | Điều 4; Điều 10 khoản 1; Điều 30 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_san_xuat_thu_cong_kinh_doanh | tình huống | có Giấy phép sản xuất rượu thủ công nhằm mục đích kinh doanh | đúng / sai | Điều 4; Điều 14 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_phan_phoi | tình huống | có Giấy phép phân phối rượu | đúng / sai | Điều 4; Điều 30 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_ban_buon | tình huống | có Giấy phép bán buôn rượu | đúng / sai | Điều 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_ban_le | tình huống | có Giấy phép bán lẻ rượu | đúng / sai | Điều 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_giay_phep_ban_tieu_dung_tai_cho | tình huống | có Giấy phép bán rượu tiêu dùng tại chỗ | đúng / sai | Điều 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dung_noi_dung_giay_phep | tình huống | việc kinh doanh đúng với nội dung ghi trong giấy phép (địa bàn, loại rượu, nhà cung cấp…) | đúng / sai | Điều 7 khoản 1; Điều 18 khoản 1 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:da_dang_ky_voi_ubnd_xa | tình huống | đã đăng ký sản xuất rượu thủ công với Ủy ban nhân dân cấp xã | đúng / sai | Điều 4; Điều 17 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguoi_mua | tình huống | người mua rượu | «thương nhân có giấy phép phân phối, bán buôn, bán lẻ hoặc bán tiêu dùng tại chỗ» (Điều 15 khoản 1)<br>«thương nhân mua rượu để xuất khẩu» (Điều 15 khoản 1)<br>«doanh nghiệp có Giấy phép sản xuất rượu công nghiệp» (Điều 30 khoản 1)<br>«người tiêu dùng mua trực tiếp» (Điều 18 khoản 4 điểm b)<br>«tổ chức, cá nhân khác» (KHÔNG có nguồn — ghi chú: phần bù: người mua không thuộc các loại trên) | Điều 15 khoản 1; Điều 17 khoản 4; Điều 18 khoản 2 điểm b; Điều 30 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_hop_dong_mua_ban_che_bien_lai | tình huống | có hợp đồng mua bán rượu với doanh nghiệp có Giấy phép sản xuất rượu công nghiệp để chế biến lại | đúng / sai | Điều 10 khoản 1; Điều 17 khoản 2; Điều 17 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:kenh_ban | tình huống | cách bán rượu | «trực tiếp tại địa điểm kinh doanh» (Điều 18 khoản 4 điểm b)<br>«qua mạng Internet» (Điều 7 khoản 5)<br>«bằng máy bán hàng tự động» (Điều 7 khoản 5)<br>«cách khác» (KHÔNG có nguồn — ghi chú: phần bù) | Điều 7 khoản 5; Điều 18 khoản 4 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:tai_dia_diem_kinh_doanh_cua_minh | tình huống | việc bán diễn ra tại địa điểm kinh doanh của chính thương nhân | đúng / sai | Điều 15 khoản 2; Điều 16 khoản 2; Điều 18 khoản 2 điểm d; Điều 18 khoản 4 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trong_dia_ban_duoc_cap_phep | tình huống | việc bán diễn ra trong địa bàn tỉnh, thành phố mà giấy phép cho phép | đúng / sai | Điều 18 khoản 2 điểm b; Điều 18 khoản 2 điểm d; Điều 18 khoản 3 điểm b; Điều 18 khoản 3 điểm d | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_do_minh_san_xuat | tình huống | rượu được bán là rượu do chính người bán sản xuất | đúng / sai | Điều 15 khoản 1; Điều 15 khoản 2; Điều 16 khoản 1; Điều 16 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:tuoi_nguoi_mua | tình huống | tuổi của người mua | «dưới 18 tuổi» (Điều 7 khoản 5)<br>«từ đủ 18 tuổi trở lên» (KHÔNG có nguồn — ghi chú: phần bù của «dưới 18 tuổi») | Điều 7 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:do_con | tình huống | nồng độ cồn của rượu | «dưới 15 độ» (KHÔNG có nguồn — ghi chú: phần bù của «từ 15 độ trở lên»)<br>«từ 15 độ trở lên» (Điều 7 khoản 5) | Điều 7 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_ban_thanh_pham | tình huống | rượu là rượu bán thành phẩm (chưa hoàn thiện, làm nguyên liệu, Điều 3 khoản 4) | đúng / sai | Điều 3 khoản 4; Điều 6 khoản 2; Điều 30 khoản 1; Điều 30 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_nhap_khau | tình huống | rượu là rượu nhập khẩu | đúng / sai | Điều 6 khoản 1; Điều 6 khoản 2; Điều 30 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:muc_dich_san_xuat_ruou_thanh_pham | tình huống | rượu bán thành phẩm được mua hoặc nhập để sản xuất rượu thành phẩm | đúng / sai | Điều 15 khoản 3; Điều 30 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:da_co_quy_chuan_ky_thuat | tình huống | loại rượu đã có quy chuẩn kỹ thuật | đúng / sai | Điều 5 khoản 1; Điều 5 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:da_cong_bo_va_dang_ky | tình huống | đã công bố (hợp quy hoặc phù hợp an toàn thực phẩm) và đăng ký bản công bố | đúng / sai | Điều 5 khoản 1; Điều 5 khoản 2; Điều 30 khoản 3 điểm b | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_tem_nhan_dung_quy_dinh | tình huống | rượu có tem, nhãn đúng quy định | đúng / sai | Điều 6 khoản 1; Điều 7 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_khong_dat_chat_luong | tình huống | rượu không bảo đảm tiêu chuẩn, chất lượng, an toàn thực phẩm | đúng / sai | Điều 7 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_khong_ro_nguon_goc | tình huống | rượu không có nguồn gốc, xuất xứ rõ ràng | đúng / sai | Điều 7 khoản 4; Điều 18 khoản 1 điểm a | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nguyen_lieu_bi_cam | tình huống | nguyên liệu là cồn thực phẩm không đạt quy chuẩn, cồn công nghiệp hoặc nguyên liệu bị cấm khác | đúng / sai | Điều 7 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:nhap_de_cong_bo_hop_quy | tình huống | rượu được nhập khẩu để làm thủ tục cấp Giấy tiếp nhận bản công bố hợp quy / phù hợp an toàn thực phẩm | đúng / sai | Điều 31 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dung_tich_khong_qua_3_lit_moi_nhan | tình huống | tổng dung tích nhập không quá 03 lít trên một nhãn rượu | đúng / sai | Điều 31 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:qua_cua_khau_quoc_te | tình huống | rượu nhập khẩu qua cửa khẩu quốc tế | đúng / sai | Điều 30 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:trai_quy_dinh_quang_cao_khuyen_mai | tình huống | việc quảng cáo, khuyến mại trái quy định của pháp luật (nội dung do văn bản khác quy định) | đúng / sai | Điều 7 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dien_tich_kho | tình huống | tổng diện tích sàn kho hàng thương nhân có quyền sử dụng hợp pháp | «dưới 50 m2» (KHÔNG có nguồn — ghi chú: phần bù của «từ 50 m2 trở lên» (Điều 12 khoản 2))<br>«từ 50 m2 đến dưới 150 m2» (Điều 12 khoản 2)<br>«từ 150 m2 trở lên» (Điều 11 khoản 2) | Điều 11 khoản 2; Điều 12 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_ban_he_thong_phan_phoi_tu_2_tinh | tình huống | hệ thống phân phối trên địa bàn từ 02 tỉnh trở lên, mỗi tỉnh có ít nhất 01 thương nhân bán buôn | đúng / sai | Điều 11 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:he_thong_ban_buon_it_nhat_3_ban_le | tình huống | hệ thống bán buôn trong tỉnh đặt trụ sở với ít nhất 03 thương nhân bán lẻ | đúng / sai | Điều 12 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:co_van_ban_gioi_thieu_nha_cung_cap | tình huống | có văn bản giới thiệu hoặc hợp đồng nguyên tắc của nhà cung cấp rượu | đúng / sai | Điều 11 khoản 5; Điều 12 khoản 5; Điều 13 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dia_diem_kinh_doanh_co_dinh | tình huống | có quyền sử dụng hợp pháp địa điểm kinh doanh cố định, địa chỉ rõ ràng | đúng / sai | Điều 13 khoản 2; Điều 14 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:dap_ung_attp_moi_truong_pccc | tình huống | bảo đảm các điều kiện về an toàn thực phẩm, bảo vệ môi trường, phòng cháy chữa cháy theo quy định (nội dung do văn bản khác quy định) | đúng / sai | Điều 8 khoản 3; Điều 8 khoản 4; Điều 11 khoản 6; Điều 12 khoản 6; Điều 13 khoản 5; Điều 14 khoản 4 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ruou_tai_cho_do_thuong_nhan_co_phep_cung_cap | tình huống | rượu bán tiêu dùng tại chỗ được cung cấp bởi thương nhân có giấy phép sản xuất, phân phối, bán buôn hoặc bán lẻ | đúng / sai | Điều 14 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:tu_san_xuat_de_ban_tai_cho | tình huống | thương nhân tự sản xuất rượu để bán tiêu dùng tại chỗ | đúng / sai | Điều 14 khoản 5 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ban_cho_dn_che_bien_lai | tình huống | tổ chức, cá nhân sản xuất rượu thủ công có bán rượu cho doanh nghiệp có Giấy phép sản xuất rượu công nghiệp | đúng / sai | Điều 10 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:bi_kiem_tra_khi_van_chuyen | tình huống | đang vận chuyển rượu đến nơi tiêu thụ và bị cơ quan có thẩm quyền kiểm tra | đúng / sai | Điều 17 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:ly_do_thu_hoi | tình huống | căn cứ thu hồi giấy phép theo Điều 33 khoản 1 | «giả mạo hồ sơ» (Điều 33 khoản 1 điểm a)<br>«không còn đáp ứng hoặc không thực hiện đúng điều kiện» (Điều 33 khoản 1 điểm b)<br>«chấm dứt hoạt động» (Điều 33 khoản 1 điểm c)<br>«cấp không đúng thẩm quyền» (Điều 33 khoản 1 điểm d)<br>«không hoạt động 12 tháng liên tục» (Điều 33 khoản 1 điểm đ)<br>«vi phạm Điều 7» (Điều 33 khoản 1 điểm e)<br>«không có căn cứ nào» (KHÔNG có nguồn — ghi chú: phần bù) | Điều 33 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:noi_dung_giay_phep_thay_doi | tình huống | có thay đổi nội dung của giấy phép | đúng / sai | Điều 26 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:giay_phep_sap_het_han | tình huống | giấy phép sắp hết thời hạn hiệu lực và thương nhân muốn tiếp tục | đúng / sai | Điều 27 khoản 1 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:da_nhan_quyet_dinh_thu_hoi | tình huống | thương nhân đã nhận quyết định thu hồi giấy phép | đúng / sai | Điều 33 khoản 3 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:day_chuyen_dap_ung_quy_mo | tham số | dây chuyền, thiết bị, quy trình công nghệ «đáp ứng quy mô dự kiến sản xuất» (khái niệm mở) | đúng / sai | Điều 8 khoản 2 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |
| T:atom:can_bo_ky_thuat_phu_hop | tham số | cán bộ kỹ thuật có trình độ, chuyên môn «phù hợp» với ngành, nghề sản xuất rượu (khái niệm mở) | đúng / sai | Điều 8 khoản 6 | [x] ☐ Chấp nhận<br>☐ Bác<br>☐ Để sau |  |

## 2. Đã quyết trước đây (chỉ để đọc)

- (không có)
