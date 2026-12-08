# Việc cần người — danh sách gộp (cập nhật 2026-11-30)

Tệp này gom **mọi việc đang chờ người** của Level 1 và Level 2, chia theo vai, theo thứ tự nên làm. AI không làm được các việc này:
chúng là bằng chứng duy nhất cho độ trung thực (G2) và cho đáp án chuẩn (FR12). Quy tắc vai ở `docs/conventions.md` mục 8:

- **Người duyệt** (đã thấy bản nháp AI, ví dụ Phong): đối chiếu dữ liệu với chữ văn bản, trả lời câu hỏi cách đọc. Không làm người
  gán nhãn độc lập, không phân xử bất đồng giữa người gán nhãn.
- **Người gán nhãn độc lập** (A1, A2): chưa từng xem kho mã, phiếu duyệt hay bản nháp AI. Trả lời tình huống để làm đáp án chuẩn.
- **Người phụ trách dự án** (bạn): chọn người, gửi gói tài liệu, thu kết quả, quyết những việc ghi ở mục 3.

Thời gian ghi trong bảng là **ước lượng chưa đo**; người làm ghi giờ thật.

## 1. Người duyệt (Phong; người duyệt thứ hai nếu có)

Làm theo thứ tự. Mỗi việc có tệp riêng; kết quả ghi thẳng vào tệp đó (phần «Người duyệt» cuối tệp) hoặc vào
`docs/review/ket-qua-doi-chieu-TEN-NGAY.md`.

| # | Việc | Tệp | Mở khóa cái gì | Ước lượng |
|---|---|---|---|---|
| R1 | Trả lời **Q15, Q11** (Nghị quyết 66.18 có được tạm ngừng Luật 44 Điều 5 khoản 11 không: phạm vi ưu tiên, phạm vi được trao quyền của Nghị quyết 206) | `huong-dan-doi-chieu.md` mục Nghị quyết 66.18; bảng ở `data/level2/alcohol-s3.md` mục 4 | bảng C24 từ 9 ô còn 1 hàng; chạy S3 trên kho thật | 1 giờ |
| R2 | Trả lời **Q14** (thứ bậc văn bản theo Luật 64/2025 Điều 4) và **Q20** (Điều 13 có kéo Điều 12 sang rượu 5,5–15 độ không) | như trên; `data/level2/alcohol-s2b.md` mục 4 | Q14: dữ liệu bậc hết `proposed`; Q20: quyết có sửa bản mã hóa `Law44` không | 1 giờ |
| R3 | Duyệt phiếu nguồn **S1** (11 dòng: ngày, bậc, ba quan hệ tạm ngừng và cách đọc mục III) | `data/level2/alcohol-s1.md` | dữ liệu thời gian của C24 thành đã duyệt | 30 phút |
| R4 | Duyệt phiếu nguồn **S3** (Nghị quyết 206: hiệu lực, trao quyền, 5 lĩnh vực loại trừ, căn cứ) | `data/level2/alcohol-s3.md` | cùng R1 | 30 phút |
| R5 | Duyệt phiếu nguồn **S2** (8 chỗ Luật 44 giao Chính phủ, các đơn vị nhận trong Nghị định 24/2020) và trả lời **Q16–Q18** | `data/level2/alcohol-s2.md` | X5, X6 thành kết quả có dữ liệu đã duyệt | 45 phút |
| R6 | Duyệt **bản dịch S2b** (14 atom của Nghị định 24/2020, 5 điều kiện điền) và trả lời **Q19** | `data/level2/alcohol-s2b.md` | 4 tình huống quảng cáo thành kết quả có dữ liệu đã duyệt | 1,5 giờ |
| R7 | Trả lời các câu còn lại **Q8–Q10, Q12, Q13** và xem lại **Q1** với chữ Nghị định 105/2017 Điều 4 khoản 2 | `huong-dan-doi-chieu.md` | Q13: chế tài trong ca C24; Q1: có thể là ứng viên sửa `Law44` | 1,5 giờ |
| R8 | Duyệt bản nháp **kho văn bản** (bảng D0–D11, bản đồ ủy quyền, quan sát mục 5–7) | `docs/corpus-level2.md` | kho Level 2 hết là «bản nháp AI» | 1 giờ |
| R9 | Chấm **30 dòng mẫu**: Nghị quyết 66.18, 66.19 «không thực hiện» quy định của luật có rơi vào lĩnh vực mà Nghị quyết 206 loại trừ không; và đọc 7 ứng viên U1–U7 (đúng / sai / không chắc) | `phieu-nq66-mau.md`; `data/level2/nq66-ung-vien.md` mục 3 | phép đo đầu tiên trên dữ liệu thật quy mô lớn: độ chính xác của ứng viên và của bộ trích | 1,5 giờ |

Câu hỏi về **cách đọc** (Q11, Q14, Q15, Q19, Q20) nên có **hai người duyệt trả lời riêng**, không trao đổi trước khi cả hai nộp.

## 2. Người gán nhãn độc lập (A1, A2; không phải Phong)

Trước khi gửi: người đó ký `mau-dong-y-tham-gia.md` (bạn điền phần đầu, mục 3). Gói gửi **chỉ gồm** các tệp nêu dưới và PDF Công báo; không
cho vào repo.

| # | Việc | Gửi | Hạn đề xuất | Ước lượng |
|---|---|---|---|---|
| A-1 | Luật 44, nhiệm vụ 1, 1b, 2 (70 tình huống, tự viết 15 tình huống, tự tìm mâu thuẫn) | `huong-dan-gan-nhan.md`, `phieu-tinh-huong-A1.md` (cho A1) hoặc `phieu-tinh-huong-A2.md` (cho A2), PDF Luật 44 | 15/01/2027 | 8–11 giờ |
| A-2 | Luật 44, nhiệm vụ 3 (đánh giá ứng viên) | gửi sau, khi có nhãn A-1 | 15/02/2027 | 2–4 giờ |
| A-3 | **Level 2**, 14 tình huống nhiều văn bản tại một ngày | `gioi-thieu-level-2.md`, `phieu-level2-dot1.md`, PDF các văn bản nêu trong phiếu (`data/raw/`) | 15/02/2027 | 2–3 giờ |
| A-4 | Thảo luận các ca hai người khác nhau, ghi nhãn chung (giữ nhãn ban đầu) | danh sách ca bất đồng do bạn gửi | 28/02/2027 | 1–2 giờ |

**Không gửi**: `law44-cases-key.md`, `level2-cases-key.md`, các phiếu `duyet-*`, `data/level2/*`, bản nháp AI.

## 3. Người phụ trách dự án (bạn)

| # | Việc | Ghi chú |
|---|---|---|
| P1 | Chốt người mới làm vai nào | chưa xem gì của dự án → có thể là A1 hoặc A2; đã xem → người duyệt thứ hai (mục 1) |
| P2 | Điền phần đầu phiếu đồng ý (người phụ trách, liên hệ, người hướng dẫn khoa học) rồi gửi cho A1, A2 | `mau-dong-y-tham-gia.md` dòng 5, 7 |
| P3 | Gửi gói cho Phong (mục 1) và cho A1, A2 (mục 2); thu kết quả | kết quả người duyệt: `ket-qua-doi-chieu-TEN-NGAY.md`; nhãn người gán nhãn: giữ nguyên tệp họ gửi |
| P4 | Quyết có gộp nhánh `level2-corpus` vào `main` không | toàn bộ Level 2 và kho văn bản đang ở nhánh đó |
| P5 | Còn mở từ trước: ai đứng đồng tác giả bài báo | `docs/roadmap.md` (Q2) |

## 4. Sau khi có kết quả (AI làm)

- R1, R2, R4 xong → gán nhãn phạm vi đã duyệt, chạy S3 trên C24, bảng còn một hàng.
- R3–R6 xong → chuyển trạng thái dữ liệu Level 2 sang đã duyệt, ghi tên người duyệt và sha256.
- Q20, Q1 trả lời → nếu cần sửa `Law44`: đề xuất bản vá có chứng minh (sửa bản mã hóa, loại (b) ADR-0034), người duyệt quyết.
- A-1, A-3 xong → tính độ đồng thuận (kappa), so với kết quả của công cụ (`law44-cases-key.md`, `level2-cases-key.md`).
