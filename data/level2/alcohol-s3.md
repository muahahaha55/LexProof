# Phiếu nguồn và phiếu duyệt — Level 2, ca C24 theo các cách đọc (bước S3)

- Module: `LexProof/Laws/Level2C24.lean`, SHA-256 `4d0eb5d91ca076ce45990ac870f9e9cebdacd0726c225154e1765986874b845c` (tính trên nội dung đọc CRLF thành LF, như `pipeline/report.py`).
  Dùng lại dữ liệu bước S1 (`alcohol-s1.md`).
- Trạng thái: **proposed** (AI lập 2026-11-30; chưa ai duyệt). **Nhãn phạm vi ở mục 3 là giả định để hỏi chuyên gia, không phải dữ liệu.**
- Bản trích xuất: `206-2025-QH15.txt` (SHA-256 `bb02de09…5df0`), `66.18-2026-NQ-CP.txt` (SHA-256 `dc1f542b…e19c`)

Cột «Kết quả»: **khớp** / **không khớp** (ghi lý do) / **không chắc**.

## 1. Vì sao cần bước này

Bước S1 lấy việc Nghị quyết 66.18 «không thực hiện» các quy định của Luật 44 **đúng như nghị quyết tự nói**. Nhưng nghị quyết của
Chính phủ (bậc 5) tác động lên luật (bậc 2): theo Luật 64/2025 Điều 58 khoản 3, văn bản có hiệu lực cao hơn được áp dụng, trừ khi Quốc
hội quy định khác (khoản 6). Nghị quyết 66.18 ghi căn cứ Nghị quyết 206/2025/QH15, mà Điều 4 khoản 2 cho Chính phủ điều chỉnh một số quy
định của luật trong một thời hạn, trừ các lĩnh vực ở Điều 1 khoản 2. Kết quả của S1 vì vậy chỉ đúng dưới một cách đọc.

## 2. Dữ liệu mới

| # | Dữ liệu | Chữ của văn bản | Nguồn | Kết quả |
|---|---|---|---|---|
| V10 | Nghị quyết 206/2025/QH15: Quốc hội, bậc 2; thông qua 24/6/2025; hiệu lực `[24/6/2025, 01/3/2027)` | «Nghị quyết này có hiệu lực thi hành từ ngày được thông qua đến hết ngày 28 tháng 02 năm 2027.»; «… thông qua ngày 24 tháng 6 năm 2025.» | Điều 7 khoản 1, dòng 297–298; dòng 314 | |
| T1 | Trao quyền: Chính phủ được điều chỉnh văn bản bậc 2 (luật, nghị quyết của Quốc hội) trong `[24/6/2025, 01/3/2027)` | «2. Trong thời gian luật, nghị quyết của Quốc hội chưa được sửa đổi, bổ sung, thay thế …, Chính phủ được ban hành nghị quyết quy phạm pháp luật để điều chỉnh một số quy định của luật, nghị quyết …» | Điều 4 khoản 2, dòng 92 | điều kiện «trong thời gian luật chưa được sửa» không mã hóa riêng; lấy cửa sổ bằng hiệu lực của Nghị quyết 206 |
| T2 | Lĩnh vực loại trừ (5 nhãn) | «2. Đối với những nội dung về quyền con người, quyền và nghĩa vụ cơ bản của công dân mà theo Hiến pháp phải do luật định; việc hạn chế quyền con người, quyền công dân; tội phạm và hình phạt; tố tụng tư pháp; nguyên tắc cơ bản về tổ chức bộ máy thì không áp dụng phương án … tại khoản 2 và khoản 3 Điều 4» | Điều 1 khoản 2, dòng 33 | |
| T3 | Điều kiện ngoài văn bản (4 mục, công cụ không kiểm) | Điều 4 khoản 2 (báo cáo Ủy ban Thường vụ Quốc hội, Quốc hội), điểm a, điểm b; Điều 5 khoản 2 (Hội đồng thẩm định độc lập) | Điều 4, Điều 5 | |
| B1 | Nghị quyết 66.18 có căn cứ Nghị quyết 206/2025/QH15 | «Căn cứ Nghị quyết số 206/2025/QH15 của Quốc hội về cơ chế đặc biệt xử lý khó khăn, vướng mắc do quy định của pháp luật;» | phần căn cứ, `66.18-2026-NQ-CP.txt` dòng 22–23 | |

## 3. Nhãn phạm vi: ba giả định (không chọn cái nào)

| Giả định | Luật 44 Điều 5 khoản 11 nhánh (i) | Luật 44 Điều 15 |
|---|---|---|
| `businessOnly` | «điều kiện kinh doanh» | «điều kiện kinh doanh» |
| `basicRight` | «điều kiện kinh doanh» và «quyền con người, quyền và nghĩa vụ cơ bản của công dân phải do luật định» (lĩnh vực loại trừ) | «điều kiện kinh doanh» |
| `none_` | không nhãn | không nhãn |

Người duyệt chọn (hay sửa) nhãn khi trả lời **Q15**. Khi có nhãn đã duyệt, bảng mục 4 chỉ còn một hàng.

## 4. Kết quả: quy định cấm kinh doanh rượu không giấy phép (Luật 44 Điều 5 khoản 11 nhánh (i)) có hiệu lực ngày 01/8/2026 không?

Định lý `c24_table` và `standing_table`. Ba cách đọc:
- `asStated`: lấy việc tạm ngừng đúng như Nghị quyết 66.18 nói (= bước S1);
- `authorizedOnly`: văn bản dưới chỉ tác động lên văn bản trên khi có căn cứ trao quyền khớp (đúng cơ quan, đúng thời hạn, đúng bậc,
  không rơi vào lĩnh vực loại trừ), và khi đó **kèm các điều kiện ngoài văn bản chưa kiểm**;
- `strict`: văn bản dưới không bao giờ tác động lên văn bản trên (chỉ M1).

| Giả định nhãn | `asStated` | `authorizedOnly` | `strict` |
|---|---|---|---|
| `businessOnly` | không có hiệu lực | **không có hiệu lực, có điều kiện** (4 điều kiện T3 chưa kiểm) | có hiệu lực |
| `basicRight` | không có hiệu lực | **có hiệu lực** (trao quyền không phủ lĩnh vực loại trừ) | có hiệu lực |
| `none_` | không có hiệu lực | **không biết** (không kiểm được lĩnh vực loại trừ) | có hiệu lực |

Trước 01/7/2026 và từ 01/3/2027: quy định có hiệu lực với mọi cách đọc, mọi giả định nhãn (`c24_outside`). Giữa các mốc 01/7/2026 và
01/3/2027 kết quả không đổi (L2-a cho mọi cách đọc, `sliceAtR_congr`).

Công cụ **không** chọn hàng hay cột nào, và không nói Nghị quyết 66.18 hợp pháp hay không.

## 5. Ảnh hưởng tới kết quả bước S1

`sunset_back` và `c24_*` của `Level2Alcohol.lean` là kết quả dưới cách đọc `asStated`. Phiếu `alcohol-s1.md` đã thêm ghi chú này.

## 6. Người duyệt

- Tên: ……………… Ngày: ……………… Đã xem bản nháp của AI trước khi duyệt không: có / không / một phần
