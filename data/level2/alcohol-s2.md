# Phiếu nguồn và phiếu duyệt — Level 2 bước S2, giao diện ủy quyền Luật 44 và Nghị định 24/2020

- Module: `LexProof/Laws/Level2Delegation.lean`, SHA-256 `25f7e944f9f1ae0f4792c032fb9bcbcaac8cb48eb30efc0cd0d48408abd9a568`
  (tính trên nội dung đọc CRLF thành LF, như `pipeline/report.py`). Dùng lại dữ liệu bước S1 (`alcohol-s1.md`).
- Trạng thái: **proposed** (AI lập 2026-11-29; chưa ai duyệt)
- Bản trích xuất được dẫn: `44-2019-QH14.txt` (SHA-256 `e0ca5a52…9752`), `24-2020-ND-CP.txt` (SHA-256 `94c2b402…adda`)

Cột «Kết quả»: **khớp** / **không khớp** (ghi lý do) / **không chắc**. Đối chiếu với PDF gốc trong `data/raw/`.

## 1. Văn bản mới

| # | Dữ liệu | Chữ của văn bản | Nguồn | Kết quả |
|---|---|---|---|---|
| V8 | Nghị định 24/2020/NĐ-CP: Chính phủ ban hành 24/02/2020; bậc 5 (nghị định) | «Hà Nội, ngày 24 tháng 02 năm 2020»; Luật 64/2025 Điều 4 khoản 5 «5. Nghị định, nghị quyết của Chính phủ; …» | `24-2020-ND-CP.txt` dòng 11; xem V7 của `alcohol-s1.md` | |
| V9 | Nghị định 24/2020: hiệu lực từ 24/02/2020, chưa có ngày kết thúc | «Nghị định này có hiệu lực thi hành từ ngày 24 tháng 02 năm 2020.» | Điều 26; dòng 720 | |

## 2. Giao diện: Luật 44 giao Chính phủ (8 chỗ)

Cột «atom giao» là các atom **mở** đã có trong `Law44` mà nội dung nằm ở văn bản được giao. «—» là chỗ giao không gắn với atom nào
đã mã hóa.

| Mã | Đơn vị | Chữ của Luật 44 | Dòng | Atom giao | Kết quả |
|---|---|---|---|---|---|
| L44.9.2 | Điều 9 khoản 2 | «2. Chính phủ quy định trách nhiệm thực hiện thông tin, giáo dục, truyền thông về phòng, chống tác hại của rượu, bia và việc hạn chế sử dụng hình ảnh diễn viên uống rượu, bia trong tác phẩm điện ảnh, sân khấu, truyền hình.» | 189–191 | — | |
| L44.10.7 | Điều 10 khoản 7 | «7. Các địa điểm công cộng theo quy định của Chính phủ.» | 203 | — (khoản này là `notEncoded` trong `Law44`) | |
| L44.12.3.c | Điều 12 khoản 3 điểm c, nhánh (ii) | «… trừ trường hợp quảng cáo có sẵn trong các chương trình thể thao mua bản quyền tiếp sóng trực tiếp từ nước ngoài và trường hợp khác theo quy định của Chính phủ;» | 224–227 | `thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21` | |
| L44.12.6 | Điều 12 khoản 6 | «6. Chính phủ quy định chi tiết điểm d khoản 3, khoản 4 và khoản 5 Điều này.» | 236 | `vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can` (điểm d khoản 3), `quang_cao_co_canh_bao_tac_hai_ruou_bia` (khoản 4), `co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap` (khoản 5) | |
| L44.15.5 | Điều 15 khoản 5 | «5. Chính phủ quy định chi tiết Điều này và quy định việc quản lý kinh doanh rượu có độ cồn dưới 5,5 độ.» | 284–285 | — | |
| L44.16.3 | Điều 16 khoản 3 | «3. Thực hiện biện pháp theo quy định của Chính phủ để ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia.» | 289–290 | `thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia` | |
| L44.26.3 | Điều 26 khoản 3 | «3. Chính phủ quy định nội dung chi, mức chi cho hoạt động phòng, chống tác hại của rượu, bia được ngân sách nhà nước bảo đảm.» | 453–454 | — | |
| L44.28.3 | Điều 28 khoản 3 | «3. Chính phủ quy định về xử phạt vi phạm hành chính trong phòng, chống tác hại của rượu, bia.» | 475–476 | — | |

Tìm bằng `grep` các cụm «Chính phủ quy định», «theo quy định của Chính phủ» trên toàn văn Luật 44. Các câu «hướng dẫn» của Bộ, Ủy ban
nhân dân không phải giao cho Chính phủ, không đưa vào.

## 3. Đơn vị nhận trong Nghị định 24/2020

| Đơn vị | Chữ (tiêu đề hay câu đầu) | Dòng | Nhận | Atom | Kết quả |
|---|---|---|---|---|---|
| Điều 3 | «Điều 3. Địa điểm công cộng không được uống rượu, bia» | 45 | L44.10.7 | — | |
| Điều 4 | «Điều 4. Hạn chế hình ảnh diễn viên uống rượu, bia trong tác phẩm điện ảnh, sân khấu, truyền hình» | 55–56 | L44.9.2 (vế sau) | — | |
| Điều 14 | «Điều 14. Trách nhiệm thực hiện thông tin, giáo dục, truyền thông về phòng, chống tác hại của rượu, bia» | 424–425 | L44.9.2 (vế đầu) | — | |
| Điều 5 khoản 1 | «1. Ngoài trường hợp quy định tại điểm c khoản 3 Điều 12 Luật Phòng, chống tác hại của rượu, bia, trường hợp được quảng cáo rượu, bia có độ cồn dưới 5,5 độ …» | 93–94 | L44.12.3.c | atom ngoại lệ 18–21 giờ | |
| Điều 5 khoản 2 | «2. Quảng cáo rượu, bia có độ cồn dưới 5,5 độ trên phương tiện quảng cáo ngoài trời phải tuân thủ các quy định sau đây:» | 100–101 | L44.12.6 | atom kích thước, khoảng cách | |
| Điều 5 khoản 3 | «3. Quảng cáo rượu có độ cồn dưới 15 độ và bia phải có cảnh báo để phòng, chống tác hại của rượu, bia bảo đảm các quy định sau đây:» | 119–120 | L44.12.6 | atom cảnh báo | |
| Điều 5 khoản 4 | «4. Quảng cáo rượu, bia trên báo điện tử, trang thông tin điện tử, mạng xã hội, … phải có hệ thống …» | 148–149 | L44.12.6 | atom chặn lọc, kiểm soát tuổi | |
| Điều 6 | «Điều 6. Thực hiện biện pháp ngăn ngừa người chưa đủ 18 tuổi tiếp cận, truy cập, tìm kiếm thông tin và mua rượu, bia trong hoạt động bán rượu, bia …» | 169–170 | L44.16.3 | atom biện pháp với người chưa đủ 18 | |
| Điều 7 đến Điều 13 (Chương III) | «Điều 7. Nội dung chi cho hoạt động phòng, chống tác hại của rượu, bia» … «Điều 13. Chi hoạt động của Ban Chỉ đạo …» | 203–411 | L44.26.3 | — | |
| Điều 15 đến Điều 25 (Chương IV, trừ Điều 14) | «Điều 15. Trách nhiệm chung trong quản lý nhà nước …» … «Điều 25. Trách nhiệm quản lý nhà nước của Ủy ban nhân dân các cấp» | 463–621 | **không khớp chỗ giao nào** (Điều 1 của nghị định nêu «trách nhiệm quản lý nhà nước» trong phạm vi quy định chi tiết) | — | |

## 4. Kết quả của module (định lý `timeline_eq`, `unanchored_today`)

Mọi kết quả là **ứng viên**, và «treo» nghĩa là không có văn bản nhận **trong kho** (Luật 44, Nghị định 24/2020, Nghị quyết 66.18,
Luật 64/2025):

| Khoảng | Chỗ giao treo trong kho |
|---|---|
| 01/01/2020 – 23/02/2020 | cả 8 (Luật 44 đã có hiệu lực, Nghị định 24/2020 chưa) |
| 24/02/2020 – 30/6/2026 | L44.15.5, L44.28.3 |
| 01/7/2026 – 28/02/2027 | L44.28.3 (Điều 15, gồm khoản 5, đang bị Nghị quyết 66.18 tạm ngừng) |
| từ 01/3/2027 | L44.15.5, L44.28.3 |

- Không có atom giao nào thiếu nơi nhận, không đơn vị nhận nào ngoài phạm vi được giao hay sai cơ quan ban hành (X6: không có).
- 11 đơn vị (Điều 15–25) báo riêng là «không khớp chỗ giao», **không phải lỗi**: có thể dựa trên thẩm quyền chung của Chính phủ.

## 5. Câu hỏi cho người duyệt

- **Q16.** Nghị định 105/2017/NĐ-CP (sửa bởi Nghị định 17/2020/NĐ-CP) có phải văn bản quy định chi tiết Luật 44 Điều 15 khoản 5 không?
  (Nghị định 105 ban hành năm 2017, trước Luật 44; Nghị định 17/2020 ghi Luật 44 trong phần căn cứ.)
- **Q17.** Văn bản quy định xử phạt mà Luật 44 Điều 28 khoản 3 giao là Nghị định 117/2020/NĐ-CP (tới 14/5/2026) rồi Nghị định 90/2026/NĐ-CP,
  hay còn cả Nghị định 98/2020/NĐ-CP (phần kinh doanh rượu)?
- **Q18.** Nghị định 24/2020 Điều 15–25 (trách nhiệm quản lý nhà nước của các bộ, Ủy ban nhân dân) dựa trên chỗ nào của Luật 44, hay
  trên thẩm quyền chung của Chính phủ?
- Ghi chú (đã xét ở bước S2b, `alcohol-s2b.md`): Nghị định 24/2020 Điều 5 khoản 1 và khoản 2 chỉ nói rượu, bia **dưới 5,5 độ**, khớp
  tiêu đề Luật 44 Điều 12; khoản 3 nói «dưới 15 độ và bia», khớp câu dẫn chiếu của Luật 44 Điều 13 (Q20).

## 6. Người duyệt

- Tên: ……………… Ngày: ……………… Đã xem bản nháp của AI trước khi duyệt không: có / không / một phần
