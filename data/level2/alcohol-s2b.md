# Phiếu duyệt — Level 2 bước S2b, nội dung Nghị định 24/2020 điền vào 5 atom mở của Luật 44

- Module: `LexProof/Laws/Level2Fill.lean`, SHA-256 `a1a60fc75eaf0b7039c3fe2f8825cb0bef020680167cc4b98ea92b13caeb52c8` (tính trên nội dung đọc CRLF thành LF, như `pipeline/report.py`)
- Trạng thái: **bản nháp do AI mã hóa, chưa ai duyệt** (2026-11-29). Đây là **bản dịch** một phần Nghị định 24/2020 thành điều kiện;
  theo ranh giới tin cậy (ADR-0011), nó không vào kết luận nào khi chưa được duyệt.
- Bản trích xuất: `24-2020-ND-CP.txt` (SHA-256 `94c2b402…adda`), `44-2019-QH14.txt` (SHA-256 `e0ca5a52…9752`)

Cột «Kết quả»: **khớp** / **không khớp** (ghi lý do) / **không chắc**.

## 1. Atom mới của Nghị định 24/2020 (đều đúng/sai)

| Atom | Chữ của nghị định | Đơn vị | Kết quả |
|---|---|---|---|
| `nd24_tai_tro_tai_dia_diem_dai_hoi_giai_the_thao_khu_vuc_chau_luc_the_gioi_tai_viet_nam` | «quảng cáo rượu, bia của đơn vị tài trợ tại địa điểm diễn ra chương trình đại hội thể thao, giải thi đấu thể thao quy mô khu vực, châu lục hoặc thế giới tổ chức tại Việt Nam» | Điều 5 khoản 1 | |
| `nd24_phat_song_truc_tiep_tren_bao_noi_bao_hinh` | «được phát sóng trực tiếp trên báo nói, báo hình» | Điều 5 khoản 1 | |
| `nd24_kich_thuoc_khong_theo_quy_chuan_ky_thuat_quoc_gia` | «Kích thước biển quảng cáo thực hiện theo quy chuẩn kỹ thuật quốc gia đối với phương tiện quảng cáo» (atom = **không** theo) | Điều 5 khoản 2 điểm a | |
| `nd24_cach_duoi_200m_toi_mam_non_pho_thong_cham_soc_vui_choi_cho_nguoi_chua_du_18` | «Bảo đảm khoảng cách tối thiểu 200m … cơ sở giáo dục mầm non, cơ sở giáo dục phổ thông, cơ sở, khu vực chăm sóc, nuôi dưỡng vui chơi, giải trí dành cho người chưa đủ 18 tuổi» (atom = **dưới** 200 m) | Điều 5 khoản 2 điểm b | |
| `nd24_cach_duoi_100m_toi_giao_duc_nghe_nghiep_dai_hoc` | «tối thiểu 100m … cơ sở giáo dục nghề nghiệp, cơ sở giáo dục đại học» (atom = **dưới** 100 m) | Điều 5 khoản 2 điểm b | |
| `nd24_ngoai_troi_dat_truoc_24_02_2020_hop_dong_con_hieu_luc` | «Trường hợp đã có quảng cáo … đặt trong phạm vi khoảng cách trên trước ngày Nghị định này có hiệu lực thì tiếp tục được thực hiện đến khi hợp đồng … hết hiệu lực» | Điều 5 khoản 2 điểm b | |
| `nd24_canh_bao_co_mot_trong_ba_noi_dung` | «Có một trong các nội dung cảnh báo: "uống rượu, bia có thể gây tai nạn giao thông", "…sức khỏe thai nhi", "người dưới 18 tuổi không được uống rượu, bia"» | Điều 5 khoản 3 điểm a | |
| `nd24_canh_bao_dung_hinh_thuc_theo_phuong_tien` | các điểm b (đọc rõ, tốc độ tương đương), c (chữ tương phản, tối thiểu 10% diện tích; truyền hình: hết chiều ngang), d (tại địa điểm kinh doanh), đ (trường hợp khác: chữ rõ nét); **gộp làm một atom** | Điều 5 khoản 3 điểm b–đ | gộp có chấp nhận được không? |
| `nd24_khong_hien_thi_truoc_khi_khai_bao_tuoi` | «Không hiển thị quảng cáo trước khi người truy cập, tìm kiếm thông tin khai báo tuổi» | Điều 5 khoản 4 điểm a | |
| `nd24_khong_lien_ket_toi_tai_khoan_trang_kenh_chua_du_18` | «Quảng cáo không được liên kết, quảng bá đến các tài khoản người dùng chưa đủ 18 tuổi; các trang, kênh …» | Điều 5 khoản 4 điểm b | |
| `nd24_truc_tuyen_thuc_hien_truoc_24_02_2020_hop_dong_con_hieu_luc` | «Trường hợp quảng cáo … được thực hiện trước khi Nghị định này có hiệu lực chưa đáp ứng … thì tiếp tục được thực hiện đến khi hợp đồng quảng cáo hết hiệu lực» | Điều 5 khoản 4 điểm c | |
| `nd24_co_ung_dung_khai_bao_ten_tuoi_va_thong_tin_nguoi_mua` | «Có ứng dụng khai báo tên, tuổi của người truy cập … khai báo các thông tin về tên, địa chỉ cư trú của người mua, thông tin thanh toán …» | Điều 6 khoản 1 | |
| `nd24_thong_tin_san_pham_khong_lien_ket_toi_tai_khoan_trang_kenh_chua_du_18` | «Thông tin về sản phẩm rượu, bia … không được liên kết, quảng bá đến các tài khoản người dùng chưa đủ 18 tuổi …» | Điều 6 khoản 2 | |
| `nd24_kiem_tra_tuoi_nguoi_nhan_hang_khi_nghi_ngo` | «có trách nhiệm kiểm tra tuổi của người nhận hàng trong trường hợp nghi ngờ về độ tuổi … bảo đảm người nhận hàng phải từ đủ 18 tuổi trở lên» | Điều 6 khoản 3 | |

Atom của `Law44` được dùng lại trong điều kiện điền (đồng nhất khái niệm giữa hai văn bản, **cần duyệt**):
- `do_con_nguong_5_5 = dưới 5,5 độ` cho rượu và `do_con_bia_nguong_5_5 = dưới 5,5 độ` cho bia (như `Law44` dùng cho Điều 12 từ 2026-12-16);
- `loai_do_uong`, `do_con = dưới 15 độ`;
- `la_bien_hieu_cua_co_so_kinh_doanh_ruou_bia` (nguồn trong `Law44`: Điều 13 khoản 2).

Các atom «cơ sở lân cận» của `Law44` (`co_so_lan_can_la_co_so_giao_duc`…) **không** được nối với khoảng cách của nghị định; hai bên là
khái niệm riêng (xem mục 4).

## 2. Năm điều kiện điền

| Atom mở của Luật 44 | Điều kiện điền (nghị định) | Cách đọc cần duyệt |
|---|---|---|
| `thuoc_truong_hop_ngoai_le_khac_theo_quy_dinh_chinh_phu_khung_gio_18_21` (Điều 12 khoản 3 điểm c) | dưới 5,5 độ **và** đơn vị tài trợ tại giải khu vực, châu lục, thế giới tại Việt Nam **và** phát sóng trực tiếp | **Q19**: «bao gồm» là danh sách đủ hay chỉ ví dụ? Mã hóa là danh sách đủ (ít ngoại lệ hơn, nghiêng về báo cấm) |
| `vi_pham_kich_thuoc_khoang_cach_tu_khuon_vien_co_so_lan_can` (Điều 12 khoản 3 điểm d) | khi dưới 5,5 độ: không phải biển hiệu **và** (kích thước không theo quy chuẩn **hoặc** dưới 200 m **hoặc** dưới 100 m) **và** không phải quảng cáo đặt trước 24/02/2020 còn hợp đồng; ngoài phạm vi đó atom **vẫn mở** | chuyển tiếp (đặt trước ngày nghị định có hiệu lực) đọc là «không vi phạm» |
| `quang_cao_co_canh_bao_tac_hai_ruou_bia` (Điều 12 khoản 4) | khi rượu dưới 15 độ hoặc bia: có một trong ba nội dung **và** đúng hình thức theo phương tiện; ngoài phạm vi đó atom **vẫn mở** | gộp các điểm b–đ |
| `co_he_thong_chan_loc_kiem_soat_tuoi_truy_cap` (Điều 12 khoản 5) | (điểm a **và** điểm b) **hoặc** quảng cáo trực tuyến trước 24/02/2020 còn hợp đồng | chuyển tiếp đọc là «đáp ứng» |
| `thuc_hien_bien_phap_ngan_nguoi_chua_du_18_tiep_can_mua_ruou_bia` (Điều 16 khoản 3) | khoản 1 **và** khoản 2 **và** khoản 3 của Điều 6 | khoản 4 (hạn 30/6/2020 cho người bán đã hoạt động) **không mã hóa** |

## 3. Kết quả (định lý trong module)

- `changed`: đúng 9 norm đổi điều kiện: Điều 12 khoản 3 điểm c nhánh (ii), điểm d, khoản 4, khoản 5; bốn norm tương ứng mà Điều 13 kéo
  sang (`13.dan.12.*`, có từ bản sửa Q20); Điều 16 khoản 3.
- `conflict_iff_where_linked`: ở mọi tình huống mà 5 liên kết đúng, các norm đã điền xung đột đúng khi Luật 44 xung đột. Tức là bản đã
  điền là Luật 44 **thu hẹp** về các tình huống khớp nghị định; không thêm, không bớt gì khác.
- `changed_never_conflict`: không norm nào đã điền xung đột với norm nào của module, ở bất kỳ tình huống nào (mọi norm cùng hành vi
  với chúng đều là lệnh cấm). Các cặp norm không đổi là các cặp của `Law44`, đã nhất quán ở đó. Kiểm toàn bộ module đã điền bằng
  `analyzeP` quá chậm (hơn 50 phút) nên không chạy.
- `cases_pass` và `law44_alone_open`: 4 tình huống quảng cáo (F1, F1b, F2, F3). Với **Luật 44 một mình**, cả 4 đều «thiếu dữ liệu» vì
  cần atom mở mà luật giao Chính phủ. **Có nội dung nghị định**, cả 4 được quyết đúng như ca viết, với mọi giá trị của hai atom còn mở
  một phần:

| Ca | Tình huống | Kết quả có nghị định |
|---|---|---|
| F1 | quảng cáo bia 4 độ của đơn vị tài trợ giải châu Á tại Việt Nam, phát trực tiếp lúc 19 giờ, cảnh báo đúng | không norm nào áp dụng (ngoại lệ của khoản 3 điểm c) |
| F1b | như F1 nhưng phát lại | bị cấm (Điều 12 khoản 3 điểm c nhánh (ii)) |
| F2 | biển ngoài trời quảng cáo bia 4 độ, cách trường đại học 80 m | bị cấm (Điều 12 khoản 3 điểm d) |
| F3 | quảng cáo bia 4 độ trên truyền hình, đúng nội dung cảnh báo nhưng chữ dưới 10% diện tích | bị cấm (Điều 12 khoản 4) |

«Không norm nào áp dụng» ở F1 chỉ nói về các norm đã mã hóa, không có nghĩa là hợp pháp.

## 4. Phát hiện phụ: một chỗ có thể thiếu trong bản mã hóa Luật 44 (Level 1)

Nghị định 24/2020 Điều 5 khoản 3 đặt yêu cầu cảnh báo cho «rượu có độ cồn **dưới 15 độ** và bia», rộng hơn tiêu đề Điều 12 Luật 44
(«dưới 5,5 độ»). Đọc lại Luật 44: **Điều 13** viết «Tổ chức, cá nhân thực hiện quảng cáo rượu có độ cồn từ 5,5 độ đến dưới 15 độ và bia
có độ cồn từ 5,5 độ trở lên **phải tuân thủ quy định tại Điều 12** của Luật này».

Trong `Law44`, mọi norm Điều 12 có điều kiện «dưới 5,5 độ» (đọc theo tiêu đề). Câu dẫn chiếu của Điều 13 được ghi là «thuộc phần mã
hóa Điều 12» (`notEncoded`). Kết quả: các lệnh cấm của Điều 12 **không áp dụng** cho quảng cáo rượu 5,5–15 độ và bia từ 5,5 độ trong
bản mã hóa, trái với chữ Điều 13.

Đây là ứng viên **sửa bản mã hóa** (loại (b) của ADR-0034), **đã sửa 2026-12-16** sau khi người duyệt trả lời
**Q20** (`eval/patches/q20/`); hai đoạn trên mô tả bản trước khi sửa. Vì nghị định đúng phạm vi đó, hai atom điền một phần (khoảng cách, cảnh báo) đã được viết sẵn cho cả phần ngoài 5,5 độ.

Giới hạn của việc nối atom: atom khoảng cách của nghị định và atom «cơ sở lân cận» của `Law44` là hai khái niệm riêng, không có ràng
buộc giữa chúng, nên một số tổ hợp không thể xảy ra trong thực tế vẫn được xét. Việc này chỉ có thể làm **thêm** xung đột giả, không che
xung đột thật.

## 5. Câu hỏi

- **Q19.** Nghị định 24/2020 Điều 5 khoản 1: «trường hợp được quảng cáo … bao gồm các quảng cáo … của đơn vị tài trợ …» là danh sách
  đủ, hay chỉ nêu ví dụ?
- **Q20.** Câu «phải tuân thủ quy định tại Điều 12» của Luật 44 Điều 13 có làm các khoản 2–5 của Điều 12 áp dụng cho quảng cáo rượu từ
  5,5 đến dưới 15 độ và bia từ 5,5 độ trở lên không? Nếu có, bản mã hóa `Law44` cần sửa.
- Gộp các điểm b–đ của Điều 5 khoản 3 thành một atom có chấp nhận được không?

## 6. Người duyệt

- Tên: ……………… Ngày: ……………… Đã xem bản nháp của AI trước khi duyệt không: có / không / một phần
