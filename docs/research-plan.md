# Kế hoạch nghiên cứu: định vị, câu hỏi nghiên cứu, thiết kế đánh giá

Cập nhật: 2026-11-27. Tài liệu lập kế hoạch cho giai đoạn 2 (bài tạp chí và khóa luận), **không** phải quyết định
(không phải ADR), không đổi phạm vi kỹ thuật. Đầu mục và thứ tự công việc: [roadmap.md](roadmap.md), mục «Giai đoạn 2».
Chuẩn tạp chí và khoảng cách: [publication-q1.md](publication-q1.md). Công trình liên quan: [related-work.md](related-work.md).

## 1. Tuyên bố đóng góp (bản nháp)

> LexProof phát hiện xung đột chuẩn tắc trong văn bản luật thật bằng một quy trình mà **mọi kết luận là định lý được kernel
> Lean kiểm**, **mọi dữ liệu đi vào phần tin cậy đều qua người duyệt có truy vết**, và **các cách đọc luật khác nhau là đối
> tượng được duyệt**, nên một xung đột được báo kèm việc nó đứng vững dưới mọi cách đọc đã liệt kê hay chỉ dưới một số cách.
> Trên văn bản tiếng Việt, hệ thống [tìm ra / không tìm ra] các xung đột được chuyên gia xác nhận, với chi phí duyệt đo được.

Phần trong ngoặc vuông chỉ điền được sau đầu mục 5 và 7 của roadmap.

**Mở rộng tuyên bố (2026-11-27, [ADR-0034](decisions/0034-repair-scope.md)).** Trọng tâm của đề tài là **kiểm chứng và đề xuất
sửa**. Ngoài việc tìm xung đột, LexProof (b) sửa bản mã hóa khi dịch sai, với bản sửa được kernel chứng minh là hợp lệ, đúng ca
kích hoạt, cục bộ và không lùi trước khi tới người duyệt; và (c) đề xuất nhiều phương án sửa văn bản cho một xung đột, mỗi phương
án kèm chứng minh hết xung đột và danh sách chính xác các tình huống đổi kết quả, để luật sư chọn. Chatbot chỉ là giao diện, để
sau Level 2, không phải đóng góp.

## 2. Khoảng trống

Theo [related-work.md](related-work.md), mục 3:

- «Kernel-checked» một mình **không** đủ mới: SpecGuard (2026) và LegalLean đã dùng Lean 4.
- Các hệ tìm mâu thuẫn trong luật (Yadamsuren 2025, N-Check 2024, L4L 2025, LexGuard 2026) dựa vào bộ giải hoặc Prolog phải tin,
  không có cổng duyệt người trước phần tin cậy, không có kết quả ba giá trị.
- Vernie & Grabmair (2026) và Yadamsuren (2025) cho thấy **cách đọc** quyết định có mâu thuẫn hay không, nhưng chưa ai đưa cách đọc
  thành đối tượng được duyệt và lượng hóa kết luận theo nó với chứng minh kernel.
- Chưa có công trình nào trên luật tiếng Việt.

Cái mới phải nằm ở: **độ trung thực có bằng chứng**, **xung đột lượng hóa theo cách đọc**, **xung đột giữa nhiều văn bản**
(Level 2), trên văn bản thật, với chi phí duyệt đo được.

## 3. Câu hỏi nghiên cứu (bản nháp)

| RQ | Câu hỏi | Cần đầu mục | Số đo |
|---|---|---|---|
| RQ1 | Trên N văn bản tiếng Việt (gồm cặp luật – nghị định), hệ thống báo bao nhiêu ứng viên xung đột, và bao nhiêu được chuyên gia xác nhận là có thật? | 2, 4, 5, 7 | số ứng viên, số được xác nhận, precision theo nhãn chuyên gia |
| RQ2 | Bao nhiêu xung đột phụ thuộc cách đọc: đứng vững dưới mọi cách đọc đã liệt kê, so với chỉ dưới một số cách? | 3(b), 5 | tỉ lệ ∀ / ∃; số câu hỏi phân biệt cần để chốt cách đọc |
| RQ3 | So với LLM hỏi thẳng, LLM có bước tự kiểm, và LLM + SMT kiểu L4L, LexProof khác thế nào về độ chính xác và về tính kiểm chứng được? | 6 | precision/recall trên xung đột gieo vào và xung đột thật; tỉ lệ kết luận có chứng minh |
| RQ4 | Độ trung thực và chi phí duyệt: quy trình duyệt bắt được bao nhiêu lỗi dịch gieo vào, tốn bao nhiêu thời gian cho mỗi khoản? | 5, 6 | số đột biến bị bắt; phút mỗi khoản; kappa giữa người gán nhãn |
| RQ5 | Sửa bản mã hóa (b): với lỗi dịch gieo vào và bất đồng với nhãn chuyên gia, vòng sửa có chứng minh S1–S4 sửa được bao nhiêu, sau bao nhiêu vòng, và người duyệt chấp nhận bao nhiêu bản sửa? | 4, 5, 10 | tỉ lệ sửa được; số vòng; tỉ lệ người duyệt chấp nhận; kích thước vùng thay đổi |
| RQ6 | Đề xuất sửa văn bản (c): trên xung đột gieo và xung đột thật, luật sư thấy bao nhiêu phương án chấp nhận được, và danh sách tình huống đổi kết quả có giúp họ chọn không? | 5, 7, 11 | tỉ lệ phương án chấp nhận được; phương án được chọn; đồng thuận giữa luật sư |

## 4. Thiết kế đánh giá (bản nháp)

- **Dữ liệu.** Giữ Luật 44/2019/QH14. Thêm: (a) nghị định hướng dẫn Luật 44, cho Level 2; (b) ít nhất một luật khác lĩnh vực có nhiều
  quyền, để kết luận Level 1 có nội dung. Mục tiêu ≥ 300 khoản qua pipeline, ≥ 100 khoản duyệt đầy đủ (theo publication-q1.md, mục 6).
- **Ground truth.** ≥ 2 người có chuyên môn luật, gán nhãn độc lập, không xem bản nháp AI; khoảng 20–30% khoản gán đôi để tính kappa,
  một người có chuyên môn cao hơn phân xử bất đồng. Có văn bản đồng ý tham gia; hỏi trường về đạo đức nghiên cứu.
- **Xung đột gieo vào.** Dùng lại các toán tử đột biến đã có (`eval/mutation/`, thử nghiệm E2, E5). Nhãn «nên bắt» phải do người gán
  trước, độc lập với cạnh kéo theo (giới hạn đã ghi ở `eval/entailment/README.md`).
- **Baseline.** Cùng văn bản, cùng câu hỏi, ghi rõ mô hình, phiên bản, prompt, ngày chạy.
- **Ngưỡng của bài.** Phát hiện được chuyên gia xác nhận; nếu không có, viết thành kết quả âm có lập luận (ví dụ: luật này gần như chỉ
  có cấm và bắt buộc nên xung đột cùng hành vi hiếm, và đo điều đó).

## 5. Những gì đã có, dùng lại được

- Lõi Lean với định lý liên kết W1–W4, cạnh kéo theo (`derive_sound`), lỗi soạn thảo bằng chứng nhân, phản ví dụ bằng lời.
- Quy trình duyệt ghim sha256, bảng thuật ngữ dùng chung, quy tắc dùng tiếp phiếu khi bảng chỉ thêm mục.
- `pipeline/readings.py`: nhiều cách đọc đã chạy được (R0, R1, R2 cho Điều 32 × Điều 5), nhưng **chưa** có định lý ∀/∃ theo cách đọc.
- Thử nghiệm E1–E9 (`eval/entailment/`), 410 đột biến (`eval/mutation/`), báo cáo dự án (`docs/report/`).

## 6. Rủi ro

| Rủi ro | Hệ quả | Giảm thiểu |
|---|---|---|
| Không tìm được người gán nhãn có chuyên môn luật | Không có ground truth, bài Q1 không đứng được | Bắt đầu tìm ngay; gán đôi một phần thay vì toàn bộ; mời đồng tác giả luật |
| Level 2 không tìm ra xung đột thật | Mất phát hiện chính | Chọn cặp văn bản có tranh cãi đã biết; chuẩn bị kết quả âm có lập luận |
| Bùng nổ tổ hợp khi nhiều khoản cùng mơ hồ | Kernel quá chậm | Giới hạn số cách đọc; vượt ngưỡng thì «không biết» |
| Các cách đọc do một LLM đề xuất có lỗi tương quan | RQ2 thiên lệch | Lấy cách đọc từ hai nguồn (hai mô hình, hoặc người) |
| Dịch dán tay quá chậm cho 300 khoản | Trễ hạn | Quyết kinh phí API (roadmap, Q3) |

## 7. Quyết định đang chờ

Xem [roadmap.md](roadmap.md), mục «Giai đoạn 2», câu Q1–Q5.

## 8. Ý tưởng nghiên cứu cho Level 2 (ứng viên, 2026-11-28)

Định nghĩa Level 2: [ADR-0035](decisions/0035-level-2-definition.md). Dữ liệu: [corpus-level2.md](corpus-level2.md). Các ý tưởng dưới đây
**chưa đối chiếu tài liệu**; trước khi nhận là mới phải khảo sát ít nhất: logic khả bác có thời gian và thay đổi chuẩn tắc (nhóm
Governatori, Rotolo), mô hình thời gian của LegalRuleML, cách Catala xử lý ngày hiệu lực. Không phải quyết định.
Khảo sát sơ bộ đã làm 2026-11-28 ([related-work.md](related-work.md) mục F2): có nền cho bãi bỏ, hủy bỏ (Governatori–Rotolo) và
tạm ngừng (Palmirani–Ceci); chưa thấy công trình nào cho I1, I2, nhưng khảo sát còn mỏng, chưa đủ để nhận là mới.

| # | Ý tưởng | Vì sao đáng làm | Dữ liệu có sẵn | RQ ứng viên |
|---|---|---|---|---|
| I1 | **Luật là giao diện, nghị định là cài đặt.** Atom mà luật để mở cho «Chính phủ quy định» là giao diện ủy quyền; nghị định phải cài đặt đúng giao diện: đủ (không treo, X5), không thừa (không vượt phạm vi, X6), không trái (X2). Kiểm như kiểm kiểu | Chậm ban hành và vượt phạm vi văn bản quy định chi tiết là vấn đề thật của hệ thống pháp luật Việt Nam; công cụ đo được tự động, có chứng minh | Luật 44 có 8 chỗ ủy quyền; 5 atom mở của `Law44` được Nghị định 24 điền (`corpus-level2.md` mục 2) | RQ7: trên N cặp luật – nghị định, bao nhiêu ủy quyền được cài đặt đủ, thiếu, thừa, trái; chuyên gia xác nhận bao nhiêu |
| I2 | **Hiệu ứng hết hạn (sunset diff).** Khi một văn bản có thời hạn hết hiệu lực, kernel đưa ra danh sách chính xác các tình huống đổi kết quả và chứng minh danh sách đó đủ. Cùng cơ chế với «danh sách tình huống đổi kết quả» của (c), áp cho thời gian thay vì cho phương án sửa | Nghị quyết 66.18 hết hiệu lực sau ngày **28/02/2027**, trong thời gian làm khóa luận: dự báo được kiểm tra bằng sự kiện thật (có văn bản thay thế hay không) | D1, D3 | RQ8: phân tích tác động theo thời gian có chứng minh có khớp với đánh giá của luật sư không |
| I3 | **Cách đọc ở tầng quy tắc xử lý xung đột.** Mở rộng ∀/∃ theo cách đọc (RQ2) từ nội dung norm lên quy tắc M1–M4: một mâu thuẫn đứng vững dưới mọi cách đọc quy tắc, hay chỉ tồn tại nếu ưu tiên tự khai báo (M4) có giá trị | Chưa thấy công trình nào lượng hóa sự mơ hồ của chính quy tắc xử lý xung đột với chứng minh; dùng lại `pipeline/readings.py` | D1, D3 (X4) | gộp vào RQ2 |
| I4 | **Lan truyền tạm ngừng qua dẫn chiếu.** Tạm ngừng một đơn vị kéo theo các đơn vị dẫn chiếu tới nó (ví dụ Điều 16 khoản 1 dẫn khoản 4, 5 Điều 15 của Luật 44, mà Điều 15 đang bị Nghị quyết 66.18 tạm ngừng). Kernel tính tập đơn vị và tình huống bị ảnh hưởng | Nhập nhằng loại này người đọc dễ bỏ sót; là X5 có thời gian | D1, D3 | gộp vào RQ1 |
| I5 | **Định lý trừu tượng hóa thời gian (L2-a)** với atom chuyển tiếp: thời gian liên tục nhưng kiểm hữu hạn mà vẫn đầy đủ | Đóng góp phương pháp, cần cho mọi kết luận Level 2 | — | phần phương pháp |
| I6 | **Sửa chéo văn bản (c) ở Level 2.** Toán tử: thêm điều khoản bãi bỏ rõ ràng, thêm điều khoản chuyển tiếp, thu hẹp phạm vi ủy quyền, ban hành phần chi tiết còn thiếu; mỗi phương án có chứng minh và danh sách `(tình huống, đoạn thời gian)` đổi kết quả | Nối trọng tâm sửa (ADR-0034) với Level 2 | sau I1, I2 | mở rộng RQ6 |
| I7 | **Bản đồ chế tài.** Đối chiếu nghị định xử phạt với các norm cấm: cấm mà không phạt, phạt mà không cấm, tại từng thời điểm | Có ích trực tiếp cho luật sư; báo riêng, không phải mâu thuẫn | D6 (chưa tải) | phụ |
| I8 | **Kiểm văn bản hợp nhất.** Tính văn bản đang có hiệu lực tại `t` từ các quan hệ sửa đổi, so với VBHN chính thức | Dữ liệu rẻ; tìm được lỗi hợp nhất nếu có | VBHN trên Cổng TTĐT Chính phủ | phụ |

**Đề xuất cho khóa luận:** I1 và I2 làm chính (cả hai có dữ liệu thật ngay, và I2 có mốc kiểm chứng ngày 28/02/2027), I3 làm kèm vì
rẻ, I5 bắt buộc. I4, I6 nếu kịp; I7, I8 để sau.
