# Phiếu nguồn và phiếu duyệt — Level 2 bước S1, cụm rượu, bia

- Module: `LexProof/Laws/Level2Alcohol.lean`, SHA-256 `a329be9478973f1628836c42be6e5a9dfd9483b6058d4a4cd30c86c5e3f803d2` (tính trên nội dung đọc CRLF thành LF, như `pipeline/report.py`)
- Trạng thái: **proposed** (AI lập 2026-11-29; thêm Q-III và A-III 2026-12-08 theo ADR-0037 (Accepted); chưa ai duyệt)
- Bản trích xuất được dẫn (SHA-256): `44-2019-QH14.txt` `e0ca5a52…9752`; `64-2025-QH15.txt` `0aa5209e…4eda3`;
  `87-2025-QH15.txt` `bcd20f8e…2559`; `66.18-2026-NQ-CP.txt` `dc1f542b…e19c` (đầy đủ trong `data/README.md`)

Cột «Kết quả» để người duyệt ghi: **khớp** / **không khớp** (ghi lý do) / **không chắc**. Đối chiếu với PDF gốc trong `data/raw/`.

## 1. Văn bản

| # | Dữ liệu trong module | Chữ của văn bản (nguyên văn) | Nguồn | Kết quả |
|---|---|---|---|---|
| V1 | Luật 44/2019/QH14: ban hành 14/6/2019 | «kỳ họp thứ 7 thông qua ngày 14 tháng 6 năm 2019.» | `44-2019-QH14.txt` dòng 650 | |
| V2 | Luật 44/2019/QH14: hiệu lực từ 01/01/2020, chưa có ngày kết thúc | «1. Luật này có hiệu lực thi hành từ ngày 01 tháng 01 năm 2020.» | Điều 36 khoản 1; dòng 642 | |
| V3 | Nghị quyết 66.18/2026/NQ-CP: ban hành 18/5/2026 | «Hà Nội, ngày 18 tháng 5 năm 2026» | đầu văn bản; `66.18-2026-NQ-CP.txt` dòng 13 | |
| V4 | Nghị quyết 66.18: hiệu lực `[01/7/2026, 01/3/2027)` | «1. Nghị quyết này có hiệu lực thi hành từ ngày 01 tháng 7 năm 2026 đến hết ngày 28 tháng 02 năm 2027 trừ trường hợp quy định tại khoản 2, khoản 4 Điều này.» | Điều 7 khoản 1; dòng 201–202 | |
| V5 | Luật 64/2025/QH15: ban hành 19/02/2025 | «Kỳ họp bất thường lần thứ 9 thông qua ngày 19 tháng 02 năm 2025.» | `64-2025-QH15.txt` dòng 2214 | |
| V6 | Luật 64/2025/QH15: hiệu lực từ 01/4/2025 | «1. Luật này có hiệu lực thi hành từ ngày 01 tháng 4 năm 2025, trừ trường hợp quy định tại khoản 2 Điều này.» | Điều 71 khoản 1; dòng 2160–2161 | |
| V7 | Bậc: luật = 2, nghị quyết của Chính phủ = 5 (số nhỏ là bậc cao) | «2. Bộ luật, luật (sau đây gọi chung là luật), nghị quyết của Quốc hội.» … «5. Nghị định, nghị quyết của Chính phủ; …» | Luật 64/2025 Điều 4 khoản 2, khoản 5, bản thay bởi Luật 87/2025 Điều 1 khoản 1; `87-2025-QH15.txt` dòng 27, 37 | câu hỏi **Q14**: thứ tự danh sách có phải thứ bậc không |

Ghi chú V4: khoản 2 Điều 7 (một số phần có hiệu lực từ 20/5/2026) không chạm hai mục dưới; khoản 4 (hết hiệu lực sớm) **không mã
hóa**, xem mục 3.

## 2. Quan hệ

| # | Dữ liệu trong module | Chữ của văn bản (nguyên văn) | Nguồn | Kết quả |
|---|---|---|---|---|
| Q-I | Nghị quyết 66.18 **tạm ngừng** Luật 44 Điều 5 khoản 11 **nhánh (i)** trong `[01/7/2026, 01/3/2027)` | «I. Không thực hiện quy định “Kinh doanh rượu không có giấy phép hoặc không đăng ký” tại khoản 11 Điều 5 Luật Phòng chống tác hại rượu, bia số 44/2019/QH14;» | Phụ lục I.2, Mục 3, Tiểu mục 3.2, phần B, mục I; `66.18-2026-NQ-CP.txt` dòng 1580–1582 (Công báo tr. 35) | cách đọc: cụm từ được trích là nhánh (i) của khoản 11 theo ký hiệu của dự án |
| Q-II | Nghị quyết 66.18 **tạm ngừng** Luật 44 **Điều 15** (mọi norm đã mã hóa của Điều 15) trong cùng khoảng | «II. Không thực hiện điều kiện quy định tại Điều 15 Luật Phòng chống tác hại rượu, bia số 44/2019/QH14;» | như trên, mục II; dòng 1585–1586 (tr. 36) | cách đọc **chưa chắc**: «điều kiện quy định tại Điều 15» có gồm mọi khoản của Điều 15 không |
| Q-III | Nghị quyết 66.18 **tạm ngừng cụm từ** «Đáp ứng quy định tại khoản 4, khoản 5 Điều 15» trong Luật 44 Điều 16 **khoản 1**, cùng khoảng; khoản 1 vẫn có hiệu lực | «III. Không thực hiện quy định “Đáp ứng quy định tại khoản 4, khoản 5 Điều 15” tại khoản 1 Điều 16 Luật Phòng chống tác hại rượu, bia số 44/2019/QH14;» | như trên, mục III; dòng 1588–1589 | |
| A-III | **Cách đọc** Q-III cho norm `Điều 16:16.1`: atom «đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18» được thay bằng atom mới `l2_dap_ung_quy_dinh_dieu_18` («đáp ứng quy định tại Điều 18»). Trong khoảng tạm ngừng: cấm bán qua thương mại điện tử khi **không đáp ứng Điều 18**; ngoài khoảng: như cũ | Luật 44 Điều 16 khoản 1: «Đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật này.» | `44-2019-QH14.txt` dòng 287; định lý `c161_over_time` | giả định: atom cũ đúng khi và chỉ khi cả hai phần đúng |

Khoảng tạm ngừng lấy bằng khoảng hiệu lực của Nghị quyết 66.18 (V4), vì Phụ lục không nêu ngày riêng cho hai mục này và Điều 7 khoản 2
không nhắc Tiểu mục 3.2.

## 3. Không mã hóa (mỗi mục có thể làm kết quả sai so với thực tế)

| Mục | Lý do |
|---|---|
| Cách đọc «chỉ khi có căn cứ», «chặt» cho Q-III | `Verify/Standing.lean` chưa áp cho tạm ngừng một phần; phép thay luôn áp như văn bản ghi |
| Nghị quyết 66.18 Điều 7 khoản 4; Nghị quyết 206/2025/QH15 Điều 7 khoản 2 | hết hiệu lực sớm khi có văn bản thay thế; kho chưa có văn bản đó |
| Nghị quyết 66.18 Điều 7 khoản 3 (ưu tiên) | thuộc bước S3 |

## 4. Kết quả của module (để người duyệt biết mình đang duyệt cái gì)

- Norm Điều 5:5.11.i có hiệu lực ngày 30/6/2026, không có hiệu lực ngày 01/7/2026 và ngày 28/02/2027, có hiệu lực lại ngày
  01/3/2027 (định lý `c24_before`, `c24_first_day`, `c24_last_day`, `c24_after`).
- Khi Nghị quyết 66.18 hết hạn, 9 norm trở lại hiệu lực: Điều 5:5.11.i và 8 norm của Điều 15 (`sunset_back`).
- Đây chỉ là việc norm nào **có hiệu lực**; chưa nói hành vi nào bị cấm hay được phép trong khoảng đó (cần S3).

## 5. Lưu ý thêm 2026-11-30

Các kết quả ở mục 4 coi việc tạm ngừng có hiệu lực **đúng như Nghị quyết 66.18 tự nói** (cách đọc `asStated`). Nghị quyết của Chính
phủ tác động lên luật chỉ có hiệu lực theo căn cứ trao quyền của Nghị quyết 206/2025/QH15; kết quả theo từng cách đọc ở
`alcohol-s3.md`. Module của phiếu này không đổi.

## 6. Người duyệt

- Tên: ……………… Ngày: ……………… Đã xem bản nháp của AI trước khi duyệt không: có / không / một phần
