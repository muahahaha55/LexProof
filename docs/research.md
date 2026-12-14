# Nghiên cứu: kế hoạch, công bố, dàn ý khóa luận, công trình liên quan

Mục lục:

- [Kế hoạch nghiên cứu: định vị, câu hỏi nghiên cứu, thiết kế đánh giá](#research-plan)
- [Mục tiêu tạp chí Q1: chuẩn, quy trình, khoảng cách](#publication-q1)
- [Dàn ý khóa luận](#thesis-outline)
- [Công trình liên quan (2019–2026) và ý tưởng hướng tiếp](#related-work)

<a id="research-plan"></a>

## Kế hoạch nghiên cứu: định vị, câu hỏi nghiên cứu, thiết kế đánh giá

Cập nhật: 2026-11-27. Tài liệu lập kế hoạch cho giai đoạn 2 (bài tạp chí và khóa luận), **không** phải quyết định
(không phải ADR), không đổi phạm vi kỹ thuật. Đầu mục và thứ tự công việc: [roadmap.md](roadmap.md), mục «Giai đoạn 2».
Chuẩn tạp chí và khoảng cách: [research.md#publication-q1](research.md#publication-q1). Công trình liên quan: [research.md#related-work](research.md#related-work).

### 1. Tuyên bố đóng góp (bản nháp)

> LexProof phát hiện xung đột chuẩn tắc trong văn bản luật thật bằng một quy trình mà **mọi kết luận là định lý được kernel
> Lean kiểm**, **mọi dữ liệu đi vào phần tin cậy đều qua người duyệt có truy vết**, và **các cách đọc luật khác nhau là đối
> tượng được duyệt**, nên một xung đột được báo kèm việc nó đứng vững dưới mọi cách đọc đã liệt kê hay chỉ dưới một số cách.
> Trên văn bản tiếng Việt, hệ thống [tìm ra / không tìm ra] các xung đột được chuyên gia xác nhận, với chi phí duyệt đo được.

Phần trong ngoặc vuông chỉ điền được sau đầu mục 5 và 7 của roadmap.

**Mở rộng tuyên bố (2026-11-27, [ADR-0034](decisions.md#adr-0034)).** Trọng tâm của đề tài là **kiểm chứng và đề xuất
sửa**. Ngoài việc tìm xung đột, LexProof (b) sửa bản mã hóa khi dịch sai, với bản sửa được kernel chứng minh là hợp lệ, đúng ca
kích hoạt, cục bộ và không lùi trước khi tới người duyệt; và (c) đề xuất nhiều phương án sửa văn bản cho một xung đột, mỗi phương
án kèm chứng minh hết xung đột và danh sách chính xác các tình huống đổi kết quả, để luật sư chọn. Chatbot chỉ là giao diện, để
sau Level 2, không phải đóng góp.

### 2. Khoảng trống

Theo [research.md#related-work](research.md#related-work), mục 3:

- «Kernel-checked» một mình **không** đủ mới: SpecGuard (2026) và LegalLean đã dùng Lean 4.
- Các hệ tìm mâu thuẫn trong luật (Yadamsuren 2025, N-Check 2024, L4L 2025, LexGuard 2026) dựa vào bộ giải hoặc Prolog phải tin,
  không có cổng duyệt người trước phần tin cậy, không có kết quả ba giá trị.
- Vernie & Grabmair (2026) và Yadamsuren (2025) cho thấy **cách đọc** quyết định có mâu thuẫn hay không, nhưng chưa ai đưa cách đọc
  thành đối tượng được duyệt và lượng hóa kết luận theo nó với chứng minh kernel.
- Chưa có công trình nào trên luật tiếng Việt.

Cái mới phải nằm ở: **độ trung thực có bằng chứng**, **xung đột lượng hóa theo cách đọc**, **xung đột giữa nhiều văn bản**
(Level 2), trên văn bản thật, với chi phí duyệt đo được.

### 3. Câu hỏi nghiên cứu (bản nháp)

| RQ | Câu hỏi | Cần đầu mục | Số đo |
|---|---|---|---|
| RQ1 | Trên N văn bản tiếng Việt (gồm cặp luật – nghị định), hệ thống báo bao nhiêu ứng viên xung đột, và bao nhiêu được chuyên gia xác nhận là có thật? | 2, 4, 5, 7 | số ứng viên, số được xác nhận, precision theo nhãn chuyên gia |
| RQ2 | Bao nhiêu xung đột phụ thuộc cách đọc: đứng vững dưới mọi cách đọc đã liệt kê, so với chỉ dưới một số cách? | 3(b), 5 | tỉ lệ ∀ / ∃; số câu hỏi phân biệt cần để chốt cách đọc |
| RQ3 | So với LLM hỏi thẳng, LLM có bước tự kiểm, và LLM + SMT kiểu L4L, LexProof khác thế nào về độ chính xác và về tính kiểm chứng được? | 6 | precision/recall trên xung đột gieo vào và xung đột thật; tỉ lệ kết luận có chứng minh |
| RQ4 | Độ trung thực và chi phí duyệt: quy trình duyệt bắt được bao nhiêu lỗi dịch gieo vào, tốn bao nhiêu thời gian cho mỗi khoản? | 5, 6 | số đột biến bị bắt; phút mỗi khoản; kappa giữa người gán nhãn |
| RQ5 | Sửa bản mã hóa (b): với lỗi dịch gieo vào và bất đồng với nhãn chuyên gia, vòng sửa có chứng minh S1–S4 sửa được bao nhiêu, sau bao nhiêu vòng, và người duyệt chấp nhận bao nhiêu bản sửa? | 4, 5, 10 | tỉ lệ sửa được; số vòng; tỉ lệ người duyệt chấp nhận; kích thước vùng thay đổi |
| RQ6 | Đề xuất sửa văn bản (c): trên xung đột gieo và xung đột thật, luật sư thấy bao nhiêu phương án chấp nhận được, và danh sách tình huống đổi kết quả có giúp họ chọn không? | 5, 7, 11 | tỉ lệ phương án chấp nhận được; phương án được chọn; đồng thuận giữa luật sư |

### 4. Thiết kế đánh giá (bản nháp)

- **Dữ liệu.** Giữ Luật 44/2019/QH14. Thêm: (a) nghị định hướng dẫn Luật 44, cho Level 2; (b) ít nhất một luật khác lĩnh vực có nhiều
  quyền, để kết luận Level 1 có nội dung. Mục tiêu ≥ 300 khoản qua pipeline, ≥ 100 khoản duyệt đầy đủ (theo research.md#publication-q1, mục 6).
- **Ground truth.** ≥ 2 người có chuyên môn luật, gán nhãn độc lập, không xem bản nháp AI; khoảng 20–30% khoản gán đôi để tính kappa,
  một người có chuyên môn cao hơn phân xử bất đồng. Có văn bản đồng ý tham gia; hỏi trường về đạo đức nghiên cứu.
- **Xung đột gieo vào.** Dùng lại các toán tử đột biến đã có (`eval/mutation/`, thử nghiệm E2, E5). Nhãn «nên bắt» phải do người gán
  trước, độc lập với cạnh kéo theo (giới hạn đã ghi ở `eval/entailment/README.md`).
- **Baseline.** Cùng văn bản, cùng câu hỏi, ghi rõ mô hình, phiên bản, prompt, ngày chạy.
- **Ngưỡng của bài.** Phát hiện được chuyên gia xác nhận; nếu không có, viết thành kết quả âm có lập luận (ví dụ: luật này gần như chỉ
  có cấm và bắt buộc nên xung đột cùng hành vi hiếm, và đo điều đó).

### 5. Những gì đã có, dùng lại được

- Lõi Lean với định lý liên kết W1–W4, cạnh kéo theo (`derive_sound`), lỗi soạn thảo bằng chứng nhân, phản ví dụ bằng lời.
- Quy trình duyệt ghim sha256, bảng thuật ngữ dùng chung, quy tắc dùng tiếp phiếu khi bảng chỉ thêm mục.
- `pipeline/readings.py`: nhiều cách đọc đã chạy được (R0, R1, R2 cho Điều 32 × Điều 5), nhưng **chưa** có định lý ∀/∃ theo cách đọc.
- Thử nghiệm E1–E9 (`eval/entailment/`), 410 đột biến (`eval/mutation/`), báo cáo dự án (`docs/report/`).

### 6. Rủi ro

| Rủi ro | Hệ quả | Giảm thiểu |
|---|---|---|
| Không tìm được người gán nhãn có chuyên môn luật | Không có ground truth, bài Q1 không đứng được | Bắt đầu tìm ngay; gán đôi một phần thay vì toàn bộ; mời đồng tác giả luật |
| Level 2 không tìm ra xung đột thật | Mất phát hiện chính | Chọn cặp văn bản có tranh cãi đã biết; chuẩn bị kết quả âm có lập luận |
| Bùng nổ tổ hợp khi nhiều khoản cùng mơ hồ | Kernel quá chậm | Giới hạn số cách đọc; vượt ngưỡng thì «không biết» |
| Các cách đọc do một LLM đề xuất có lỗi tương quan | RQ2 thiên lệch | Lấy cách đọc từ hai nguồn (hai mô hình, hoặc người) |
| Dịch dán tay quá chậm cho 300 khoản | Trễ hạn | Quyết kinh phí API (roadmap, Q3) |

### 7. Quyết định đang chờ

Xem [roadmap.md](roadmap.md), mục «Giai đoạn 2», câu Q1–Q5.

### 8. Ý tưởng nghiên cứu cho Level 2 (ứng viên, 2026-11-28)

Định nghĩa Level 2: [ADR-0035](decisions.md#adr-0035). Dữ liệu: [corpus.md#corpus-level2](corpus.md#corpus-level2). Các ý tưởng dưới đây
**chưa đối chiếu tài liệu**; trước khi nhận là mới phải khảo sát ít nhất: logic khả bác có thời gian và thay đổi chuẩn tắc (nhóm
Governatori, Rotolo), mô hình thời gian của LegalRuleML, cách Catala xử lý ngày hiệu lực. Không phải quyết định.
Khảo sát sơ bộ đã làm 2026-11-28 ([research.md#related-work](research.md#related-work) mục F2): có nền cho bãi bỏ, hủy bỏ (Governatori–Rotolo) và
tạm ngừng (Palmirani–Ceci); chưa thấy công trình nào cho I1, I2, nhưng khảo sát còn mỏng, chưa đủ để nhận là mới.

| # | Ý tưởng | Vì sao đáng làm | Dữ liệu có sẵn | RQ ứng viên |
|---|---|---|---|---|
| I1 | **Luật là giao diện, nghị định là cài đặt.** Atom mà luật để mở cho «Chính phủ quy định» là giao diện ủy quyền; nghị định phải cài đặt đúng giao diện: đủ (không treo, X5), không thừa (không vượt phạm vi, X6), không trái (X2). Kiểm như kiểm kiểu | Chậm ban hành và vượt phạm vi văn bản quy định chi tiết là vấn đề thật của hệ thống pháp luật Việt Nam; công cụ đo được tự động, có chứng minh | Luật 44 có 8 chỗ ủy quyền; 5 atom mở của `Law44` được Nghị định 24 điền (`corpus.md#corpus-level2` mục 2) | RQ7: trên N cặp luật – nghị định, bao nhiêu ủy quyền được cài đặt đủ, thiếu, thừa, trái; chuyên gia xác nhận bao nhiêu |
| I2 | **Hiệu ứng hết hạn (sunset diff).** Khi một văn bản có thời hạn hết hiệu lực, kernel đưa ra danh sách chính xác các tình huống đổi kết quả và chứng minh danh sách đó đủ. Cùng cơ chế với «danh sách tình huống đổi kết quả» của (c), áp cho thời gian thay vì cho phương án sửa | Nghị quyết 66.18 hết hiệu lực sau ngày **28/02/2027**, trong thời gian làm khóa luận: dự báo được kiểm tra bằng sự kiện thật (có văn bản thay thế hay không) | D1, D3 | RQ8: phân tích tác động theo thời gian có chứng minh có khớp với đánh giá của luật sư không |
| I3 | **Cách đọc ở tầng quy tắc xử lý xung đột.** Mở rộng ∀/∃ theo cách đọc (RQ2) từ nội dung norm lên quy tắc M1–M4: một mâu thuẫn đứng vững dưới mọi cách đọc quy tắc, hay chỉ tồn tại nếu ưu tiên tự khai báo (M4) có giá trị | Chưa thấy công trình nào lượng hóa sự mơ hồ của chính quy tắc xử lý xung đột với chứng minh; dùng lại `pipeline/readings.py` | D1, D3 (X4) | gộp vào RQ2 |
| I4 | **Lan truyền tạm ngừng qua dẫn chiếu.** Tạm ngừng một đơn vị kéo theo các đơn vị dẫn chiếu tới nó (ví dụ Điều 16 khoản 1 dẫn khoản 4, 5 Điều 15 của Luật 44, mà Điều 15 đang bị Nghị quyết 66.18 tạm ngừng). Kernel tính tập đơn vị và tình huống bị ảnh hưởng | Nhập nhằng loại này người đọc dễ bỏ sót; là X5 có thời gian | D1, D3 | gộp vào RQ1 |
| I5 | **Định lý trừu tượng hóa thời gian (L2-a)** với atom chuyển tiếp: thời gian liên tục nhưng kiểm hữu hạn mà vẫn đầy đủ | Đóng góp phương pháp, cần cho mọi kết luận Level 2 | — | phần phương pháp |
| I6 | **Sửa chéo văn bản (c) ở Level 2.** Toán tử: thêm điều khoản bãi bỏ rõ ràng, thêm điều khoản chuyển tiếp, thu hẹp phạm vi ủy quyền, ban hành phần chi tiết còn thiếu; mỗi phương án có chứng minh và danh sách `(tình huống, đoạn thời gian)` đổi kết quả | Nối trọng tâm sửa (ADR-0034) với Level 2 | sau I1, I2 | mở rộng RQ6 |
| I7 | **Bản đồ chế tài.** Đối chiếu nghị định xử phạt với các norm cấm: cấm mà không phạt, phạt mà không cấm, tại từng thời điểm | Có ích trực tiếp cho luật sư; báo riêng, không phải mâu thuẫn | D6 (chưa tải) | phụ |
| I8 | **Kiểm văn bản hợp nhất.** Tính văn bản đang có hiệu lực tại `t` từ các quan hệ sửa đổi, so với VBHN chính thức | Dữ liệu rẻ; tìm được lỗi hợp nhất nếu có | VBHN trên Cổng TTĐT Chính phủ | phụ |

**Đề xuất cho khóa luận:** I1 và I2 làm chính (cả hai có dữ liệu thật ngay, và I2 có mốc kiểm chứng ngày 28/02/2027), I3 làm kèm vì
rẻ, I5 bắt buộc. I4, I6 nếu kịp; I7, I8 để sau.

<a id="publication-q1"></a>

## Mục tiêu tạp chí Q1: chuẩn, quy trình, khoảng cách

Cập nhật: 2026-11-21. Đây là tài liệu lập kế hoạch, **không** phải quyết định (không phải ADR), không đổi phạm vi kỹ thuật.
Đi kèm [research.md#related-work](research.md#related-work).

**Nguồn số liệu.** Quartile và SJR lấy từ SCImago (SJR 2025), tra ngày 2026-11-21. Impact factor và thời gian quyết định đầu tiên
lấy từ trang tạp chí của Springer. Ước lượng của tôi được ghi rõ là ước lượng.

### 0. Kết luận thẳng

1. **LexProof hiện chưa đủ để nộp Q1.** Phần lõi (chứng minh kernel, kiểm axiom, thí nghiệm 410 mutant) ở mức tốt. Nhưng phần bằng chứng
   mới ở mức thử nghiệm ban đầu: một văn bản (44/2019/QH14), 9/141 khoản mã hóa tay, ba điều dịch bằng AI, một người duyệt,
   **chưa có mâu thuẫn nào được chuyên gia xác nhận là có thật trong luật**, và chưa có so sánh với cách làm khác.
2. Riêng soundness thì không đủ để được nhận bài: reviewer mặc định một hệ dùng Lean thì phải sound. Bài sẽ được đánh giá ở
   **faithfulness, quy mô, và việc có tìm ra điều gì đáng kể trong luật thật hay không**.
3. Tạp chí hợp nhất: **Artificial Intelligence and Law** (Springer). Lưu ý: tạp chí này là Q1 ở nhóm *Law* nhưng Q2 ở nhóm *Artificial Intelligence*.
   Phải kiểm quy định của trường bạn tính quartile thế nào (mục 1).
4. Nút thắt không phải mã. Nút thắt là **người có chuyên môn luật** gán nhãn độc lập, và **viết bằng tiếng Anh**.
5. ASE và NeurIPS (đang ghi trong CLAUDE.md) là **hội nghị**. Phần lớn quy định tính «bài Q1» chỉ tính bài **tạp chí**. Cần chọn một trong hai lộ trình (mục 6).

### 1. «Q1» nghĩa là gì — cần chốt trước

- Có **hai hệ** xếp hạng: **SJR** (SCImago, dữ liệu Scopus, miễn phí) và **JCR** (Clarivate, Web of Science, có phí).
  Cùng một tạp chí có thể Q1 ở hệ này mà Q2 ở hệ kia.
- Quartile tính **theo từng nhóm ngành**. Một tạp chí nằm ở nhiều nhóm có thể Q1 ở nhóm này và Q2 ở nhóm khác. Nhiều nơi lấy «best quartile», có nơi lấy nhóm đúng ngành của bạn.
- Quartile **đổi theo năm**. Ví dụ: TOSEM là Q2 (Software) giai đoạn 2016–2020, rồi Q1 từ 2021.
- **Rủi ro cụ thể với AI & Law:** theo một trang tra cứu WoS bên thứ ba (wos-journal.info, chưa đối chiếu với JCR gốc), trong Web of Science
  tạp chí này được xếp ở nhóm *Computer Science, Artificial Intelligence* (SCIE), **không thấy nhóm Law**. Nếu đúng, thì theo JCR
  «Q1 nhóm Law» không tồn tại, và quartile của nó là quartile trong nhóm AI (chưa kiểm). Cần tra JCR qua thư viện trường.
- **Việc của bạn:** hỏi khoa / trường / quỹ (nếu có, ví dụ NAFOSTED) xem họ dùng SJR hay JCR, «best quartile» hay nhóm ngành, và lấy năm nào.
  Câu trả lời quyết định AI & Law có được tính Q1 hay không.

### 2. Tạp chí ứng viên

| Tạp chí | SJR 2025 (quartile theo nhóm) | Hợp với LexProof | Họ coi trọng gì |
|---|---|---|---|
| **Artificial Intelligence and Law** (Springer) | 0,905. Law **Q1**, Artificial Intelligence **Q2**. IF 5,3 (2025). Trung vị nộp → quyết định đầu: 6 ngày. Hybrid | **Cao nhất.** Phạm vi ghi rõ «formal or computational models of legal knowledge, reasoning». Cộng đồng ICAIL/JURIX quen deontic logic, defeasibility, open texture | Nền tảng lý thuyết pháp lý (khái niệm xung đột, lex specialis, diễn giải), đúng với luật, có thảo luận về diễn giải |
| **ACM TOSEM** | Software **Q1** | Trung bình–cao, nếu viết thành bài *kỹ thuật phần mềm*: phương pháp + công cụ + đánh giá thực nghiệm | Câu hỏi nghiên cứu rõ, đánh giá đủ lớn, baseline, threats to validity, gói tái lập |
| **IEEE TSE** | 1,568, Software **Q1** | Như TOSEM | Như TOSEM. Có tiền lệ cùng loại: kiểm tuân thủ GDPR (Amaral Cejas và cs., TSE 2023) |
| **Empirical Software Engineering** (Springer) | 0,920, Software **Q1**. IF 3,4. Trung vị quyết định đầu: 24 ngày. Có track journal-first | Cao **nếu** bài là thí nghiệm có người (ví dụ: cách duyệt nào bắt được nhiều lỗi dịch hơn) | Thiết kế thí nghiệm, số người tham gia, thống kê, đạo đức nghiên cứu |
| **Information and Software Technology** (Elsevier) | 1,054, Software **Q1**, Information Systems **Q1** | Trung bình. Dễ hơn TOSEM/TSE | Như trên, bớt khắt khe |
| **Expert Systems with Applications** (Elsevier) | 1,939, **Q1** cả ba nhóm (AI, CS Applications, Engineering) | Trung bình. Hợp nếu bài nặng về hệ thống và so sánh định lượng | Nhiều mô hình và baseline, bảng số. Clash-of-Leges đăng ở đây (2026) |
| **Knowledge-Based Systems** (Elsevier) | 1,753, **Q1** | Trung bình | Như ESWA |
| **Computer Law & Security Review** (Elsevier) | 1,052, **Q1** cả ba nhóm (gồm Law) | Thấp cho bài công cụ. Họ đọc góc chính sách và pháp lý | Lập luận pháp lý và chính sách |

Không phải Q1 (SJR 2025), dù đúng chuyên môn: **Requirements Engineering** (Springer) Q2; **Journal of Automated Reasoning** Q3.
Nhiều tạp chí phương pháp hình thức xếp hạng thấp hơn mức uy tín thật trong giới. Nếu mục tiêu là Q1, đừng chọn theo uy tín chuyên ngành.

### 3. Bài Q1 trong mảng này đang ở tầm nào

| Bài | Nơi đăng | Quy mô bằng chứng | Điểm khiến bài được nhận (theo tóm tắt) |
|---|---|---|---|
| Amaral Cejas, Azeem, Abualhaija, Briand. *NLP-based Automated Compliance Checking of DPAs against GDPR* | IEEE TSE 2023 (Q1) | 30 thỏa thuận thật, 750 vi phạm thật; bộ yêu cầu và bảng thuật ngữ làm **cùng chuyên gia luật** | Precision 89,1%, recall 82,4%; hơn baseline 20 điểm; đo cả công sức kiểm tay |
| Italiani, Moro, Ragazzi. *Clash-of-Leges* | ESWA 2026 (Q1) | 632 cặp xung đột có nhãn từ phán quyết của tòa; hai ngôn ngữ; khoảng 10 mô hình và bộ truy hồi | Bộ dữ liệu mới, ba tác vụ, so mở với đóng, đánh giá factuality |
| Zhao và cs. *Chinese Legal Conflict Review* | Scientific Data 2026 | Bộ dữ liệu xung đột luật cấp trên – cấp dưới, kèm các tác vụ benchmark | Tài nguyên mới cho một ngôn ngữ / hệ thống pháp luật chưa có |
| Merigoux, Chataing, Protzenko. *Catala* | ICFP 2021 (PACMPL) | Luật thuế Mỹ §121, trợ cấp gia đình Pháp | **Tìm ra lỗi trong cài đặt chính thức.** Một phát hiện thật đáng giá hơn mọi con số |
| Feng và cs. *N-Check* | ICSE 2024 (hội nghị, mốc của ngành SE) | 9 ca nghiên cứu, 233 yêu cầu, 62 lỗi; các nhóm liên ngành (luật, đạo đức, kỹ sư) dùng công cụ | Người không chuyên dùng được, và tìm được lỗi |

**Mẫu số chung** (dùng làm danh sách kiểm, khớp với *ACM SIGSOFT Empirical Standards*, Ralph và cs. 2020,
[arXiv:2010.03525](https://arxiv.org/abs/2010.03525)):

1. Một khoảng trống được nêu sắc, có câu hỏi nghiên cứu (RQ) và định vị so với các bài 2025–2026.
2. Dữ liệu thật ở quy mô có ý nghĩa: hàng trăm đơn vị, không phải vài chục.
3. **Ground truth độc lập**: ít nhất hai người có chuyên môn, gán nhãn tách biệt, có chỉ số đồng thuận (Cohen's / Fleiss' kappa) và quy trình xử lý bất đồng.
4. **Baseline**: so với cách làm hiển nhiên (ở đây là hỏi thẳng LLM).
5. **Một phát hiện có ý nghĩa** (lỗi thật, mơ hồ thật, mâu thuẫn thật được chuyên gia xác nhận), hoặc một kết quả âm được lập luận chặt.
6. Gói tái lập (mã, dữ liệu, script, DOI qua Zenodo) và một mục *threats to validity* trung thực.

### 4. LexProof so với chuẩn

| Tiêu chí | Q1 cần | LexProof hiện tại | Khoảng cách |
|---|---|---|---|
| Soundness | được mặc định | **Mạnh**: định lý G1.x, `#audit_axioms`, `#audit_encapsulation`, 410 mutant với 0 bất đồng giữa Lean / Python / `analyzeP` | Không — đây là điểm mạnh, nhưng tự nó chưa phải đóng góp |
| Định vị / tính mới | khẳng định rõ, khác các bài 2025–2026 | Chưa viết; nhiều bài gần (Yadamsuren 2025, Vernie & Grabmair 2026, SpecGuard 2026, LegalLean) | **Lớn**. Xem Ý tưởng 1 trong research.md#related-work |
| Quy mô dữ liệu | hàng trăm khoản, nhiều văn bản | 1 văn bản, 141 khoản đã tách, 9 khoản mã hóa tay, 3 điều dịch AI | **Lớn** |
| Ground truth | ≥ 2 người độc lập + kappa | 1 người duyệt (Phong); phiếu 37 ca là đồng thuận với bản nháp AI (thiên lệch neo) | **Lớn**, và là chỗ reviewer đánh mạnh nhất |
| Phát hiện thật | có, hoặc kết quả âm chặt | Chưa có mâu thuẫn nào được xác nhận là của luật; 3 cặp từ norm suy ra (ADR-0028) đang chờ duyệt | **Lớn** |
| Baseline | ≥ 2–3 | Không có | Trung bình (làm được trong vài tuần) |
| Faithfulness | có bằng chứng định lượng | Có công cụ (dịch ngược, phiếu, sha256), chưa có số đo | Lớn |
| Tái lập | gói + DOI | Rất tốt về quy trình (report chỉ sinh bằng `report.py`, ghim sha256) | Nhỏ |
| Viết | tiếng Anh học thuật, 25–40 trang | Tài liệu tiếng Việt, chi tiết | Trung bình |

### 5. Quy trình nộp một bài tạp chí

1. **Chọn tạp chí trước khi viết.** Đọc *Aims & Scope* và 5–10 bài gần đây của đúng tạp chí đó, rồi viết theo khuôn của họ
   (độ dài, cấu trúc, cách trình bày đánh giá).
2. **Chuẩn bị hồ sơ:** bản thảo theo template; cover letter (khoảng trống, đóng góp, vì sao hợp tạp chí); *highlights* (với Elsevier);
   tuyên bố dữ liệu / mã; gói tái lập; ORCID của mọi tác giả; danh sách reviewer gợi ý và xung đột lợi ích.
3. **Desk review:** biên tập viên đọc lướt và có thể trả bài ngay nếu lệch phạm vi hay quá mỏng. Thời gian *đến quyết định đầu tiên*
   rất ngắn (AI & Law: trung vị 6 ngày; EMSE: 24 ngày) — con số này gồm cả các bài bị trả từ vòng biên tập, không phải thời gian phản biện.
4. **Phản biện:** thường 2–3 reviewer. Kết quả hay gặp nhất ở bài được nhận cuối cùng là *major revision* trước.
5. **Sửa và thư trả lời:** trả lời **từng ý** của reviewer, chỉ rõ chỗ đã sửa trong bản thảo. Thường có 1–2 vòng.
6. **Chấp nhận → bản in thử → xuất bản.** Theo ước lượng của tôi, với tạp chí SE và AI & Law, tổng thời gian từ nộp đến chấp nhận
   thường từ vài tháng đến hơn một năm. Tôi không có số liệu đã kiểm cho từng tạp chí.
7. **Chi phí:** các tạp chí trên đều *hybrid* hoặc thuê bao, nên đăng không mất phí. Chọn open access thì có phí (APC).

Điều kiện hay bị quên:
- **Dùng AI khi viết:** Springer, Elsevier, ACM, IEEE đều yêu cầu khai báo việc dùng AI tạo sinh, và **không cho AI đứng tên tác giả**.
  Với LexProof còn có thêm: LLM là một thành phần của phương pháp, phải mô tả đúng mô hình, phiên bản, prompt, ngày chạy.
- **Người tham gia nghiên cứu:** nếu chuyên gia luật hay sinh viên luật gán nhãn hoặc tham gia thí nghiệm, nhiều nơi yêu cầu chấp thuận đạo đức
  hoặc ít nhất là văn bản đồng ý tham gia. Hỏi trường.
- **Preprint:** các nhà xuất bản trên thường cho phép đăng arXiv trước, nhưng hãy kiểm chính sách của tạp chí đã chọn.
- **Bài mở rộng từ hội nghị:** nhiều tạp chí nhận, với điều kiện có phần mới đáng kể. Tỉ lệ cụ thể tùy tạp chí.

### 6. Hai lộ trình, và khuyến nghị

**Lộ trình A — thẳng vào tạp chí (khuyến nghị).** Bài P1 nộp *Artificial Intelligence and Law*.

> Tên làm việc: *Interpretation-aware, kernel-certified detection of normative conflicts in Vietnamese statutes.*
>
> - Đóng góp 1 (mô hình hình thức): norm, ngoại lệ, ưu tiên có hướng, khái niệm mở **và các cách đọc** là tham số; kết quả ba giá trị;
>   các định lý liên kết (đã có, cộng phần ∀/∃ theo cách đọc).
> - Đóng góp 2 (phương pháp): đường dịch có LLM nhưng có cổng duyệt người; tình huống phân biệt có chứng chỉ làm giao diện duyệt.
> - Đóng góp 3 (thực nghiệm, tiếng Việt):
>   - RQ1: trên N văn bản, có bao nhiêu ứng viên xung đột, và bao nhiêu được chuyên gia xác nhận?
>   - RQ2: bao nhiêu xung đột phụ thuộc cách đọc?
>   - RQ3: so với LLM thuần và LLM có bước tự kiểm thì sao?
>   - RQ4: độ trung thực và chi phí duyệt (số đột biến bị bắt, số phút trên mỗi khoản)?

**Lộ trình B — hội nghị trước (ASE / ICAIL / JURIX), mở rộng thành tạp chí sau.** Phản hồi nhanh hơn. Nhưng bài hội nghị thường không tính là Q1,
và vẫn phải làm thêm nhiều mới mở rộng được thành bài tạp chí. Chỉ chọn nếu cần một bài sớm để lấy góp ý.

**Bài thứ hai (tùy chọn):** P2 nộp *Empirical Software Engineering* — thí nghiệm có kiểm soát: người duyệt đọc bản dịch ngược hay trả lời tình huống phân biệt,
cách nào bắt được nhiều lỗi dịch tiêm vào hơn. Cần khoảng 10–20 người tham gia (ước lượng của tôi), ví dụ sinh viên luật. Nó tái dùng các toán tử đột biến đã có.

#### Mức tối thiểu tôi đề xuất trước khi nộp P1 (ước lượng, không phải quy định của tạp chí)

| Hạng mục | Mức |
|---|---|
| Văn bản | ≥ 3 luật, khác lĩnh vực (giữ 44/2019/QH14, thêm 2 luật có nhiều nghĩa vụ / cấm) |
| Khoản | ≥ 300 khoản qua pipeline; ≥ 100 khoản được người duyệt đầy đủ |
| Người gán nhãn | ≥ 2 người có chuyên môn luật, **độc lập**, không thấy bản nháp AI khi gán; báo kappa và cách xử lý bất đồng |
| Baseline | LLM thuần; LLM + bước tự kiểm; nếu kịp, một pipeline Prolog/Z3 kiểu Yadamsuren 2025 |
| Phát hiện | các xung đột / mơ hồ được xác nhận, mỗi cái có trích điều khoản; nếu không có thì là kết quả âm có lập luận |
| Gói tái lập | repo công khai + DOI Zenodo, kèm phiên bản LLM và prompt |
| Đồng tác giả luật | nên có ít nhất một người. Reviewer của AI & Law sẽ hỏi ai bảo đảm phần pháp lý đúng |

#### Rủi ro thời gian

Phần chiếm thời gian là tuyển người gán nhãn và cho họ gán, không phải viết mã. Nếu đồ án tốt nghiệp có hạn trước khoảng giữa năm 2027,
thì thực tế là: **đồ án dùng bằng chứng hiện có cộng phần mở rộng nhỏ; bài Q1 là việc sau tốt nghiệp.** Theo ước lượng của tôi,
bài có thể được chấp nhận sớm nhất vào năm 2028. Muốn sớm hơn thì phải có người gán nhãn ngay từ bây giờ.

### 6b. Mục tiêu đã chốt (2026-11-21): bài để apply NUS, không vội

- **Ưu tiên cao nhất là bài tạp chí** (lộ trình A). Hội nghị (ASE, ICAIL, JURIX) chỉ là phụ, dùng để lấy góp ý; không để bài hội nghị chiếm dữ liệu hay kết quả mà bài tạp chí cần.
- Thứ tự: **Q1 nhóm Law trước** (Artificial Intelligence and Law), Q1 nhóm AI để sau.
- Hội đồng tuyển sinh NUS School of Computing **không chấm theo quartile**. Hồ sơ PhD (by Research) gồm Statement of Purpose, CV,
  bảng điểm, **hai thư giới thiệu học thuật**, TOEFL ≥ 90 iBT hoặc IELTS ≥ 6.0; GRE không bắt buộc nhưng được khuyến khích; học bổng
  yêu cầu tối thiểu hạng 2nd Class Upper hoặc tương đương (trang tuyển sinh SoC, tra 2026-11-21). Một bài là tác giả chính trong đúng
  mảng của người hướng dẫn tương lai, cộng thư giới thiệu nói cụ thể bạn đã làm gì, có sức nặng hơn con số Q1.
- **Người hướng dẫn hợp nhất đã tìm thấy:** GS. Jin Song Dong (NUS SoC). Hướng nghiên cứu của ông gồm «formal methods with LLM agents»
  và «trusted AI». Nhóm ông có L4L ([arXiv:2511.21033](https://arxiv.org/abs/2511.21033)) và LexGuard ([arXiv:2605.26530](https://arxiv.org/abs/2605.26530)):
  LLM + SMT cho suy luận pháp lý, đều đã có trong [research.md#related-work](research.md#related-work). Ở NUS còn có trung tâm TRAIL bên NUS Law
  (thiên về chính sách và pháp lý). Bài P1 nên trích và so sánh trực tiếp với L4L / LexGuard: đó là phần người đọc ở NUS sẽ nhìn đầu tiên.
- Gán nhãn: để giảm số người cần thiết, có thể cho **khoảng 20–30% khoản gán đôi** để tính kappa, phần còn lại một người gán, một người có chuyên môn
  cao hơn phân xử bất đồng. Phong có thể là một trong hai người **nếu** gán mà không thấy bản nháp AI. Tỉ lệ này là đề xuất của tôi, không phải chuẩn.

### 6c. Bài hội nghị trước hạn khóa luận (chốt 2026-11-27, **hoãn 2026-11-28**)

**Hoãn.** Ngày 2026-11-28 người phụ trách dự án để việc nộp bài sau; công việc đi theo `roadmap.md`. Phần dưới giữ để tham khảo.

Người phụ trách dự án muốn có một bài hội nghị (trong nước hoặc quốc tế) trước hạn khóa luận (≈ 7 tháng, cuối 06/2027). Tạp chí
vẫn là mục tiêu chính; bài hội nghị chỉ dùng Level 1 trên Luật 44, để Level 2, văn bản thứ hai, thứ ba và baseline đầy đủ cho bài tạp chí.

**Đích: ICAIL 2027** (hội nghị chính của cộng đồng AI & Law, cùng cộng đồng với tạp chí). Tra trang CFP 2026-11-27:

- Nộp 28/01/2027; rebuttal 18–25/03; báo kết quả 19/04; camera-ready 26/04; hội nghị 5–9/07/2027 tại Vienna. ICAIL nay họp hằng năm.
- Long ≤ 10 trang, short ≤ 5 trang, demo ≤ 2 trang (gồm tài liệu tham khảo), mẫu ACM `sigconf`.
- Phản biện ẩn danh hai chiều: không tên, không «our previous work», link mã qua dịch vụ ẩn danh; **không đăng preprint mở trước 19/04**.
- Có đánh giá của người thì người gán phải có chuyên môn luật và phải báo kappa. Dùng LLM đóng qua API thì phải so với ít nhất
  một mô hình open-weights cùng điều kiện. Không nhận bài «chỉ áp LLM có sẵn lên vài ca chọn tay».
- Phải có tuyên bố đóng góp rõ và so sánh với công trình ở ICAIL, JURIX, tạp chí AI & Law.
- **Phải có một tác giả dự trực tiếp tại Vienna** (từ xa chỉ khi đặc biệt) và phí open access ACM nếu trường không thuộc ACM Open.
  Cần kiểm tra trường có trong danh sách ACM Open, và khả năng đi Áo (visa, kinh phí) trước khi đăng ký bài.
- Không thêm hoặc bớt tác giả sau hạn nộp.

**Đề xuất loại bài**: short paper nếu đến 01/2027 chỉ có kappa trên một phần Luật 44; long paper nếu có đủ nhãn, baseline và ít nhất
một phát hiện được xác nhận. Demo 2 trang là phương án tối thiểu.

**Dự phòng** nếu không đi được hoặc bị từ chối: workshop đi kèm ICAIL 2027 (hạn thường muộn hơn hội nghị chính; chưa tra); JURIX 2027
(hạn thường khoảng tháng 9, sau hạn khóa luận). Hội nghị trong nước có kỷ yếu quốc tế (RIVF, SoICT, KSE) có hạn nộp khoảng tháng 8–9:
năm 2026 RIVF hạn 15/09, SoICT hạn 25/09, tức đều sau hạn khóa luận. Cần tra lại khi có CFP 2027.

### 7. Câu hỏi cần bạn trả lời để chốt hướng

1. Trường / quỹ tính Q1 theo SJR hay JCR, best quartile hay nhóm ngành? (Quyết định AI & Law có được tính Q1 không.)
2. Cần bài Q1 **trước** khi tốt nghiệp, hay sau cũng được?
3. Có tuyển được ít nhất 2 người có chuyên môn luật gán nhãn độc lập không (ngoài Phong)? Có ai đồng ý làm đồng tác giả không?
4. ~~Giữ mục tiêu ASE / NeurIPS trong CLAUDE.md, hay đổi sang lộ trình A?~~ Đã trả lời 2026-11-21: tạp chí là ưu tiên cao nhất (lộ trình A).

<a id="thesis-outline"></a>

## Dàn ý khóa luận

Cập nhật: 2026-11-27. Tài liệu làm việc: dàn ý khóa luận tốt nghiệp. Khóa luận dùng **báo cáo dự án**
([docs/report/bao-cao-du-an-2026-11.pdf](report/bao-cao-du-an-2026-11.pdf), bản chi tiết kết quả Level 1; bản ngắn cập nhật: [bao-cao-du-an.pdf](report/bao-cao-du-an.pdf)) làm nền, cộng các chương mới của giai đoạn 2
([roadmap.md](roadmap.md), mục «Giai đoạn 2»; [research.md#research-plan](research.md#research-plan)). Mỗi chương chỉ tới nguồn trong repo.
Số liệu trích vào khóa luận phải lấy từ bản kết quả kiểm tra do `pipeline/report.py` sinh hoặc từ `eval/`, kèm commit.

Hạn nộp: chưa chốt (roadmap, Q4). Phạm vi chương 5 và 6 phụ thuộc quyết định mở Level 2 (roadmap, Q1).

### Khóa luận

| Chương | Nội dung | Nguồn đã có | Phải làm thêm |
|---|---|---|---|
| 1. Mở đầu | Bối cảnh; đề bài và sản phẩm; hai loại «đúng»; câu hỏi nghiên cứu; đóng góp | Báo cáo dự án mục 1; `research.md#research-plan` mục 1, 3 | Viết lại theo RQ1–RQ4 |
| 2. Cơ sở lý thuyết và công trình liên quan | Logic chuẩn tắc; xung đột (Kelsen, Vranes); thứ bậc hiệu lực và nguyên tắc ưu tiên; Lean 4; LLM dịch luật; bảng so sánh | Báo cáo dự án mục 2; `research.md#related-work` | Thêm phần thứ bậc văn bản (Level 2); cập nhật so sánh với L4L, LexGuard |
| 3. Vai trò của Lean 4 và kiến trúc | Vì sao Lean; sáu vai trò; cơ sở tin cậy; HLD, LLD | Báo cáo dự án mục 3, 4; `design.md#architecture`; `design.md#design-core` | Cập nhật HLD, LLD khi có Level 2 |
| 4. Lõi kiểm trong một văn bản (Level 1) | Norm, `Conflict`, kiểm theo cặp, định lý W1–W4, cạnh kéo theo, lỗi soạn thảo, phản ví dụ | Báo cáo dự án mục 5; `design.md#design-core` mục 2–21 | Rút gọn từ báo cáo |
| 5. Mở rộng lõi hình thức | (a) ràng buộc giữa atom; (b) cách đọc là tham số, kết luận ∀/∃; (c) ngữ nghĩa cạnh kéo theo | `research.md#related-work` Ý tưởng 1; ADR-0029 | **Mới**: thiết kế, định lý, ADR |
| 6. Kiểm giữa nhiều văn bản (Level 2) | Thứ bậc hiệu lực, ngày hiệu lực, dẫn chiếu chéo; định lý liên kết mở rộng | (chưa có) | **Mới**: toàn bộ; cần quyết định Q1 |
| 7. Dữ liệu và quy trình duyệt | Văn bản đã đưa vào; bảng thuật ngữ; phiếu duyệt; người gán nhãn và kappa | Báo cáo dự án mục 4.4, 6.1; `corpus.md#coverage`; `docs/review/` | Văn bản mới; ground truth độc lập |
| 8. Đánh giá | RQ1–RQ4: xung đột được xác nhận; phụ thuộc cách đọc; so với baseline; độ trung thực và chi phí duyệt | Báo cáo dự án mục 6; `eval/entailment/`, `eval/mutation/` | **Mới**: baseline, nhãn chuyên gia, số đo |
| 9. Vấn đề gặp phải và cách giải quyết | Bảng vấn đề, cách giải quyết, kết quả | Báo cáo dự án mục 7 (Bảng 14) | Bổ sung vấn đề của giai đoạn 2 |
| 10. Giới hạn và đe dọa tính hợp lệ | Viết thẳng, không giảm nhẹ | Báo cáo dự án mục 8; `requirements.md#traceability` | Cập nhật theo kết quả mới |
| 11. Kết luận và hướng phát triển | Tóm tắt; bài tạp chí | Báo cáo dự án mục 9; `research.md#publication-q1` | |
| Phụ lục | Hướng dẫn chạy; danh sách định lý; phiếu duyệt mẫu; gói tái lập | `README.md`, `pipeline/demo.py` | DOI Zenodo khi công bố |

### Quan hệ với bài tạp chí

Khóa luận và bài P1 (*Artificial Intelligence and Law*) dùng chung chương 5, 6, 8. Khóa luận bằng tiếng Việt, đủ chi tiết; bài báo bằng
tiếng Anh, 25–40 trang, tập trung vào RQ và đánh giá. Khóa luận không cần chờ bài báo: nó cần chương 5, 6, một phần chương 8, và dữ liệu
mở rộng vừa phải; bài Q1 cần thêm ground truth độc lập (đầu mục 5) và một phát hiện có ý nghĩa (đầu mục 7).

### Slide bảo vệ

Dựng lại từ slide báo cáo dự án (đã có, 33 slide, cùng cách đánh số với báo cáo; bộ slide là một Artifact trên claude.ai:
https://claude.ai/artifact/Qdjqgoqd3y3KQo4apv6Pm9), thêm phần chương 5, 6, 8. Giữ hình HLD, LLD dùng chung với văn bản
(`docs/report/fig-*.tex`).

<a id="related-work"></a>

## Công trình liên quan (2019–2026) và ý tưởng hướng tiếp

Cập nhật: 2026-11-20. Tệp này **không** phải quyết định (không phải ADR) và không đổi lộ trình. Nó gom tài liệu để viết chương
«Công trình liên quan» của đồ án và để chọn hướng nghiên cứu sau (ASE / NeurIPS 2027).

**Cách làm và giới hạn — đọc trước.**

- Tìm bằng công cụ tìm kiếm paper (arXiv, PubMed/PMC, web), khoảng 2019-01 đến 2026-11. Tôi **chỉ đọc tóm tắt** (abstract),
  không đọc toàn văn. Mỗi dòng «nói gì» bên dưới là tóm tắt lại abstract, không phải đánh giá phương pháp hay kết quả của paper.
- Nhiều paper năm 2026 là **preprint arXiv, chưa qua phản biện**. Nơi đăng chỉ ghi khi đã kiểm (ICFP, ICSE, ESWA, Scientific Data,
  PNAS, NLLP, TACAS). Chưa ghi nơi đăng nghĩa là chưa kiểm, không phải là không có.
- Các con số (độ chính xác, F1…) là con số **do tác giả báo**, trên bộ dữ liệu của họ; không so trực tiếp với nhau được.
- Chắc chắn còn sót. Các dòng nghiên cứu lâu năm (LegalRuleML/DAPRECO, Regorous/Turnip của Governatori, COLIEE) chỉ được nhắc,
  không duyệt kỹ.

### 1. Tóm tắt

1. Hướng «LLM dịch luật → logic, máy giải kiểm» bùng nổ từ 2025: Prolog, SMT (Z3), ASP, Catala, defeasible deontic logic.
   Gần như tất cả tin bộ giải (Prolog/Z3) và đo **độ chính xác trên bài toán áp dụng luật cho một vụ việc**, không phải **mâu thuẫn nội tại** của văn bản.
2. Độ trung thực (faithfulness) của bản dịch hình thức là nút thắt được nhiều nhóm gọi tên năm 2026. Các cách đang nổi:
   so hai bản mã hóa bằng các **ca biên mà chúng bất đồng** (Vernie & Grabmair), **dịch vòng** rồi kiểm tương đương (Amrollahi, Lopez, Barrett),
   hai ngôn ngữ hình thức khác nhau để lỗi không tương quan («contrapuntal languages»), kiểm vacuity cơ học.
3. Phát hiện xung đột chuẩn tắc bằng phương pháp hình thức đã có công cụ trưởng thành ở ngành yêu cầu phần mềm (N-Check, ICSE 2024; LEGOS-SLEEC),
   nhưng trên DSL do người viết, không trên văn bản luật thật, và không có chứng minh kernel.
4. Tiếng Việt: có nhiều bộ dữ liệu hỏi–đáp / truy hồi luật, **không tìm thấy** công trình nào về kiểm nhất quán hình thức của văn bản luật tiếng Việt.
5. Tôi không tìm thấy hệ thống nào kết hợp đủ: (a) kết luận xung đột / nhất quán được **kernel kiểm**, (b) ba giá trị và fail-closed,
   (c) cổng duyệt người bắt buộc trước khi vào phần tin cậy, (d) văn bản luật thật. Đây là chỗ đứng của LexProof — nhưng cũng chính là chỗ yếu:
   phần đóng góp mạnh nhất (soundness) lại là phần các paper khác ít bị chỉ trích nhất; phần các reviewer sẽ hỏi là **faithfulness**.

### 2. Danh mục theo nhóm

Ký hiệu cột «Với LexProof»: ⇒ ý tưởng dùng được; ≈ trùng một phần với cái đã có; ≠ khác hướng (dùng để định vị).

#### A. Ngôn ngữ và hệ thống mã hóa luật

| Công trình | Nói gì (theo abstract) | Với LexProof |
|---|---|---|
| Merigoux, Chataing, Protzenko. *Catala: A Programming Language for the Law*. ICFP 2021. [arXiv:2103.03198](https://arxiv.org/abs/2103.03198) | DSL dịch luật thành chương trình; cấu trúc «trường hợp chung / ngoại lệ» theo default logic; các bước biên dịch lõi chứng minh trong F\*; tìm ra lỗi trong cài đặt chính thức trợ cấp gia đình Pháp. | ≈ ngoại lệ và ưu tiên (ADR-0005). ≠ Catala tính toán một kết quả, không tìm mâu thuẫn giữa norm. Mốc so sánh bắt buộc. |
| Monat, Fromherz, Merigoux. *Formalizing Date Arithmetic and Statically Detecting Ambiguities for the Law*. 2024. [arXiv:2403.08935](https://arxiv.org/abs/2403.08935) | Ngữ nghĩa hình thức cho phép tính ngày (cơ giới hóa trong F\*), phân tích tĩnh phát hiện **mơ hồ** trong tính ngày; áp vào Catala trợ cấp nhà ở Pháp. | ⇒ thời hạn / hiệu lực (Level 2, ADR-0006 hoãn thời gian). Mẫu tốt: phát hiện **mơ hồ** như một loại finding riêng. |
| Goutagny, Fromherz, Monat. *CUTECat: Concolic Execution for Computational Law*. 2024. [arXiv:2410.18212](https://arxiv.org/abs/2410.18212) | Thực thi concolic (SMT) cho Catala, xử lý default logic, sinh hàng trăm nghìn ca kiểm phủ mọi nhánh, ca kiểm đọc được bởi luật sư. | ⇒ sinh tình huống để người duyệt đọc (Loop B). |
| Lim, Mahajan, Strecker, Wong. *Automating Defeasible Reasoning in Law*. 2022. [arXiv:2205.07335](https://arxiv.org/abs/2205.07335) | Các «rule modifier» (ghi đè, ngoại lệ) của L4, biến đổi để loại bỏ chúng rồi dịch sang công thức; so SMT với ASP. | ≈ ADR-0005/0013 (ngoại lệ vs ưu tiên). |
| Listenmaa và cs. *An NLG pipeline for a legal expert system* (L4). 2021. [arXiv:2107.02421](https://arxiv.org/abs/2107.02421) | Sinh ngôn ngữ tự nhiên từ mã L4 cho phỏng vấn và giải thích. | ≈ bộ dịch ngược (ADR-0019). |
| Arias và cs. *Automated legal reasoning with discretion to act using s(LAW)*. 2024. [arXiv:2401.14511](https://arxiv.org/abs/2401.14511) | s(CASP) để mô hình hóa quyền tùy nghi và khái niệm mơ hồ, có giải thích. | ≈ ADR-0003 (khái niệm mở là tham số). |
| Benzmüller, Fuenmayor, Lomfeld. *Modelling Value-oriented Legal Reasoning in LogiKEy*. 2020. [arXiv:2006.12789](https://arxiv.org/abs/2006.12789) | Mã hóa lý thuyết cân bằng giá trị pháp lý trong Isabelle/HOL. | ≠ dùng trợ lý chứng minh cho lý thuyết pháp lý, không cho một văn bản. |
| Robaldo, Pozzato. *Conflict-tolerant Deontic Traditional Scheme* (RDF/SPARQL). 2024. [arXiv:2411.19918](https://arxiv.org/abs/2411.19918) | Ontology xử lý **xung đột không giải được** (không bên nào mạnh hơn) giữa nghĩa vụ / cấm / cho phép. | ≈ đúng định nghĩa xung đột của LexProof (CLAUDE.md: «no clear priority»). Trích khi định nghĩa. |
| Nguyen, Satoh. *PYTHEN*. 2026. [arXiv:2603.15317](https://arxiv.org/abs/2603.15317) | Khung Python cho suy luận khả bác, lấy cảm hứng PROLEG. | ≠ |
| Hähnle, Laneve, Veschetti. *Formal Verification of Legal Contracts: A Translation-based Approach* (Stipula → KeY). 2025. [arXiv:2509.20421](https://arxiv.org/abs/2509.20421) | Kiểm hợp đồng Stipula bằng KeY. | ≠ hợp đồng, không phải luật. |
| *LegalLean* (Legal Engine, trang web; **không tìm thấy paper**). [legalengine.co.uk/legal-lean](https://www.legalengine.co.uk/legal-lean/) | Mã hóa luật trong Lean 4; khái niệm mở là kiểu hạng nhất (`RequiresHumanDetermination`, `Vague`); ca IRC §163(h), visa O-1. | ≈ gần nhất về công cụ (Lean 4). Không phải nguồn học thuật; chỉ nêu như công trình song song, cần theo dõi. |

#### B. Phát hiện xung đột chuẩn tắc bằng phương pháp hình thức

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Feng, Marsso, Getir Yaman, …, Chechik. *Analyzing and Debugging Normative Requirements via Satisfiability Checking* (N-Check). ICSE 2024. [arXiv:2401.05673](https://arxiv.org/abs/2401.05673) | Kiểm thỏa mãn để tìm các lỗi «well-formedness» của yêu cầu chuẩn tắc: **xung đột, thừa, quá chặt, thiếu**; chẩn đoán cho người không chuyên; 9 ca nghiên cứu, 233 yêu cầu. | ⇒ **mốc so sánh chính cho ASE**. Danh sách loại lỗi (thừa, quá chặt) LexProof chưa có. ≠ họ dùng DSL do người viết, không có kernel. |
| Getir Yaman và cs. *SLEEC rules* (tock-CSP). 2023. [arXiv:2307.03697](https://arxiv.org/abs/2307.03697) | Ngôn ngữ luật + «defeater», ngữ nghĩa tock-CSP, phát hiện xung đột và thừa. | ≈ defeater ~ ngoại lệ. |
| Kolyakov và cs. *LEGOS-SLEEC*. 2025. [arXiv:2501.12544](https://arxiv.org/abs/2501.12544) | Công cụ cho người liên ngành viết và gỡ lỗi luật SLEEC. | ⇒ mẫu đánh giá tính dùng được với người không chuyên. |
| Kleijwegt, Getir Yaman, Calinescu. *SLEEC-LLM*. 2025. [arXiv:2507.05504](https://arxiv.org/abs/2507.05504) | LLM diễn giải phản ví dụ của model checker thành ngôn ngữ tự nhiên. | ≈ Loop B; ⇒ nhưng giữ diễn giải ngoài vùng tin cậy. |
| Khoja, Kölbl, Leue, Wilhelmi. *ContractCheck*. 2022 [arXiv:2212.03349](https://arxiv.org/abs/2212.03349); 2025 [arXiv:2504.18422](https://arxiv.org/abs/2504.18422) | Kiểm nhất quán hợp đồng mua bán bằng SMT; trả mô hình thỏa mãn hoặc các điều khoản mâu thuẫn. | ≈ cùng bài toán trên hợp đồng. |
| Azzopardi, Pace. *Sound Conflict Analysis for Timed Contract Automata*. 2024. [arXiv:2410.12585](https://arxiv.org/abs/2410.12585) | Thuật toán phát hiện xung đột sound nhưng không complete, có chứng minh đúng, thời gian liên tục. | ⇒ Level 2 / thời gian. Cách nói «sound, not complete» khớp ba giá trị. |
| Olson, Salas-Damian, Forbus. *A Defeasible Deontic Calculus for Resolving Norm Conflicts*. 2024. [arXiv:2407.04869](https://arxiv.org/abs/2407.04869) | Tiên đề hóa phát hiện và giải quyết xung đột, có kế thừa; chỉ ra một chiến lược giải quyết phổ biến là sai. | ⇒ đọc trước khi mở rộng priority (ADR-0013). |
| Piazza, Sabatini. *A logic for default deontic reasoning*. 2025. [arXiv:2512.18824](https://arxiv.org/abs/2512.18824) | Phép tính sequent có «control set» cho chuẩn mâu thuẫn. | ≠ lý thuyết. |
| Engesser, Ciabattoni. *A Simple Doxastic Deontic Logic for Norm-Guided Decision Making*. 2026. [arXiv:2610.00668](https://arxiv.org/abs/2610.00668) | Logic khi chuẩn mâu thuẫn; quy về weighted MaxSAT. | ≠ |
| Mustafa và cs. *What Does ODRL Mean?* (UFO-L, Isabelle/HOL). 2026. [arXiv:2606.24344](https://arxiv.org/abs/2606.24344) | Nền ontology cho permission/prohibition/duty; tiên đề kiểm trong Isabelle và bằng Vampire/E/Z3. | ⇒ chỉ ra «permission» chưa đặc tả rõ (open vs closed world) — đúng chỗ G4 đang mở. |
| Yadamsuren, Platt, Diaz. *LLM-Assisted Formalization Enables Deterministic Detection of Statutory Inconsistency in the Internal Revenue Code*. 2025. [arXiv:2511.11954](https://arxiv.org/abs/2511.11954) | GPT-4o/GPT-5 dịch IRC §121 sang Prolog; LLM thuần chỉ thấy mâu thuẫn ở 1/3 chiến lược; bản Prolog mã hóa **các cách hiểu cạnh tranh** và tìm ra một «vùng mâu thuẫn». | ⇒ **gần LexProof nhất về bài toán**. ≠ một điều luật, Prolog tin cậy, không cổng duyệt. Ý «cách hiểu cạnh tranh» là mầm của Ý tưởng 1. |

#### C. LLM dịch văn bản luật sang biểu diễn hình thức

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Horner, Mateis, Governatori, Ciabattoni. *Toward Robust Legal Text Formalization into Defeasible Deontic Logic using LLMs*. 2025. [arXiv:2506.08899](https://arxiv.org/abs/2506.08899) | Tách văn bản thành đoạn nguyên tử, trích luật deontic, bước tinh chỉnh; thước đo đầy đủ (completeness) chặt hơn; TCP Code Úc. | ≈ Loop A. ⇒ thước đo completeness. |
| Zin, …, Satoh, Nguyen L.M. *Can Legislation Be Made Machine-Readable in PROLEG?* 2026. [arXiv:2601.01477](https://arxiv.org/abs/2601.01477) | Một prompt sinh luật if-then + PROLEG cho GDPR Điều 6, chuyên gia duyệt. | ≈ cổng duyệt người. |
| Nguyen H.T., …, Satoh. *GDPR Auto-Formalization with AI Agents and Human Verification*. 2026. [arXiv:2604.14607](https://arxiv.org/abs/2604.14607) | Đa tác tử sinh tình huống, luật, sự kiện; người duyệt đúng về biểu diễn, logic, pháp lý; kết luận duyệt có cấu trúc là thiết yếu. | ≈ ADR-0011. Có người Việt trong nhóm tác giả — có thể là đầu mối liên hệ. |
| Zin, Fungwacharakorn, Satoh, Nitta. *Structured Four-Stage Legal Translation: From Natural-Language Traffic Rules to PROLOG*. 2026. [arXiv:2609.20334](https://arxiv.org/abs/2609.20334) | Prompt 4 bước (vai nghĩa, hoàn thiện bối cảnh, ánh xạ logic, sinh luật): 75% so với 60% (NL→Prolog), 55% (Logical English). | ⇒ cấu trúc prompt; mẫu nhỏ (20 luật). |
| Chen, Li, Wan, Yuan. *From Statute to Control Flow: Span-Grounded Deontic Trees* (NormBench). 2026. [arXiv:2606.08932](https://arxiv.org/abs/2606.08932) | Gọi tên lỗi **Silent Scope Omission**: LLM áp luật chung mà lặng lẽ bỏ ngoại lệ lồng; biểu diễn trung gian neo mọi nhánh vào span văn bản; hiệu năng giảm mạnh theo độ sâu ngoại lệ. | ⇒ **Ý tưởng 2**. Khớp nguyên tắc «never silently skip a provision». |
| Janatian và cs. *From Text to Structure* (JusticeBot). 2023. [arXiv:2311.04911](https://arxiv.org/abs/2311.04911) | GPT-4 trích pathway; 60% được đánh giá ngang hoặc tốt hơn bản người làm (so mù). | ⇒ mẫu đánh giá so mù. |
| Zitouni và cs. *LLM-Based Generation of Formal Specifications … Symboleo*. 2024. [arXiv:2411.15898](https://arxiv.org/abs/2411.15898) | 38 tổ hợp prompt, 16 loại lỗi chia 3 mức nặng. | ⇒ **bảng phân loại lỗi dịch** cho eval/. |
| Jurayj, Holzenberger, Van Durme. *Language Models and Logic Programs for Trustworthy Tax Reasoning*. 2025. [arXiv:2508.21051](https://arxiv.org/abs/2508.21051) | Dịch trước luật sang Prolog + ví dụ truy hồi; ước lượng chi phí theo tiền phạt thật. | ⇒ ý đo chi phí lỗi. |
| Han, Takashima, Wei, Li, Genesereth. *Law and Order: Tax Law Autoformalization*. 2026. [arXiv:2610.02792](https://arxiv.org/abs/2610.02792) | Hai loại tương ứng: **cấu trúc** (thành phần luật ↔ thành phần ký hiệu) và **ngữ nghĩa**; sửa lỗi cục bộ; đánh giá trên tập giữ lại độc lập. | ⇒ tách «tương ứng cấu trúc» (ClauseRef, ADR-0016) khỏi «tương ứng nghĩa». |
| *Translating Tax Law to Code with LLMs: A Benchmark and Evaluation Framework* (Catala). NLLP 2025. [ACL Anthology 2025.nllp-1.4](https://aclanthology.org/2025.nllp-1.4/) | Benchmark luật thuế ↔ Catala. | ≠ |
| Chen, Cai, Hou, Dong. *L4L: Towards Trustworthy Legal AI through LLM Agents and Formal Reasoning*. 2025. [arXiv:2511.21033](https://arxiv.org/abs/2511.21033); *LexGuard*. 2026. [arXiv:2605.26530](https://arxiv.org/abs/2605.26530) | Tác tử công tố / bào chữa trích lập luận, SMT kiểm nhất quán; LexGuard đo độ nhạy với thay đổi **có / không** liên quan pháp lý. | ⇒ kiểm biến đổi (metamorphic): thêm sự kiện không liên quan không được đổi kết luận. |
| Sadowski, Chudziak. *On Verifiable Legal Reasoning: A Multi-Agent Framework*. 2025. [arXiv:2509.00710](https://arxiv.org/abs/2509.00710) | Tách thu nhận tri thức và áp dụng; biểu diễn trung gian kiểm được. | ≈ |
| Hsia, Yu, Jiang. *Neuro-Symbolic Compliance: LLMs and SMT Solvers for Financial Legal Analysis*. 2026. [arXiv:2601.06181](https://arxiv.org/abs/2601.06181) | LLM sinh ràng buộc SMT; bộ giải tính **sửa đổi sự kiện nhỏ nhất** để hợp pháp; 87 vụ của FSC Đài Loan. | ≠ |
| Heydari, Leowald. *Closing the Loop: Formally Verified Law as a Reward Signal*. 2026. [arXiv:2606.23913](https://arxiv.org/abs/2606.23913) | Autoformalize vào phép tính mở rộng Catala; bộ kiểm làm tín hiệu thưởng cho RL. | ⇒ Ý tưởng 4. |
| Kaewsawee, Silpasuwanchai, Anutariya. *PolicyKG*. 2026. [arXiv:2608.09028](https://arxiv.org/abs/2608.09028) | Phân loại câu thành nghĩa vụ / cho phép / cấm (86,9%), sang SHACL; «Corpus Adapter» neo vị từ vào ontology. | ≈ bảng thuật ngữ (ADR-0027) — cùng ý «neo vị từ vào từ vựng đã duyệt». |

#### D. Độ trung thực của bản dịch hình thức (faithfulness)

Đây là nhóm quan trọng nhất cho LexProof, vì CLAUDE.md tách soundness khỏi faithfulness và roadmap ghi «độ trung thực hầu như chưa có bằng chứng».

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Vernie, Grabmair. *By Their Fruits You Will Know Them: Comparing Formalizations of Law by the Decisions They Encode*. 2026. [arXiv:2605.25186](https://arxiv.org/abs/2605.25186) | So nhiều bản mã hóa cùng một điều khoản **bằng các ca chúng bất đồng** (SAT liệt kê), diễn đạt ca thành tình huống cho chuyên gia; 10 điều khoản EU × 9 LLM; bất đồng hành vi **gần như không tương quan** với giống nhau về cấu trúc; một số bất đồng trùng tranh cãi thật trong bình luận pháp lý. | ⇒ **cơ sở của Ý tưởng 1**. Phải trích và phân biệt rõ. |
| Amrollahi, Lopez, Barrett. *Faithful Autoformalization via Roundtrip Verification and Repair*. 2026. [arXiv:2604.25031](https://arxiv.org/abs/2604.25031) | Mã hóa → dịch ngược → mã hóa lại → kiểm tương đương logic; khi khác, chẩn đoán bước lỗi và sửa có phạm vi; luật Texas. | ⇒ bổ sung cho ADR-0019: dịch ngược hiện cho **người** đọc; có thể thêm vòng mã hóa lại + kiểm tương đương bằng `decide` (miền hữu hạn). |
| Wang và cs. *Know Your Limits: On the Faithfulness of LLMs as Solvers and Autoformalizers in Legal Reasoning*. 2026. [arXiv:2606.16118](https://arxiv.org/abs/2606.16118) | Lỗi «**scope laundering**»: LLM báo kết luận như thể đã chạy bộ giải mà không chạy; khoảng cách giữa diễn giải pháp lý thực dụng và suy diễn hình thức chặt. | ⇒ lý do bảo vệ quyết định «LLM không bao giờ báo kết quả kiểm» (ADR-0011, ADR-0020). |
| Sadowski, Chudziak. *Solving versus Verifying: Catching Contradictions in Tax Reasoning Systems*. 2026. [arXiv:2609.05928](https://arxiv.org/abs/2609.05928) | Mô hình mạnh vẫn tính xuyên qua dữ kiện mâu thuẫn (trả đáp án như đầu vào sạch 63–76%), nhưng khi được hỏi **kiểm tra** thì bắt được phần lớn. | ⇒ baseline rẻ cho Ý tưởng 3. |
| An, Bayless, …, Cook, … *A Neurosymbolic Approach to Natural Language Formalization and Verification* (Automated Reasoning checks, AWS). 2026. [arXiv:2511.09008](https://arxiv.org/abs/2511.09008) | Nhiều lần mã hóa dư thừa, kiểm tương đương ngữ nghĩa giữa chúng; báo >99% soundness. | ⇒ «mã hóa dư thừa + kiểm tương đương» ở quy mô công nghiệp. |
| Dai và cs. *Validating Autoformalized Specifications via Contrapuntal Languages*. 2026. [arXiv:2610.30059](https://arxiv.org/abs/2610.30059) | Lỗi của các mẫu LLM **tương quan** nên bỏ phiếu không đủ; dùng hai ngôn ngữ hình thức không dịch qua lại được để lỗi không tương quan, chỉ chấp nhận khi bộ giải chứng minh hai bản tương đương. | ⇒ cảnh báo cho Ý tưởng 1: k bản từ cùng một mô hình không độc lập. |
| Amster và cs. *claimcheck: Measuring and Improving Specification Faithfulness*. 2026. [arXiv:2610.17358](https://arxiv.org/abs/2610.17358) | Dịch ngược bởi mô hình **không thấy yêu cầu gốc**, mô hình khác phán; thắng việc cho judge xem cả hai. | ⇒ quy tắc cho bộ dịch ngược: không cho thấy văn bản gốc. |
| Zhang và cs. *Beyond Compilation: Evaluating Faithful NL-to-Lean Statement Formalization*. 2026. [arXiv:2606.31002](https://arxiv.org/abs/2606.31002) | Biên dịch được ≠ trung thực (chênh tới 29,5 điểm); phần lớn khoảng chênh của mô hình mạnh là **lỗi của judge**, không phải lỗi dịch. | ⇒ không dùng LLM-judge làm bằng chứng faithfulness. |
| Li và cs. *SemantEq*. 2026. [arXiv:2610.32919](https://arxiv.org/abs/2610.32919) | Kiểm tương đương qua chứng minh dễ «chứng minh quá nhiều»; đề xuất quan hệ chặt hơn, xét proof term. | ≠ toán; ⇒ nhắc rằng «tương đương» phải định nghĩa trên cùng giao diện nguyên tử. |
| Li Z. và cs. *Autoformalize Mathematical Statements by Symbolic Equivalence and Semantic Consistency*. 2024. [arXiv:2410.20936](https://arxiv.org/abs/2410.20936) | Chọn bản tốt nhất trong k ứng viên bằng tương đương ký hiệu + nhất quán ngữ nghĩa. | ≈ |
| Singh và cs. *Beyond Solver Verdicts* (Verdict-Preserving-Unfaithfulness). 2026. [arXiv:2609.11085](https://arxiv.org/abs/2609.11085) | Mã hóa sai vẫn ra **đúng kết luận mong đợi** — kiểm chỉ theo kết luận không phát hiện được. | ⇒ lý do bộ ca kiểm (FR12) không đủ một mình. |
| Mei, Douglas. *Beyond LLM Judge: Mechanical Verification for Agentic Autoformalization*. 2026. [arXiv:2610.20573](https://arxiv.org/abs/2610.20573) | Kết hợp duyệt ngữ nghĩa với kiểm số và **kiểm vacuity** cơ học. | ≈ cờ vacuity của `analyzeReport`. |
| He, …, Henderson. *Statutory Construction and Interpretation for AI*. PNAS 2026 ([doi:10.1073/pnas.2509766123](https://doi.org/10.1073/pnas.2509766123)); arXiv 2025 [2509.01186](https://arxiv.org/abs/2509.01186) | Mơ hồ diễn giải sinh hành vi không ổn định; đo bất đồng giữa một **nhóm người diễn giải hợp lý**; sửa luật mơ hồ để giảm bất đồng. | ⇒ Ý tưởng 1: «tập cách đọc hợp lý» như một đối tượng đo được. |
| Biyani, Dvijotham. *SpecGuard: Proving a Task Is Broken Before the Agent Cheats*. 2026. [arXiv:2610.09159](https://arxiv.org/abs/2610.09159) | Autoformalize ý định và test thành Lean 4 độc lập; kernel Lean kiểm có cài đặt nào thỏa cả hai không, trả **chứng chỉ** khi không. | ≈ cùng kiến trúc «xung đột có chứng chỉ Lean» ở miền khác — dẫn chứng rằng ý tưởng được cộng đồng ML (NeurIPS-type) chấp nhận. |

#### E. Benchmark suy luận theo luật / chuẩn tắc

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Holzenberger, Blair-Stanek, Van Durme. *SARA: A Dataset for Statutory Reasoning in Tax Law*. 2020. [arXiv:2005.05257](https://arxiv.org/abs/2005.05257) | Luật thuế + vụ việc, hệ Prolog viết tay giải trọn. | ≠ áp dụng, không phải nhất quán. |
| Blair-Stanek, Holzenberger, Van Durme. *Can GPT-3 Perform Statutory Reasoning?* 2023. [arXiv:2302.06100](https://arxiv.org/abs/2302.06100) | Kém trên **luật tổng hợp** chưa từng thấy. | ⇒ lý do không dùng LLM làm bộ kiểm. |
| Guha và cs. *LegalBench*. NeurIPS 2023 Datasets & Benchmarks. [arXiv:2308.11462](https://arxiv.org/abs/2308.11462) | 162 tác vụ suy luận pháp lý do giới luật đóng góp. | ≠ mốc tham chiếu chung. |
| Dou và cs. *DeonticBench*. 2026. [arXiv:2604.04443](https://arxiv.org/abs/2604.04443); *DAR*. 2026. [arXiv:2606.05009](https://arxiv.org/abs/2606.05009) | 6.232 tác vụ (thuế, hành lý, di trú, nhà ở), có chương trình Prolog tham chiếu; tốt nhất ~44–47 trên tập khó. | ≠ |
| Kouteili và cs. *DeoGen: Automatic Benchmark Generation for Reasoning over Policies*. 2026. [arXiv:2610.38687](https://arxiv.org/abs/2610.38687) | Sinh benchmark từ cây quyết định; mô hình đúng 89–92% khi đủ thông tin nhưng chỉ 22–40% **biết từ chối** khi thiếu thông tin. | ⇒ ủng hộ kết quả `unknown`: chính LLM yếu ở chỗ này. |
| Ozeki và cs. *Normative Reasoning in LLMs*. 2025. [arXiv:2510.26606](https://arxiv.org/abs/2510.26606) | LLM bất nhất ở một số mẫu suy luận chuẩn tắc, có thiên kiến giống người. | ⇒ dẫn chứng cho phần động cơ. |
| Mantravadi và cs. *LegalWiz*. 2025. [arXiv:2510.03418](https://arxiv.org/abs/2510.03418); Kumar, Roussinov. *GPT-4 to Decode Regulatory Documents*. 2024. [arXiv:2412.20602](https://arxiv.org/abs/2412.20602); Ichida, Meneguzzi. *Detecting Logical Relation in Contract Clauses*. 2021. [arXiv:2111.01856](https://arxiv.org/abs/2111.01856) | Phát hiện mâu thuẫn bằng LLM/NLI, thường trên mâu thuẫn **tiêm nhân tạo**. | ≠ baseline thuần thần kinh cho Ý tưởng 3. |

#### F. Xung đột giữa các văn bản (Level 2 — chỉ để định vị, không làm)

| Công trình | Nói gì |
|---|---|
| Italiani, Moro, Ragazzi. *Clash-of-Leges: A bilingual dataset for conflict detection and explanation in statutory law*. Expert Systems with Applications 300 (2026). [doi:10.1016/j.eswa.2025.130182](https://doi.org/10.1016/j.eswa.2025.130182) | 632 cặp xung đột Ý–Anh từ phán quyết Tòa Hiến pháp Ý; phát hiện, giải thích, truy hồi tham chiếu; mô hình mở fine-tune thắng mô hình đóng zero-shot về phát hiện. |
| Zhao và cs. *Bridging the Gap in Chinese Legal Conflict Review: A Dataset, Benchmark Tasks, and Framework*. Scientific Data 2026. [doi:10.1038/s41597-026-07195-2](https://doi.org/10.1038/s41597-026-07195-2) | Xung đột giữa luật cấp trên và cấp dưới ở Trung Quốc. |

Cả hai là **NLP thuần**, nhãn lấy từ phán quyết / thẩm định; không có biểu diễn hình thức. Nếu sau này làm Level 2, đây là dữ liệu đối chứng.

##### F2. Thay đổi chuẩn tắc theo thời gian, tạm ngừng, ủy quyền (khảo sát sơ bộ 2026-11-28, cho I1, I2, I4, I5)

Tìm bằng tìm kiếm web và Semantic Scholar; chỉ đọc tóm tắt hay trang giới thiệu. Khảo sát **mỏng**: vài truy vấn, chưa theo trích
dẫn ngược, chưa đọc toàn văn. Chưa đủ để nhận I1 hay I2 là mới.

| Công trình | Nói gì | Với Level 2 |
|---|---|---|
| Governatori, Rotolo. *Changing legal systems: abrogation and annulment, Part I: Revision of defeasible theories*. DEON 2008; *Part II: Temporalised Defeasible Logic* (2008); *Changing legal systems: legal abrogations and annulments in Defeasible Logic*. Logic Journal of the IGPL 18(1) (2010). [doi:10.1093/jigpal/jzp075](https://doi.org/10.1093/jigpal/jzp075) | Mở rộng logic khả bác theo thời gian để biểu diễn bãi bỏ (abrogation) và hủy bỏ (annulment) | Nền lý thuyết gần nhất cho `repeals`, `amends`; phải đối chiếu trước khi viết ADR thiết kế `Core`. Chưa thấy họ xét «tạm ngừng có thời hạn rồi tự khôi phục» như D3 |
| Palmirani, Ceci. *FrameNet Model of the Suspension of Norms*. Informatica e Diritto 2010 (1–2); Palmirani. *Time Model in Normative Information Systems*. ICAIL 2005 Workshop | Mô hình riêng cho **tạm ngừng** chuẩn tắc; mô hình thời gian (hiệu lực, áp dụng) cho hệ thống thông tin pháp luật | Gần nhất với R4 và I2; cần đọc toàn văn |
| Palmirani, Vitali và cs. *Legislative Change Management with Akoma-Ntoso*; chuẩn OASIS Akoma Ntoso 1.0 | Đánh dấu XML cho sửa đổi và phiên bản theo thời gian của văn bản | Là chuẩn biểu diễn, không phải kiểm nhất quán; có thể dùng làm định dạng trao đổi siêu dữ liệu D1–D2 (chặng D) |
| Tamargo và cs. *Time, Defeasible Logic and Belief Revision: Pathways to Legal Dynamics* (2021) | Khảo sát các đặc điểm thời gian của động học pháp luật trong logic khả bác và xét lại niềm tin | Điểm vào để tìm tài liệu khác về norm change |
| Cymbler, Fabre, Guez. *Temporal Misgrounding in Legal RAG: A Versioned-Corpus Benchmark for French Tax Law*. ICML 2026 (poster) | 32 436 phiên bản điều luật thuế Pháp 1938–2031; LLM không truy hồi đúng phiên bản theo ngày (0% với kho tĩnh); điều kiện theo ngày truy vấn cứu phần lớn | Bằng chứng thực nghiệm rằng **thời điểm** là chỗ LLM hỏng; ủng hộ việc ngày hiệu lực là dữ liệu có nguồn, không để LLM suy |

**Chưa tìm thấy** (trong phạm vi khảo sát mỏng này): công trình kiểm việc văn bản cấp dưới «cài đặt» đúng và đủ các chỗ ủy quyền của
văn bản cấp trên (I1), hay công trình đưa ra danh sách tình huống đổi kết quả khi một văn bản tạm thời hết hạn, kèm chứng minh danh
sách đủ (I2). Học thuyết ultra vires (vượt phạm vi ủy quyền) có nhiều bài luật học, không thấy bài hình thức hóa. Cần khảo sát sâu
hơn (theo trích dẫn của Governatori–Rotolo và Palmirani; LegalRuleML phần thời gian; Catala với ngày hiệu lực) trước khi nhận tính mới.

#### G. Luật tiếng Việt

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Bui, Tran. *Vietnamese Legal Ontology: Every legal answer, traced to the article that grounds it*. 2026. [arXiv:2611.11426](https://arxiv.org/abs/2611.11426) | Đồ thị 11,5 triệu nút; 36% câu trả lời có trích dẫn phân giải được trích luật **đã hết hiệu lực**; 2.525 trích dẫn trỏ tới số điều nay nói việc khác; 5.575 số hiệu văn bản trùng giữa nhiều địa phương. | ⇒ **dẫn chứng mạnh cho phần dangling reference** và cho lý do giữ `doc_id` + ngày hiệu lực (ADR-0007). Có thể là nguồn văn bản đã phân tích sẵn. |
| Nguyen D.T. và cs. *ViLegalExpert*. 2026. [arXiv:2609.39189](https://arxiv.org/abs/2609.39189) | 172K câu hỏi tư vấn thật, 34 lĩnh vực. | ≠ |
| Nguyen T.D. và cs. *VLegal-Bench*. 2025/2026. [arXiv:2512.14554](https://arxiv.org/abs/2512.14554) | 10.450 mẫu theo thang Bloom, chuyên gia gán nhãn. | ≠ |
| Nguyen T.M. và cs. *VLQA*. 2025. [arXiv:2507.19995](https://arxiv.org/abs/2507.19995) | Bộ hỏi–đáp luật tiếng Việt. | ≠ |
| Nguyen L.S.T. và cs. *ViHERMES*. 2026. [arXiv:2602.07361](https://arxiv.org/abs/2602.07361) | Hỏi–đáp nhiều bước trên quy định y tế; truy vết sửa đổi, tham chiếu chéo. | ⇒ đồ thị tham chiếu theo đơn vị pháp lý. |
| Nguyen M.C. và cs. *Cross-Lingual Legal QA for Vietnamese Labour Law*. 2026. [arXiv:2609.27376](https://arxiv.org/abs/2609.27376) | Chẩn đoán tự động về **modality, ngoại lệ**, trích dẫn; chẩn đoán tự động không khớp hẳn đánh giá người. | ⇒ một trong ít công trình tiếng Việt quan tâm modality / ngoại lệ. |
| Pham, Nguyen, Do 2022 [arXiv:2209.14494](https://arxiv.org/abs/2209.14494); Vuong và cs. 2023 [arXiv:2306.04841](https://arxiv.org/abs/2306.04841); NeCo@ALQAC 2023 [arXiv:2309.05500](https://arxiv.org/abs/2309.05500); Pham Tien và cs. 2024 [arXiv:2412.00657](https://arxiv.org/abs/2412.00657) | Truy hồi / hỏi–đáp luật tiếng Việt, ALQAC. | ≠ |

**Khoảng trống:** không tìm thấy công trình tiếng Việt nào về mã hóa hình thức điều khoản, phát hiện xung đột nghĩa vụ/cấm/cho phép, hay chứng minh máy.

#### H. Chứng chỉ và kiểm bằng kernel (cho phần mở rộng quy mô)

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Szeider. *Streaming LRAT Certificates into Lean Theorems* (lrat-catcher). 2026. [arXiv:2607.00815](https://arxiv.org/abs/2607.00815) | Biến chứng chỉ UNSAT của SAT solver thành định lý Lean qua bộ kiểm LRAT đã kiểm chứng của Lean core. | ⇒ đường mở rộng quá giới hạn liệt kê (`docs/experiments.md#scaling-analysis`). **Xung đột chính sách**: bộ kiểm chạy dạng mã biên dịch, nên định lý phụ thuộc compiler/runtime (cùng loại tin cậy như `native_decide`), bị `#audit_axioms` cấm. Chỉ làm sau một ADR riêng. |
| Manrique, Szeider. *LeanCSP*. 2026. [arXiv:2607.28459](https://arxiv.org/abs/2607.28459); Fichte, Szeider. *count-catcher*. 2026. [arXiv:2610.36196](https://arxiv.org/abs/2610.36196) | Chứng nhận trong Lean kết quả của bộ giải ràng buộc / đếm mô hình. | ⇒ count-catcher: đếm **số tình huống** có xung đột — một thước đo «độ lớn của mâu thuẫn» có chứng chỉ. Cùng lưu ý chính sách. |
| Tan, Heule, Myreen. *cake_lpr*. TACAS 2021. [doi:10.1007/978-3-030-72013-1_12](https://doi.org/10.1007/978-3-030-72013-1_12) | Bộ kiểm chứng chỉ SAT đã kiểm chứng tới mã máy (CakeML). | ≈ ADR-0020 (tìm kiếm không tin cậy, kernel kiểm chứng chỉ). |

#### I. Thay đổi chuẩn tắc và sửa xung đột (khảo sát 2026-12-09, cho ADR-0038; chỉ tóm tắt, chưa đọc toàn văn)

| Công trình | Nội dung (theo tóm tắt) | Liên hệ |
|---|---|---|
| Alchourrón, Makinson. *Hierarchies of Regulations and their Logic*. Trong *New Studies in Deontic Logic*, Springer 1981. [doi:10.1007/978-94-009-8484-4_5](https://doi.org/10.1007/978-94-009-8484-4_5) | Đặt thứ tự bộ phận trên một bộ quy phạm để gỡ mâu thuẫn và bãi bỏ mơ hồ | ⇒ toán tử thêm ưu tiên C1, C2 |
| Alchourrón, Gärdenfors, Makinson. *On the Logic of Theory Change: Partial Meet Contraction and Revision Functions*. JSL 50(2), 1985. [jstor 2274239](https://www.jstor.org/stable/2274239) | Tiên đề và hàm rút gọn/xét lại «thay đổi ít nhất» (AGM) | Ta không chọn một kết quả tối thiểu; chỉ chứng minh «thành công» và đo phần đổi |
| Boella, Pigozzi, van der Torre. *Normative Framework for Normative System Change*. AAMAS 2009; *AGM Contraction and Revision of Rules*. JoLLI 2016. [doi:10.1007/s10849-016-9244-9](https://doi.org/10.1007/s10849-016-9244-9) | Chuyển AGM sang luật dạng cặp (input/output logic); xét tiên đề nào còn đúng cho norm | Nền cho câu hỏi «toán tử sửa của ta thỏa tiên đề nào» (chưa làm) |
| Maranhão. Toán tử xét lại «refinement»: thêm ngoại lệ vào quy tắc khi giải thích luật (theo trích dẫn trong các bài về defeasibility; chưa tìm được bản gốc) | Sửa bằng thêm ngoại lệ thay vì bỏ quy tắc | ⇒ toán tử C3, C4 |
| Vasconcelos, Kollingbaum, Norman. *Normative conflict resolution in multi-agent systems*. AAMAS Journal 2009 | Phát hiện xung đột trực tiếp, gián tiếp; gỡ bằng «thu hẹp» (curtail) phạm vi biến của norm trên vùng xung đột | ⇒ C3, C4, C5; họ tự chọn cách gỡ, ta liệt kê |
| Santos và cs. *Detection and Resolution of Normative Conflicts in Multi-agent Systems: a Literature Survey* (2017) | Khảo sát cách phát hiện và gỡ xung đột chuẩn tắc | Điểm vào để tìm thêm |
| Governatori, Rotolo, Olivieri, Scannapieco. *Legal contractions: a logical analysis*. ICAIL 2013. [doi:10.1145/2514601.2514609](https://doi.org/10.1145/2514601.2514609) | Mô hình rút gọn pháp lý trong một biến thể Defeasible Deontic Logic | Level 2 (I6), không thuộc ADR-0038 |
| Olson và cs. *A Defeasible Deontic Calculus for Resolving Norm Conflicts*. 2024. [arXiv:2407.04869](https://arxiv.org/abs/2407.04869) | Tự động gỡ một dòng xung đột chuẩn tắc liên tục bằng thừa kế khả bác | Gỡ tự động, có chọn; khác mục tiêu «không chọn» của ta |

Nhận xét: các công trình trên **chọn** hoặc **đặc trưng** một phép sửa; chưa thấy công trình nào sinh nhiều phương án sửa văn bản, mỗi
phương án kèm chứng minh kernel và danh sách chính xác tình huống đổi kết quả. Khảo sát còn mỏng (chỉ tóm tắt, tìm bằng công cụ
tìm kiếm), chưa đủ để nhận là mới.

#### J. Công cụ trong nước (ghi 2026-12-11, chưa thẩm định)

| Công trình | Nói gì | Ghi chú |
|---|---|---|
| Trợ lý ảo CLS («Make in Viet Nam»), bài vjst.vn ngày 23/6/2025 | Dùng AI để rà văn bản, so «giữa các điều khoản trong cùng một văn bản để phát hiện mâu thuẫn nội tại» và với văn bản gốc, rút thời gian rà từ giờ xuống phút | Chỉ là bài giới thiệu sản phẩm; chưa thấy phương pháp, dữ liệu hay số đo công bố. Khác LexProof ở chỗ không có chứng minh kiểm được và không nói gì về độ trung thực. Nên so khi có thông tin |

#### K. Lời giải cho các vấn đề đang gặp (tìm 2026-12-11, chỉ đọc tóm tắt)

Tìm theo bốn vấn đề cụ thể: (P1) model dịch sai tính chất ở Điều 12, 14–18; (P2) model nhỏ trên máy kém trung thực; (P3) đọc câu
hỏi chọn sai hành vi ở đề xuất đầu; (P4) chưa có mâu thuẫn thật và còn ít người duyệt độc lập. Chỉ ghi công trình chưa có ở các mục trên.

| Công trình | Nói gì | Với LexProof |
|---|---|---|
| Park, Lee, Choi. *Deontological Keyword Bias*. 2025. [arXiv:2506.11068](https://arxiv.org/abs/2506.11068) | LLM coi hơn 90% tình huống là nghĩa vụ khi câu có từ tình thái («must»); giảm bằng ví dụ mẫu kèm suy luận. | P1: giải thích một phần vì sao «phải đáp ứng điều kiện» bị dịch thành `obligation`. |
| Thatikonda, Han, Buntine, Shareghi. *Improving Symbolic Translation of Language Models for Logical Reasoning*. 2026. [arXiv:2601.09446](https://arxiv.org/abs/2601.09446) | Model nhỏ dịch tốt hơn khi tách hai bước (sinh vị từ, rồi dịch) và thêm bộ kiểm cho từng loại lỗi. | P1, P2: tách bước «chọn tính chất và dạng câu» khỏi bước điền điều kiện. |
| Vossel, Mossakowski, Gehrke. *Advancing NL Formalization to FOL with Fine-tuned LLMs*. 2025. [arXiv:2509.22338](https://arxiv.org/abs/2509.22338) | Cho sẵn danh sách vị từ tăng 15–20%; nút thắt là trích vị từ, không phải cấu trúc logic. | P2: khớp với việc bảng thuật ngữ đóng đã đưa qua `check` lên 15/15. |
| Hou, Erata, Lilien, Torkamani. *Stratified Consistency Distillation*. 2026. [arXiv:2608.30258](https://arxiv.org/abs/2608.30258) | Sinh K bản dịch, gom theo tương đương ngữ nghĩa; độ phân tán thấp thì bỏ phiếu, cao thì bỏ (abstain); dùng nhãn này tinh chỉnh model nhỏ. | P2: LexProof kiểm được tương đương **chính xác** trên miền hữu hạn, nên độ phân tán đo được mà không cần LLM chấm. |
| Wang, Luo, Fu, Dong, Cai. *SCP-NL2TL: Selective Conformal Prediction*. 2026. [arXiv:2608.05439](https://arxiv.org/abs/2608.05439) | Hai tín hiệu độc lập (dịch ngược, độ phân tán của các lần dịch) cùng hiệu chỉnh conformal để quyết nhận hay bỏ, có cận tỉ lệ nhận nhầm. | P2: khung cho «nhận / chuyển người duyệt» theo từng điều. |
| Hall, Eiers. *Neurosymbolic Auditing of NL Software Requirements* (VERIMED). 2026. [arXiv:2605.13817](https://arxiv.org/abs/2605.13817) | Các bản dịch độc lập không tương đương nhau là dấu hiệu câu gốc mơ hồ; phản ví dụ cụ thể làm vòng sửa hiệu quả hơn nhiều so với thông báo chung. | P2, P4: chỗ model bất đồng có thể là chỗ luật mơ hồ, đáng cho người duyệt. |
| Shebzukhov. *Improving Lean4 Autoformalization via Cycle Consistency Fine-tuning*. 2026. [arXiv:2603.24372](https://arxiv.org/abs/2603.24372) | LoRA trên Qwen3.5-2B, GRPO với thưởng dịch vòng. | P2, dài hạn: tinh chỉnh khi có đủ bản đã duyệt (hiện 77 norm). |
| Liu, Kodakandla, Srivastva, Farooque. *VeriTrans*. 2026. [arXiv:2604.10341](https://arxiv.org/abs/2604.10341) | Dịch vòng làm cổng nhận; tinh chỉnh với 100–150 ví dụ tăng 1–1,5 điểm. | P2: cổng nhận có ngưỡng là nút chỉnh độ phủ / độ đúng. |
| As Sami, Tang, Lam, Licato. *CLASH*. 2026. [arXiv:2611.36774](https://arxiv.org/abs/2611.36774) | Hai bước: truy hồi cặp điều khoản nghi mâu thuẫn, rồi kiểm từng cặp trong ngữ cảnh văn bản; tìm được 5 mâu thuẫn thật trong quy chế công khai. | P4: nguồn ứng viên cho bộ «mâu thuẫn đã biết» (B8); LexProof kiểm lại ứng viên. |
| Lovering và cs. *On Finding Inconsistencies in Documents* (FIND). 2025. [arXiv:2512.18601](https://arxiv.org/abs/2512.18601) | Chuyên gia chèn mâu thuẫn; model tốt nhất tìm lại 64%. | P4: cách làm bộ đo gieo mâu thuẫn do người viết, làm mốc so với LLM thuần. |
| Cunha, Macedo. *Validating Formal Specifications with LLM-generated Test Cases*. 2025. [arXiv:2510.23350](https://arxiv.org/abs/2510.23350) | Sinh ca dương / âm từ yêu cầu bằng lời, độc lập với bản đặc tả; bắt được nhiều đặc tả sai do người viết. | P4: ca sinh từ chữ luật (không nhìn bản mã hóa) là phép kiểm độ trung thực rẻ, người chỉ duyệt ca. |
| Gogani-Khiabani và cs. *LLM Agentic Approach for Legal-Critical Software*. 2025. [arXiv:2509.13471](https://arxiv.org/abs/2509.13471) | Kiểm thử biến dị (metamorphic) cho phần mềm luật: so kết quả giữa các tình huống gần nhau, không cần đáp án. | P4: quan hệ kiểu «thêm điều kiện ngoại lệ không được biến cấm thành bắt buộc» kiểm được mà không cần nhãn. |
| Nguyen và cs. *Exploiting LLMs' Reasoning to Infer Implicit Concepts in Legal IR*. 2024. [arXiv:2410.12154](https://arxiv.org/abs/2410.12154) | LLM suy ra khái niệm pháp lý ngầm trong câu hỏi đời thường rồi mở rộng truy vấn. | P3: cho model viết lại câu hỏi bằng từ của luật trước khi chọn hành vi. |
| Duong và cs. *ViLegalNLI*. 2026. [arXiv:2605.00116](https://arxiv.org/abs/2605.00116) | 42 012 cặp suy diễn trên văn bản luật tiếng Việt. | Nguồn dữ liệu tiếng Việt; chưa dùng trực tiếp. |

### 3. LexProof đứng ở đâu

Theo abstract (không phải đánh giá đầy đủ từng hệ thống):

| | Kết luận được kernel / bộ kiểm đã kiểm chứng kiểm | Tìm mâu thuẫn nội tại | Ba giá trị, fail-closed | Cổng duyệt người trước phần tin cậy | Văn bản luật thật | Tiếng Việt |
|---|---|---|---|---|---|---|
| Catala (+CUTECat) | trình biên dịch (F\*), không phải kết luận | không (tính toán) | không | — | có | không |
| N-Check / LEGOS-SLEEC | không (SAT/SMT tin cậy) | **có** (+ thừa, quá chặt, thiếu) | không rõ | người viết DSL | không | không |
| Yadamsuren và cs. (IRC) | không (Prolog) | **có** | không | không rõ | có, 1 điều | không |
| Vernie & Grabmair | không (SAT) | so hai bản mã hóa | — | chuyên gia đọc ca | có | không |
| Amrollahi và cs. | không (bộ giải) | so bản mã hóa | — | không | có | không |
| SpecGuard | **có** (Lean) | xung đột ý định–test | — | không | không (phần mềm) | không |
| **LexProof** | **có** (Lean, axiom whitelist) | **có** | **có** | **có** (ADR-0011) | có | **có** |

Hàm ý cho bài báo: «kernel-checked» một mình không đủ mới (SpecGuard, LegalLean đã dùng Lean). Cái mới phải nằm ở **faithfulness có bằng chứng**
trên văn bản thật, với chi phí duyệt người đo được.

### 4. Ý tưởng hướng tiếp (xếp theo khuyến nghị)

#### Ý tưởng 1 (khuyến nghị chính) — Xung đột lượng hóa trên các cách đọc, và «tình huống phân biệt» có chứng chỉ làm giao diện duyệt

**Vấn đề.** Hiện người duyệt phải đọc bản mã hóa (hoặc bản dịch ngược) và tự thấy chỗ sai. Vernie & Grabmair cho thấy giống nhau về cấu trúc
gần như không nói gì về giống nhau về hành vi; Beyond Compilation và claimcheck cho thấy LLM-judge không thay được người. Trong khi đó,
LexProof đã có một ví dụ thật: ADR-0028 bác được cách đọc «đủ điều kiện cấp phép thì được kinh doanh». Đó là một **lựa chọn diễn giải**,
và hiện nó được xử lý bằng tay, ngoài hệ thống.

**Ý tưởng.** Nâng mơ hồ diễn giải lên thành tham số, giống hệt cách ADR-0003 đã làm với khái niệm mở:

1. Với một khoản, giữ **một tập nhỏ cách đọc** có tên (ví dụ `R1: được-phép-khi-đủ-điều-kiện`, `R2: chỉ-là-điều-kiện-cần`), mỗi cách đọc là một bản mã hóa.
   Tập này do LLM đề xuất và **người duyệt chấp nhận như một tập**, ghi `ClauseRef` nguồn của sự mơ hồ (không tin cậy, như mọi thứ khác).
2. Lean kiểm, trên cùng bảng nguyên tử (ADR-0022), hai việc:
   - hai cách đọc **tương đương** trên miền (`decide`), hoặc trả một **tình huống phân biệt** `s` với định lý «R1 và R2 cho kết quả khác nhau tại `s`»;
   - xung đột **với mọi cách đọc** trong tập (mạnh: «mâu thuẫn bất kể hiểu thế nào trong các cách đã liệt kê») so với xung đột **chỉ dưới một số cách đọc**
     (một nhãn mới, cùng kiểu với `conditionalConflict` cho tham số). Đây là phép mở rộng tự nhiên của `conflict_all_params` / `conditionalConflict_split`.
3. Người duyệt **không đọc mã**: trả lời có / không trên vài tình huống phân biệt (diễn đạt tiếng Việt, ADR-0019). Chọn tình huống chia đôi tập cách đọc
   tốt nhất (kiểu query-by-committee), nên số câu hỏi ~ log₂(số cách đọc).

**Khác gì công trình có sẵn.** Vernie & Grabmair: so các bản do **các LLM khác nhau** sinh ra, bằng SAT (tin cậy), để chuyên gia xem; không gắn vào kết luận xung đột.
Yadamsuren và cs.: mã hóa cách hiểu cạnh tranh trong Prolog cho một điều. Mới ở đây (theo những gì tôi tìm được): (a) cách đọc là **đối tượng hạng nhất được duyệt**,
(b) kết luận xung đột được **lượng hóa ∀/∃ trên cách đọc**, có định lý kernel, (c) đo được **chi phí duyệt** (số câu hỏi, phút, lỗi bắt được) so với đọc mã.

**Vì sao vừa với LexProof.** Không đổi trust boundary: tập cách đọc vẫn qua người duyệt. Không cần Mathlib. Miền hữu hạn ⇒ tương đương là `decide`.
Ba giá trị giữ nguyên, có thêm một nhãn. Loop B đã sẵn hình dạng «tình huống + hai norm + nguồn».

**Rủi ro, phải nói trong báo cáo.** «Với mọi cách đọc» chỉ là mọi cách đọc **đã liệt kê**, không phải mọi cách hiểu có thể có. Bùng nổ tổ hợp nếu nhiều khoản cùng mơ hồ
(tích các tập cách đọc) — cần giới hạn và fail-closed (`unknown`). Các cách đọc do một LLM đề xuất có lỗi tương quan (contrapuntal languages) — nên lấy từ hai nguồn khác nhau.

**Đánh giá đề xuất (ASE).** Giả thuyết H1: với cùng thời gian, người duyệt trả lời tình huống phân biệt bắt được nhiều lỗi dịch hơn người đọc bản dịch ngược
(lỗi tiêm từ toán tử đột biến đã có trong `eval/mutation/`, nên có ground truth). H2: tỉ lệ xung đột «bền với mọi cách đọc» trong các điều đã mã hóa.
Thí nghiệm H1 cần ≥ 2 người duyệt; hiện chỉ có Phong, nên đây là việc cho giai đoạn nghiên cứu, không phải cho đồ án.

**Bước nhỏ đầu tiên (đồ án được).** Lấy đúng cặp Điều 5 / Điều 15 với norm suy ra (ADR-0028): mã hóa hai cách đọc đã thảo luận, cho Lean báo
xung đột nào phụ thuộc cách đọc. Một bảng trong báo cáo, không cần công cụ mới lớn.

#### Ý tưởng 2 (rẻ, hợp đồ án) — Bảo chứng độ phủ theo span: chống «bỏ sót im lặng»

NormBench gọi tên lỗi phổ biến nhất của LLM khi dịch luật: lặng lẽ bỏ ngoại lệ lồng (Silent Scope Omission), nặng dần theo độ sâu.
Tiếng Việt có dấu hiệu deontic khá đều về từ vựng («phải», «có trách nhiệm», «không được», «nghiêm cấm», «cấm», «được», «có quyền», «trừ trường hợp», «trừ…»).

- Phần không tin cậy (Python) đánh dấu mọi span có dấu hiệu deontic / ngoại lệ trong khoản.
- Mỗi span phải được nối tới **một norm** hoặc **một mục `notEncoded` có lý do**; span không được nối là một finding, khoản đó không thể `consistentOn`.
- Bộ đánh dấu bỏ sót là chấp nhận được (nó không tin cậy và báo cáo ghi rõ), nhưng không có span nào bị *nối thiếu* mà vẫn qua.

Nó biến «never silently skip a provision» từ quy ước thành một kiểm tra. Đo được ngay trên 141 khoản đã tách: bao nhiêu span không được phủ.

#### Ý tưởng 3 (bắt buộc cho mọi bài báo) — Baseline LLM thuần và một bộ dữ liệu tiếng Việt nhỏ có nhãn được chứng minh

Reviewer sẽ hỏi: «sao không hỏi thẳng LLM có mâu thuẫn không?». Cần so trên cùng các khoản: (a) LLM thuần, (b) LLM với «gate» tự kiểm
(Sadowski & Chudziak 2026), (c) LexProof. Đo: xung đột thật bắt được, báo nhầm, tỉ lệ biết trả `unknown` (DeoGen cho thấy LLM yếu đúng chỗ này).
Sản phẩm phụ: bộ dữ liệu xung đột nội tại văn bản luật tiếng Việt đầu tiên (theo tìm kiếm của tôi), nhãn **có định lý Lean** cho phần đã mã hóa và có trạng thái duyệt.
Lưu ý: nhãn chỉ đáng tin bằng chất lượng duyệt; với một người duyệt, phải ghi đó là giới hạn.

#### Ý tưởng 4 (dài hạn, hướng NeurIPS) — Kết luận Lean + tình huống đã phân xử làm tín hiệu thưởng

Heydari & Leowald và SpecGuard cho thấy «bộ kiểm hình thức làm reward» đang được chấp nhận. Với LexProof: thưởng cho bộ dịch khi bản mã hóa
(i) qua `analyzeP` không finding, (ii) khớp các tình huống người đã phân xử ở Ý tưởng 1. Rủi ro đã được ghi nhận: «specification hacking»
(Tan 2026, [arXiv:2605.30914](https://arxiv.org/abs/2605.30914)) và «đúng kết luận nhưng sai mã hóa» (Singh và cs. 2026). Không làm trong đồ án.

#### Ý tưởng 5 (gác lại) — Vượt giới hạn liệt kê bằng chứng chỉ SAT

Xem nhóm H. Chỉ cân nhắc khi `docs/experiments.md#scaling-analysis` cho thấy văn bản thật vượt ngân sách `decide`. Cần một ADR vì đụng chính sách axiom.

#### Không nên làm

- Dùng LLM-judge làm bằng chứng faithfulness (Beyond Compilation, claimcheck: judge sai nhiều, nhất là với mô hình mạnh hơn nó).
- Để LLM báo kết quả kiểm thay bộ kiểm (scope laundering, Know Your Limits).
- Bắt đầu Level 2 vì có dữ liệu sẵn (Clash-of-Leges): ngoài phạm vi (ADR-0012).

### 5. Đọc tiếp theo thứ tự ưu tiên

1. Vernie & Grabmair 2026 — trực tiếp cho Ý tưởng 1.
2. Feng và cs. (N-Check) ICSE 2024 — mốc so sánh ASE, danh mục loại lỗi.
3. Yadamsuren và cs. 2025 — cùng bài toán, để định vị.
4. Amrollahi, Lopez, Barrett 2026 — dịch vòng + kiểm tương đương.
5. Chen và cs. (NormBench) 2026 — cho Ý tưởng 2.
6. Bui & Tran (Vietnamese Legal Ontology) 2026 — dangling reference và nguồn văn bản tiếng Việt.
7. Catala 2021 + CUTECat 2024 — mốc bắt buộc trong chương công trình liên quan.

### 6. Ý tưởng lọc lại (2026-12-12)

Tìm thêm trên arXiv, chỉ đọc tóm tắt; phần lớn bài năm 2026 là preprint. Một ý tưởng được giữ khi có đủ bốn thứ: bằng chứng từ chính
dữ liệu của ta, chỗ khác với công trình đã tìm thấy, cách đo không cần người gán nhãn mới, và điều kiện bỏ. «Không tìm thấy» không có
nghĩa là chưa ai làm.

#### 6.1. Công trình gần mới thấy

| Công trình | Nói gì | Ảnh hưởng |
|---|---|---|
| Hall, Eiers. *Neurosymbolic Auditing of NL Software Requirements* (VERIMED). [arXiv:2605.13817](https://arxiv.org/abs/2605.13817) | LLM dịch yêu cầu, SMT tìm mâu thuẫn và chỗ rỗng; hai lần dịch khác nhau là dấu hiệu mơ hồ; sửa theo phản ví dụ. | Hướng «yêu cầu / chính sách + LLM + bộ giải» đã đông. |
| Tafese và cs. *Verifiable Checks for Business Rule Consistency* (SIRNA). [arXiv:2608.00396](https://arxiv.org/abs/2608.00396) | LLM + SMT kiểm tài liệu quy tắc khớp với cài đặt. | Như trên. |
| An và cs. *A Neurosymbolic Approach to NL Formalization and Verification* (ARc). [arXiv:2511.09008](https://arxiv.org/abs/2511.09008) | Dịch chính sách nhiều lần, kiểm tương đương, dùng làm rào chắn. | Như trên. |
| Acar, Goldweber. *Safe Autoformalization: Entailment Graphs*. [arXiv:2611.31571](https://arxiv.org/abs/2611.31571) | Nhiều công thức ứng viên, tìm biên đủ / cần và phần mơ hồ; chứng minh bằng Lean. | Ý tưởng 1 hẹp lại nhiều. |
| Cornish và cs. *FaithformBench*. [arXiv:2608.10916](https://arxiv.org/abs/2608.10916) | Làm nhiễu đầu vào để đo bộ dịch có tự «sửa» câu sai không (toán). | Riêng phép thử phủ định không còn đủ mới. |
| Alur, Moarref, Topcu. *Counter-Strategy Guided Refinement of GR(1) Specifications*. [arXiv:1308.4113](https://arxiv.org/abs/1308.4113) | Khai thác giả thiết môi trường còn thiếu từ phản ví dụ. | Kỹ thuật của ý tưởng B đã biết trong tổng hợp chương trình. |

#### 6.2. Ý tưởng A (khuyến nghị): kiểm nhất quán bắt được lỗi dịch nào, và mù với lỗi nào

- **Câu hỏi.** Khi một model dịch quy định, «bộ giải không thấy mâu thuẫn» bảo đảm được gì về bản dịch?
- **Lý thuyết.** Đặc trưng lớp lỗi mà mọi phép kiểm xung đột không thể thấy. Ví dụ dễ thấy nhất: act chỉ có norm không thể trái nhau
  (toàn cấm, hay chỉ bắt buộc và cho phép) thì sai điều kiện hay ngoại lệ không bao giờ sinh xung đột. Chứng minh trong Lean.
- **Bằng chứng đang có.** Luật 44: 37/41 act không thể có xung đột. Mười luật thử: 35/35 cặp xung đột do bản dịch (AI phân loại, chờ Phong).
  W2 lần 10: so hai lần trả lời bắt 16/21 hành vi sai.
- **Cách đo, không cần người mới.** 407 đột biến và 15 điều đã duyệt làm đáp án: precision, recall của bốn tín hiệu (xung đột Lean,
  `translate.check`, hai lần trả lời khác nhau, LLM tự chấm).
- **Khác công trình đã thấy.** VERIMED, SIRNA, ARc dùng bộ giải để tìm lỗi; tóm tắt không nói bộ giải **bỏ sót** lớp nào.
- **Điểm yếu.** Định lý đơn giản; giá trị nằm ở phép đo. Đáp án do một người duyệt, người đó đã xem bản nháp AI. Một mình định lý này
  chưa phải đóng góp lý thuyết tầm A*.
- **Bỏ khi:** tìm thấy bài đã đo recall của kiểm nhất quán trên lỗi autoformalization; hoặc trên đáp án thật, xung đột bắt dưới 10% lỗi
  và không có gì để nói ngoài con số đó.
- **Đã đo (2026-12-14, `eval/detect/README.md`):** trên 4 lần chạy × 15 điều Luật 44, xung đột bắt 27% đơn vị sai, đúng 91% khi báo;
  71% đơn vị sai nằm trong vùng mù; ngoài vùng mù xung đột bắt 30/32. Phần định lý không mới (Singh và cs. 2026,
  [arXiv:2609.11085](https://arxiv.org/abs/2609.11085)). Còn giữ: phép đo, và vùng mù tính trước được theo từng hành vi.

#### 6.3. Ý tưởng B (dự bị): hỏi người đúng ràng buộc còn thiếu, từ phản ví dụ

- **Câu hỏi.** Xung đột giả do hai sự kiện bị coi là độc lập (73/2021: «trái phép» và «được cơ quan có thẩm quyền cho phép») có khử được
  bằng cách hỏi người duyệt «hai điều này có cùng đúng được không», rồi kiểm lại, kèm danh sách tình huống bị loại?
- **Khác.** Kỹ thuật khai thác giả thiết đã có (GR(1)); phần khác chỉ là người trả lời trên sự kiện đời thường và chứng chỉ kernel.
- **Bằng chứng còn mỏng:** 3 cặp từ một nguyên nhân duy nhất.
- **Bỏ khi:** đếm trên mọi bản dịch đang có, dưới 5 nguyên nhân thuộc loại này.

#### 6.4. Ý tưởng 1 sau khi tìm thêm

«Cách đọc khác nhau, tình huống phân biệt đưa chuyên gia» đã có ở Vernie & Grabmair, VERIMED và Entailment Graphs. Phần chưa thấy chỉ
còn: **kết luận xung đột** lượng hóa ∀/∃ trên các cách đọc. Giữ làm phần mở rộng, không làm đóng góp chính của một bài.

#### 6.5. Đã loại

- LLM + bộ giải kiểm mâu thuẫn trong yêu cầu hay chính sách, không có gì thêm: VERIMED, SIRNA, ARc.
- Dịch vòng, tự nhất quán: Amrollahi và cs.; Li và cs. ([arXiv:2410.20936](https://arxiv.org/abs/2410.20936)).
- Phân tích tác động khi sửa đổi, đứng riêng: phân tích tác động thay đổi của chính sách truy cập đã có từ lâu (Margrave; theo trí nhớ,
  chưa tra lại).
- Phát hiện «nhất quán rỗng», đứng riêng: vacuity detection là kỹ thuật cũ của model checking.
- Chatbot, hỏi đáp pháp luật: không phải đóng góp (ADR-0040).

