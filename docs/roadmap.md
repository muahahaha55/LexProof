# Lộ trình và tiến độ

Mục lục:

- [Lộ trình và tiến độ](#roadmap)
- [Plan theo dõi tiến độ](#plan)

<a id="roadmap"></a>

## Lộ trình và tiến độ

**Level 2 tạm dừng từ 2026-12-09 tới 01/01/2027; tới ngày đó chỉ làm Level 1** (xem [roadmap.md#plan](roadmap.md#plan)).

**Trạng thái từng đầu việc theo dõi ở [roadmap.md#plan](roadmap.md#plan)** (từ 2026-12-08). Tệp này giữ mục tiêu và đầu mục dài hạn; phần trăm tiến độ
dưới đây là số cũ của Level 1 (2026-11-27), không tính FR16.

Cập nhật: 2026-11-27 (Level 1 tạm coi là xong; thêm mục «Giai đoạn 2»). Phần tiến độ Level 1 bên dưới giữ số liệu sau [ADR-0031](decisions.md#adr-0031). Con số % dưới đây là **ước lượng theo kế hoạch của repo**, không phải theo đề bài môn học (chưa có rubric).

### Mục tiêu

Hệ thống **Level 1**: nhận một văn bản luật tiếng Việt, kiểm tra các điều khoản **trong văn bản đó** có mâu thuẫn không, trả một trong ba kết quả (tìm thấy xung đột / nhất quán trên phần đã mã hóa / không biết), kèm phạm vi đã mã hóa và trạng thái duyệt. Không bao giờ kết luận «văn bản đúng». Level 2 (nhiều văn bản, thứ bậc, hiệu lực theo thời gian) để sau.

Đường đi: văn bản → tách điều khoản → AI dịch thành dữ liệu → **người duyệt** → Lean kiểm tra → báo cáo.

### Tiến độ theo các yêu cầu Must (`requirements.md`, sau ADR-0031)

Cách tính: Implemented = 1, Tested = 0.6, Partial = 0.5, Planned/Open = 0. FR4 đã chuyển sang Won't; N5, N8, N9 sang Should.

| Nhóm | Yêu cầu | Ước lượng |
|---|---|---|
| Chức năng (10 Must) | FR1, FR2, FR5, FR6, FR7, FR8, FR9, FR10, FR11 Implemented; FR3 Tested (dán tay) | ~96% (9.6 / 10) |
| Phi chức năng (9 Must) | N1, N2, N3, N6, N7, N11, N12 Implemented; N4, N10 Partial | ~89% (8 / 9) |
| Tổng | | ~92% (17.6 / 19) |

**Đọc con số này cẩn thận.** So với ~55% ngày 2026-11-24, phần tăng đến từ ba nguồn: việc mới (module gộp, cạnh kéo theo,
lỗi soạn thảo, báo cáo `law44`), cập nhật các trạng thái đã lỗi thời, và **hạ mức** FR4, N5, N8, N9. Mẫu số cũng đổi
(trước chỉ tính 11 FR). **Độ trung thực vẫn là chỗ yếu nhất**: một người duyệt, chưa có bộ ca độc lập (FR12). Kết luận
nhất quán chính không còn rỗng (2026-11-25), nhưng chỉ có nghĩa ở 4 act của Điều 15.

Việc kỹ thuật trước đóng gói: xong (FR9, 2026-11-25). Còn lại: N10 (thử với một người không biết Lean ngoài Phong), N4 (người duyệt thứ hai, FR12), và viết báo cáo dự án (bản giấy và slide).

**Tiến độ dữ liệu (2026-11-25, chi tiết ở `docs/corpus.md#coverage`)**: 15/36 điều đã qua người duyệt và vào `LexProof/Laws/` (Điều 5, 10, 12–21, 32–34); 21/36 là phân loại «không mã hóa» của AI, Phong đồng ý để ngoài (21/21). Module gộp `Law44`: 86 norm (77 trước bản sửa Q20, 2026-12-16), kernel chứng minh `consistent`, không còn rỗng (4 act của Điều 15 có cả cấm lẫn được phép); `Law44Drafting`: 0 «không biết». Con số % ở trên **chưa tính lại**: các điều mới là dữ liệu, không thêm chức năng.

### Lộ trình

| Bước | Việc | Trạng thái |
|---|---|---|
| 1 | Một lệnh: bản dịch đã kiểm → bản nháp Lean gộp → kiểm tra Lean → báo cáo nháp (`pipeline/run.py`, ADR-0025) | **xong** (2026-11-18); kết quả Lean là Evaluated, chưa có định lý kernel |
| 2 | Đường từ bản nháp đã duyệt sang module `LexProof/Laws/` (`pipeline/promote.py`, ADR-0026) | **xong** (2026-11-21): hai module thật đầu tiên, `LexProof/Laws/Article19.lean` và `Article15.lean`, từ phiếu của Phong; kernel chứng minh `no_conflict`, nhưng cả hai **rỗng về xung đột modality** (Điều 19 chỉ có cấm, Điều 15 chỉ có cho phép). Điều 5 bị bác (N:5.11.1, A:13): phải dịch lại |
| 3 | Dịch cả một điều dài theo lô (thử Điều 15, có điểm lồng) | **làm một điều** (2026-11-20): Điều 15 qua `check` lần đầu, Lean 0 finding; đã duyệt và vào thư viện (2026-11-21); chưa làm theo lô nhiều điều |
| 4 | Bộ ca của người học luật, trả lời độc lập (FR12) | chưa; phụ thuộc người ngoài |
| 5 | Kiểm trên cả văn bản và qua quan hệ giữa hành vi: module gộp `Law44`, cạnh kéo theo (ADR-0029), dấu hiệu lỗi soạn thảo (ADR-0030), báo cáo `law44` | **xong** (2026-11-25); Phong bác E9, E10 (ứng viên Điều 32 × Điều 5 không còn), chọn cách đọc R2; Điều 15 dịch lại lần 3, dấu hiệu 15.2 hết |
| 6 | FR9: phản ví dụ bằng lời | **xong** (2026-11-25) |
| 7 | Đóng gói: demo một lệnh (`pipeline/demo.py`), `README.md`, báo cáo dự án (bản chi tiết 25 trang: `docs/report/bao-cao-du-an-2026-11.pdf`; bản ngắn cập nhật 2026-12-11: `docs/report/bao-cao-du-an.pdf`) và slide | **xong** (2026-11-26). **Level 1 tạm coi là xong** (2026-11-27) |

Sau bước 1 và 2: có hệ thống cơ bản chạy từ đầu đến cuối. Bước 3–5: mở rộng và bằng chứng chất lượng.

Bảng thuật ngữ dùng chung (FR2, ADR-0027, Accepted 2026-11-20): theo từng văn bản, Phong duyệt, ba act bán / cung cấp / khuyến mại riêng. Bước 1/5 xong (lược đồ, `check`, bảng hạt giống `data/glossary/44-2019-QH14.json`, mọi mục chưa duyệt). Bước 2/5 xong (câu lệnh `--glossary`, `glossary_proposals`, `check` theo id). Bước 3/5 xong (gộp theo id; `promote.py` chặn thuật ngữ chưa duyệt; phiếu norm ghim sha256 của bảng). Bước 4/5 xong (`glossary.py sheet`/`apply`; phiếu trống cho Phong `docs/review/luu-tru-phieu-da-duyet.md#duyet-bang-thuat-ngu-44-2019-QH14`, 15 mục). Bước 5/5 đã đo, kết quả âm: Điều 5 + 15 với bảng có 3 cặp được kiểm (không dùng bảng là 5), không act chung, vẫn rỗng về thông tin, vì hai điều điều chỉnh hai hành vi khác nhau (ADR-0027 «Bước 5: kết quả»). Phong đã duyệt bảng (2026-11-21): 60 chấp nhận, 1 bác (`co_giay_phep_hoac_dang_ky_kinh_doanh_ruou`). Kiểm Điều 5 với Điều 15 qua **norm suy ra** (ADR-0028, Accepted 2026-11-20). Bước 1 xong: `derived.py check`, `run.py --derived` chạy Lean thêm một lần và báo riêng ở mục 5b. Kết quả đầu tiên: 3 cặp xung đột, cả 3 dính norm suy ra; công cụ bác được cách đọc «đủ điều kiện cấp phép thì được kinh doanh». Bước 2 xong: phiếu duyệt `derived.py sheet`/`apply` (ghim sha256 tệp suy ra và bảng thuật ngữ; sửa mục đã duyệt thì `check` báo); phiếu trống cho Phong `docs/review/luu-tru-phieu-da-duyet.md#duyet-norm-suy-ra-44-2019-QH14`. Phong đã duyệt (2026-11-21): bác cả D1 và D2; mục bị bác không còn được chạy. Còn: đề xuất cách đọc mới, rồi đưa norm suy ra đã duyệt vào `promote.py`. Cần trước khi dịch theo lô, vì không có nó các điều không so được với nhau.

Việc đang chờ người duyệt: không còn (2026-11-25). Phong đã quyết phiếu cạnh E9, E10 (bác cả hai), phiếu cách đọc (chọn R2) và câu hỏi 15.2 (chọn (a); Điều 15 dịch lại lần 3, duyệt 24/24).

### Giai đoạn 2: công trình nghiên cứu và khóa luận (từ 2026-11-27)

Level 1 tạm coi là xong. Giai đoạn này có hai sản phẩm dùng chung một nền: **bài tạp chí** (ưu tiên, *Artificial
Intelligence and Law*, xem [research.md#publication-q1](research.md#publication-q1)) và **khóa luận** ([research.md#thesis-outline](research.md#thesis-outline)).
Định vị và câu hỏi nghiên cứu: [research.md#research-plan](research.md#research-plan).

| # | Đầu mục | Kết quả cần có | Trạng thái |
|---|---|---|---|
| 1 | Định vị nghiên cứu và câu hỏi nghiên cứu (RQ) | Một câu tuyên bố đóng góp; RQ1–RQ6; bảng so sánh với L4L, LexGuard, Yadamsuren 2025, Catala | bản nháp: `research.md#research-plan` |
| 2 | Level 2: nhiều văn bản | Thứ bậc hiệu lực (cấp trên thắng cấp dưới, sau thắng trước), ngày hiệu lực, dẫn chiếu chéo; định lý liên kết mở rộng | mở theo ADR-0032 (2026-11-27); **định nghĩa ADR-0035** (Accepted, 2026-11-28; FR16); **thiết kế ADR-0036** (Accepted, 2026-11-29); **bước S1 xong** 2026-11-29 (lát cắt thời gian, định lý L2-a, ca C24; dữ liệu `proposed`); **bước S2 xong** 2026-11-29 (giao diện ủy quyền Luật 44 với Nghị định 24/2020, X5/X6); **bước S2b** 2026-11-29 (nội dung nghị định điền vào 5 atom mở, bản nháp chưa duyệt); **bước S3 phần chung** 2026-11-29 (L2-b, L2-c, quy tắc M1/M2/M4a/M4b, X1–X4 trên kho tổng hợp); **ca C24 theo cách đọc** 2026-11-30 (ba cách đọc × ba giả định nhãn, chờ Q15); **còn chờ người**: duyệt 4 phiếu nguồn, Q8–Q20, gán nhãn độc lập (danh sách gộp: `review/huong-dan-doi-chieu.md#viec-can-nguoi`); kho văn bản cụm rượu, bia `corpus.md#corpus-level2` (2026-11-28): 8 văn bản, bản đồ ủy quyền, 7 loại quan hệ R1–R7; đã vào `data/` (có nguồn chính thức, hai bản đối chiếu): Nghị định 24/2020, Nghị quyết 66.18/2026, Nghị định 105/2017, Nghị định 17/2020, Nghị định 98/2020 (cùng 17/2022, 24/2025), Nghị định 90/2026, Luật 64/2025 (cùng 87/2025), Nghị quyết 206/2025/QH15 |
| 3 | Mở rộng lõi hình thức | (a) ràng buộc giữa atom, chứng minh phép chiếu vẫn đúng khi có ràng buộc; (b) cách đọc là tham số, kết luận ∀/∃ theo cách đọc; (c) ngữ nghĩa cạnh kéo theo hoàn chỉnh | chưa |
| 4 | Mở rộng dữ liệu | ≥ 3 văn bản khác lĩnh vực, có nhiều quyền; ≥ 300 khoản qua pipeline; dịch theo lô | Q3, Q5 đã chốt (ADR-0032, ADR-0033); văn bản thứ hai (Nghị định 24/2020) đã tải và kiểm (2026-11-28). **Level 1, 2026-12-11:** ba văn bản xét riêng: Luật 44 (xong), Luật 91/2025/QH15 bảo vệ dữ liệu cá nhân (B2) và Nghị định 105/2017/NĐ-CP (B7), đã tách và có bảng thuật ngữ nháp, chờ duyệt. Dịch bằng model: Qwen3.5-9B trên máy với lược đồ đóng qua `check` 15/15 nhưng sai nghĩa khoảng một nửa (W2); API chờ key |
| 5 | Ground truth và độ trung thực | ≥ 2 người có chuyên môn luật gán nhãn độc lập, không xem bản nháp AI; kappa; bộ ca chuyên gia (FR12); đồng ý tham gia | có ≥ 2 người (Q2); hướng dẫn `review/huong-dan-gan-nhan.md` và phiếu đồng ý `review/huong-dan-gan-nhan.md#mau-dong-y-tham-gia` (2026-11-27); bộ ca `Law44` đợt 1 (70 ca, `eval/law44-cases/`) và phiếu mù `review/phieu-tinh-huong-A1.md`, `-A2.md` (2026-11-28); còn: gửi phiếu, thu nhãn |
| 6 | Baseline và đánh giá | LLM hỏi thẳng; LLM có bước tự kiểm; LLM + SMT kiểu L4L. Precision/recall trên xung đột gieo vào và thật; chi phí duyệt; thời gian kernel | chưa |
| 7 | Phát hiện có ý nghĩa | Xung đột hoặc mơ hồ được chuyên gia xác nhận, có trích điều khoản; nếu không có thì kết quả âm có lập luận | 2026-12-11: mở bộ «mâu thuẫn đã biết» (`experiments.md#known-defects`, B8): mâu thuẫn trong một văn bản đã được công bố, phân loại D/R/S/X/N, đo tỉ lệ tìm lại; lượt tìm đầu 3 ứng viên, đều ngoài mô hình (N) |
| 8 | Tái lập và công bố | Repo công khai, DOI Zenodo, phiên bản LLM và prompt; bài tiếng Anh 25–40 trang; khai báo dùng AI | chưa |
| 9 | Khóa luận | Báo cáo dự án làm nền, cộng chương cho đầu mục 2, 3, 6; bảo vệ | dàn ý: `research.md#thesis-outline` |
| 10 | Sửa bản mã hóa (b) | Vòng sửa Loop A: LLM đề xuất, kernel chứng minh S1 hợp lệ, S2 đúng ca, S3 cục bộ, S4 không lùi, rồi người duyệt; tối đa N vòng (FR4) | chưa; ADR-0034; cần 4 (API) và 5 (nhãn); ADR thiết kế trước |
| 11 | Đề xuất sửa văn bản (c) | Tập toán tử đóng; mỗi phương án có chứng minh hết xung đột và danh sách tình huống đổi kết quả; luật sư đánh giá (FR15) | chưa; ADR-0034; khảo sát norm change trước, ADR thiết kế trước |

**Làm giàu kho văn bản trước (sửa 2026-11-28).** Level 2 là kiểm chứng và xử lý mâu thuẫn, nhập nhằng giữa các văn bản, nên thiết kế của nó phải rút từ các quan hệ thật giữa văn bản (`corpus.md#corpus-level2` mục 3), không đặt ra trước. Vì vậy dựng kho cụm rượu, bia (D1–D8) đi trước ADR thiết kế Level 2, và chạy song song với việc thu nhãn.

**Thứ tự.** Làm ngay và song song: 1 (viết) và 5 (tìm người, chậm nhất, không phụ thuộc mã). Phần kỹ thuật chính: 2 rồi 3;
Level 2 trước vì là đường ngắn nhất tới một phát hiện thật (ví dụ Luật 44 với nghị định hướng dẫn). Sau đó 4 → 6 → 7 → 8.
Khóa luận (9) cần 2, 3, một phần 6 và dữ liệu mở rộng vừa phải; bài Q1 cần đủ 5, 6, 7.
**Trọng tâm (ADR-0034): kiểm chứng và đề xuất sửa.** 10 làm sau 4 và 5; 11 cần xung đột (gieo trước, thật sau). Khóa luận cần ít
nhất 10 và một phần 11 trên xung đột gieo. Giao diện cho người dùng không thuộc lộ trình nghiên cứu; từ [ADR-0040](decisions.md#adr-0040) (2026-12-10) web trên máy có trang đọc kết quả và hỏi bằng lời (model chỉ đọc câu hỏi thành sự kiện, câu trả lời do kernel tính).

```
1 Định vị ──► quyết định 2 và 3 làm đến đâu
5 Tìm người gán nhãn ── bắt đầu ngay
2 Level 2 ─┐
3 Lõi      ├─► 4 Dữ liệu ─► 6 Đánh giá ─► 7 Phát hiện ─► 8 Bài báo
           └────────────────────────────────────────────► 9 Khóa luận
```

**Quyết định Q1–Q5 (người phụ trách dự án trả lời 2026-11-27):**

- **Q1. Mở Level 2: có.** [ADR-0032](decisions.md#adr-0032); `CLAUDE.md` đã sửa.
- **Q2. Người gán nhãn: có ≥ 2 người** có chuyên môn luật ngoài Phong. Còn mở: ai đứng đồng tác giả (phải chốt trước khi nộp, ICAIL không cho đổi tác giả sau hạn).
- **Q3. Dịch theo lô qua API: có kinh phí.** [ADR-0033](decisions.md#adr-0033).
- **Q4. Hạn khóa luận: khoảng 7 tháng (≈ cuối 06/2027).** Muốn có một bài hội nghị trong khoảng này; xem lịch dưới đây.
- **Q5. Cả hai văn bản**: nghị định hướng dẫn Luật 44 (Level 2) và một luật khác lĩnh vực có nhiều quyền (Level 1). [ADR-0032](decisions.md#adr-0032).

**Lịch đến hạn khóa luận (sửa 2026-11-28).** Việc nộp bài báo **hoãn** (người phụ trách dự án, 2026-11-28): làm theo đầu mục,
chọn hội nghị hay tạp chí sau. Thông tin ICAIL 2027 giữ ở [research.md#publication-q1](research.md#publication-q1) mục 6c để tham khảo.

| Khoảng | Việc chính | Đầu mục |
|---|---|---|
| 28/11 – 20/12/2026 | Bộ ca `Law44` (FR12) và phiếu tình huống mù cho người gán nhãn; người gán bắt đầu | 5 |
| 28/11 – 31/12/2026 | Kho văn bản Level 2 cụm rượu, bia: tải, kiểm, bản đồ ủy quyền, điểm giao (`corpus.md#corpus-level2`) | 2, 4 |
| 12/2026 | Đường dịch API, chạy thử khoảng 30 khoản (ADR-0033); **tạm hoãn** theo người phụ trách dự án (2026-11-28) | 4 |
| 12/2026 – 01/2027 | ADR thiết kế Level 2 từ các quan hệ R1–R7 của kho (văn bản, cấp, ngày hiệu lực, quan hệ hướng dẫn, định lý liên kết) | 2 |
| 01 – 02/2027 | Nhãn chuyên gia vòng 1 xong, kappa; ADR thiết kế sửa bản mã hóa (S1–S4) | 5, 10 |
| 02 – 04/2027 | Level 2: mã và định lý liên kết; mã hóa nghị định hướng dẫn | 2, 3 |
| 03 – 04/2027 | Sửa bản mã hóa chạy trên bất đồng thật; luật thứ ba qua API | 10, 4 |
| 04 – 05/2027 | Đề xuất sửa văn bản trên xung đột gieo (thêm ưu tiên, thêm ngoại lệ); baseline LLM | 11, 6 |
| 05 – 06/2027 | Viết và nộp khóa luận | 9 |
| sau 06/2027 | Bài báo: chọn nơi nộp sau | 8 |

### Tạm gác (không chặn lộ trình)

- **Nghị quyết 66.18/2026/NQ-CP và ca C24**: Level 2. Chỉ ghi giới hạn vào báo cáo. Câu hỏi Q8–Q10 đang chờ người đối chiếu (`docs/review/huong-dan-doi-chieu.md`).
- **G4** (ngoại lệ «trừ…» có tạo quyền không): Phong cho là có; chờ ý kiến người thứ hai trước khi đổi bản mã hóa.
- **Tệp của Phong**: C37 mâu thuẫn với Q4; ô «Đúng ý / Sai ý» ghi nhầm ở C26, C28, C30, C35; 15 ca «được phép» so với «không điều chỉnh». Chờ Phong trả lời.
- **Vận hành của web trên máy** (ghi 2026-12-17, xử lý sau): hiện là bản demo một máy, một người dùng.
  - Vá nhỏ: **xong 2026-12-17** (`pipeline/web.py`, 4 test trong `test_web.py`): trang lỗi chỉ báo mã lỗi, traceback in ở cửa sổ chạy server; yêu cầu quá 30 MB bị từ chối (413); yêu cầu có `Host` không phải 127.0.0.1/localhost bị từ chối (chặn DNS rebinding); POST có `Origin` của trang khác bị từ chối (403). POST không có `Origin` (curl, script) vẫn được nhận.
  - **2026-12-18, ADR-0041**: SQLite lưu việc nền và lịch sử câu hỏi, hàng đợi có giới hạn, việc dở thành «bị ngắt» sau khởi động lại, log ra tệp, `/healthz`, trang `/history`, cấu hình qua tham số và biến môi trường; giới hạn số câu hỏi tính cùng lúc, thời hạn cho mọi lệnh gọi Lean và model, bộ nhớ đệm câu trả lời theo sha256 mã nguồn Lean, sao lưu tự động, kiểm loại tệp tải lên, header bảo mật, đo tải (`eval/load/`). **ADR-0042 (cùng ngày)**: tài khoản có mật khẩu băm scrypt, ba vai hỏi / duyệt / quản trị, người duyệt lấy từ tài khoản, nhật ký thao tác, câu hỏi chỉ chủ nhân thấy và tự xóa sau 90 ngày; bắt buộc khi mở ra ngoài 127.0.0.1. Còn trước khi mở ra mạng: HTTPS (reverse proxy), đóng gói Lean kèm model, đặt lại mật khẩu tự phục vụ qua thư điện tử (hiện quản trị tạo liên kết dùng một lần bằng `auth.py reset`).

<a id="plan"></a>

## Plan theo dõi tiến độ

Lập 2026-12-08. **Đây là nơi duy nhất theo dõi trạng thái từng đầu việc.** Mục tiêu và đầu mục dài hạn ở `roadmap.md`; chi tiết việc
của người ở `review/huong-dan-doi-chieu.md#viec-can-nguoi`.

Trạng thái: ⬜ chưa làm · 🟡 đang làm · ✅ xong · ⏸ chờ (người, hoặc quyết định) · ❌ bỏ.
Một việc chỉ được ✅ khi đạt cột «Xong khi». Việc có mã Lean phải qua `lake build` (gồm hai audit).

> **2026-12-09: Level 2 TẠM DỪNG tới 01/01/2027** (quyết định của người phụ trách dự án). Tới ngày đó chỉ làm Level 1 (mục «Level 1:
> tập trung tới 01/01/2027»). Việc Level 2 ghi «⏸ L2»: không làm, không gửi phiếu Level 2 cho người. Ngày 01/01/2027 xem lại mốc M4.
> Ngoại lệ: A9 đã ghi xong; A11, H9 vốn chỉ làm sau 01/3/2027.

### Mốc

| Mốc | Ngày | Cần xong |
|---|---|---|
| M1 Level 2 phần máy | 20/12/2026 | A1–A6 |
| M2 Gửi tài liệu cho người | 15/12/2026 | P1–P3 |
| M3 Nhãn vòng 1 | 15/01/2027 | H1–H5 |
| L1 Level 1 làm tốt (mục riêng) | 31/12/2026 | B1–B5 |
| M4 «Level 2 xong» (ADR-0035 mục 7) | ~~15/02/2027~~ xem lại 01/01/2027 | A7, H6–H7 |
| M5 Nghị quyết 66.x hết hạn: so dự đoán với thực tế | 01/3/2027 | A9 |
| M6 Nộp khóa luận | cuối 06/2027 | T1–T3 |

### AI làm

| Mã | Việc | Xong khi | Mốc | Trạng thái |
|---|---|---|---|---|
| A0 | Sao lưu: push nhánh, đưa tệp 66.x vào `data/raw/nq66/` | nhánh có trên GitHub, sha256 khớp | — | ✅ 2026-12-08 (`dbe36c2`) |
| A1 | Sửa tài liệu đã cũ (FR12, tiến độ roadmap) | không còn câu trái với repo | M1 | ✅ 2026-12-08 |
| A2 | Báo cáo Level 2: một cửa vào, kiểm dữ liệu trước, ba giá trị, in cửa sổ thời gian và trạng thái duyệt (điều kiện 5 của ADR-0035) | có định lý «dữ liệu hỏng ⇒ không biết» và «nhất quán ⇒ đúng mọi ngày trong cửa sổ»; in được cho kho rượu, bia | M1 | ✅ 2026-12-08 (`Verify/ReportL2.lean`; trên kho rượu, bia phần xung đột giữa norm còn **rỗng**) |
| A3 | L2-c chiều ngược: điều kiện của quy tắc đúng ⇒ kết luận đúng như vậy | định lý kernel cho M1, M2, M4a | M1 | ✅ 2026-12-08 (X1, X4 chưa có chiều ngược) |
| A4 | Gói baseline: câu lệnh hỏi thẳng LLM cho ca Level 2 và ca `Law44`, ghi trước khi chạy | tệp câu lệnh có sha256, không lộ đáp án; hướng dẫn chạy tay | M1 | ✅ 2026-12-08 (`eval/baseline/`); **chưa chạy** (H8) |
| A5 | CI xanh trên nhánh | lần chạy GitHub Actions thành công | M1 | ✅ 2026-12-08 (`177a243`). CI đỏ từ 25/11: clone nông làm test tra lịch sử bảng thuật ngữ hỏng |
| A6 | Bản giới thiệu để gửi người: gói tệp cho từng vai | mỗi vai có danh sách tệp, không lẫn đáp án | M1 | ✅ 2026-12-08 (`python eval/packets/build.py` → `eval/packets/out/`) |
| A7 | Mã hóa đơn vị nhỏ hơn khoản (mục III của Nghị quyết 66.18), đủ ≥ 3 đơn vị tạm ngừng | điều kiện 2 của ADR-0035 (phần mã) | M4 | 🟡 mã xong 2026-12-08 theo [ADR-0037](decisions.md#adr-0037) (Accepted); chờ Phong duyệt phiếu S1 (H3) · ⏸ L2 |
| A8 | `cites` và X7 (định nghĩa lệch) | có phát hiện, ca thử | sau M4 | ⬜ · ⏸ L2 |
| A9 | Dự đoán trước ngày 28/02/2027: tình huống nào đổi kết quả khi 66.x hết hạn (I2) | ghi và commit trước 28/02/2027 | M5 | ✅ 2026-12-08 dự đoán đã ghi (`data/level2/sunset-66-18.md`, định lý `Level2Sunset.complete`); đối chiếu sau 01/3/2027 là A11, H9 |
| A11 | Đối chiếu dự đoán A9 với văn bản thật (bước 1–2 phần 3 của `sunset-66-18.md`) | phần 5 điền xong, sai được phân loại | sau M5 | ⬜ (từ 01/3/2027) |
| A10 | ADR thiết kế sửa bản mã hóa (S1–S4) và đề xuất sửa văn bản | ADR được duyệt trước khi viết mã | M4 | 🟡 2026-12-09 [ADR-0038](decisions.md#adr-0038) Proposed, kèm khảo sát `research.md#related-work` mục I; chờ duyệt (P8) |

### Level 1: tập trung tới 01/01/2027 (đề xuất 2026-12-09, chờ bạn chốt thứ tự)

Ba điểm yếu đã thấy (2026-12-09): (1) chưa có bản để người dùng thử; (2) kết luận «nhất quán» trên Luật 44 gần như rỗng: 37/41 hành vi
chỉ có norm cấm, 4 hành vi còn lại là cặp «cấm khi thiếu / được phép khi đủ» của Điều 15; (3) hai việc cùng nghĩa mà mang tên hành vi
khác nhau thì máy không thấy (đột biến M7a, M7b).

| Mã | Việc | Xong khi | Trạng thái |
|---|---|---|---|
| W1 | Hệ thống web ([ADR-0039](decisions.md#adr-0039)), phần (i): tải lên PDF/.docx/.txt, tách chung, dịch dán tay, `check`, Lean bản nháp, báo cáo | chạy hết đường trên một văn bản ngoài Luật 44; test | ✅ 2026-12-09 (`pipeline/web.py`; thử trên Nghị định 105/2017: 41 điều, S1–S5 đạt) |
| W2 | Phần (ii): model mở chạy trên máy qua Ollama; đo trên 15 điều đã duyệt bằng `translate.py compare` | có số đo khớp chặt/nới so với bản tay | 🟡 lần 9 xong 2026-12-12 (tách bước chọn tính chất, rồi khóa): nhãn bước 1 đúng 65/69, nhưng bước 2 tính chất 50/69, giống bản đã duyệt 24/77 (lần 7: 26/77), vì model né sang `not_encoded` và đặt nguồn khác cấp (`eval/localmodel/README.md`). Chưa đạt ngưỡng ≥ 40/77. Lần 11 (`--cover`): tính chất 54/69 (đích 15/20) nhưng hành vi quyết định giống 17/48: chỗ nghẽn là điều kiện. Lần 10: bất đồng giữa hai mẫu bắt 16/21 hành vi sai. Còn: model lớn qua OpenRouter (chờ key) |
| W3 | Phần (iii): duyệt trên web (chấp nhận/bác từng norm, lý do, người duyệt) → phiếu đúng định dạng `promote.py` → `promote` | một văn bản thử đi từ tải lên tới báo cáo đã duyệt | ✅ 2026-12-09: chạy hết đường trên Nghị định 105/2017 với bản dịch thử (`lake build`, định lý `consistent`, `no_conflict`), rồi gỡ khỏi thư viện vì bản dịch là bản thử; 6 test mới |
| W4 | Đọc kết quả và hỏi bằng lời trên web ([ADR-0040](decisions.md#adr-0040)): trang `/read` (kết luận, độ rỗng, định lý và tiên đề, từng điều bằng lời, khoản không mã hóa); `/ask` nhận câu hỏi bằng lời, Qwen3.5-9B chỉ rút hành vi và sự kiện có căn cứ trong câu hỏi, người dùng xác nhận, câu trả lời do bộ chạy ca tính | chạy trên Luật 44; test | ✅ 2026-12-10: thử thật 2 câu hỏi, đúng hành vi và tuổi, bỏ 6 và 12 giá trị model đoán không có căn cứ; khoảng 1,5 phút mỗi câu. Đo 2026-12-11 trên 20 câu do AI soạn (`eval/askwords/`): hành vi đúng 14/20, sự kiện nói rõ đúng 15/25, sai 1; lần 2 (3 hành vi đề xuất, lọc phủ định): hành vi đúng nằm trong 3 đề xuất 20/20, «thêm» 16 → 5 (cùng bộ câu, lạc quan) |
| B1 | Bản dùng thử: `lexproof ask` hỏi một tình huống (chọn sự kiện từ bảng atom đã duyệt) → norm áp dụng, nguồn, xung đột, «ngoài phạm vi», «không biết», trạng thái duyệt; nút xuất chứng minh kernel. Không LLM, không phải chatbot | chạy được 37 ca nhóm «bán» và 70 ca `Law44` qua công cụ, kết quả khớp bộ chạy ca có định lý | ✅ 2026-12-10: `pipeline/ask.py` (law44, alcohol-sale): chọn hành vi và sự kiện từ bảng atom, trả lời cấm / bắt buộc / được phép / xung đột / không norm nào áp dụng (kèm phạm vi) / không biết / ngoài phạm vi, kèm norm, nguồn, trạng thái duyệt; `--proof` viết tệp Lean và kernel kiểm (chỉ tiên đề whitelist). `pipeline/tests/test_ask.py`: 37/37 ca nhóm «bán» và 70/70 ca `Law44` cho đúng kết quả, norm áp dụng và phạm vi của bộ chạy ca |
| B2 | Văn bản thứ hai cho Level 1: một luật có nhiều quyền, nghĩa vụ (quyết định Q5 ngày 27/11, chưa chọn). AI đề xuất 3 ứng viên kèm số norm cho phép/bắt buộc ước tính; bạn chọn (P9) | đã chọn, đã tải bản Công báo, đã tách điều khoản | 🟡 2026-12-10: chọn Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 (39 điều); đã tải bản Công báo (PDF, .doc, khớp chữ), đã tách (`data/segmented/91-2025-QH15.json`, S1–S5 đạt), ghi ở `data/README.md`. Bảng thuật ngữ nháp của AI (`data/glossary/91-2025-QH15.json`: 33 act, 46 atom, đều «proposed»), phiếu `docs/review/duyet-bang-thuat-ngu-91-2025-QH15.md` chờ Phong duyệt. Còn: duyệt bảng, dịch, duyệt norm. 2026-12-16: Phong duyệt xong bảng thuật ngữ (79/79) và cạnh kéo theo (17 nhận, E18 bác); đã áp. Tiếp: dịch và duyệt norm |
| B3 | Điểm mù tên hành vi: danh mục hành vi (D49) và đề xuất cạnh kéo theo cho mọi cặp hành vi gần nghĩa; đo lại trên mutant M7a, M7b | số mutant M7 bị bắt trước/sau, có cạnh chờ duyệt | ✅ 2026-12-10: `pipeline/acts.py`: danh mục act, cảnh báo «lần đầu dùng act ở khoản» (in trên phiếu duyệt norm), cặp gần nghĩa và cạnh của chúng. Đo lại post-hoc (`eval/mutation/posthoc-acts.md`): M7a 3 → 14/18, M7b 0 → 18/18 có cảnh báo; 0 cảnh báo ở đối chứng lành và trên mọi bản dịch đã duyệt. Cạnh chờ duyệt: 11 của Luật 44, 18 mới cho 91/2025/QH15 (`docs/review/duyet-canh-keo-theo-91-2025-QH15.md`) |
| B4 | Dịch ngược tiếng Việt từ norm để người duyệt đối chiếu (FR5, G2.2 đang Open) | phiếu duyệt in câu dịch ngược cạnh chữ luật | ✅ 2026-12-10: mục «1a. Đọc lại từng norm bằng lời» trên phiếu duyệt (`promote.sentence`, tất định, dùng giải thích của bảng thuật ngữ); 2 test |
| B5 | Cổng duyệt cưỡng chế (G2.1): `promote` từ chối norm không có phiếu đã duyệt khớp sha256 | test chứng tỏ bản chưa duyệt bị từ chối | ✅ 2026-12-10: `pipeline/gate.py` (chạy trong CI qua test); 16 module ghi «đã duyệt» đều đạt; 3 test (module tự ghi «đã duyệt» không có phiếu, bản dịch đổi, người duyệt khác: đều bị từ chối) |
| B7 | Văn bản thứ ba cho Level 1: Nghị định 105/2017/NĐ-CP (kinh doanh rượu; khác loại văn bản, có quyền và điều kiện cấp phép; là D4 của cụm Level 2 nên Level 2 dùng lại) | bảng thuật ngữ duyệt, dịch, duyệt norm, chạy | 🟡 2026-12-11: đã tách (`data/segmented/105-2017-ND-CP.json`, S1–S5 đạt), bảng thuật ngữ nháp 26 act, 47 atom (`docs/review/duyet-bang-thuat-ngu-105-2017-ND-CP.md`), chờ Phong sau văn bản 2. 2026-12-16: Phong duyệt xong bảng thuật ngữ (73/73), đã áp. Tiếp: dịch và duyệt norm |
| B8 | Bộ «mâu thuẫn đã biết» (`docs/experiments.md#known-defects`): mâu thuẫn trong một văn bản đã được công bố, phân loại D/R/S/X/N, đo tỉ lệ LexProof tìm lại | ≥ 10 ứng viên đã kiểm nguồn, các ứng viên D/R/S đã mã hóa và chạy | 🟡 2026-12-16: 19 ứng viên (K1–K19), 9 ca đã mã hóa và chạy (`eval/known/`): theo chữ tìm lại 1/8, sáu ca cần cách đọc không viết ra, một ca chữ luật không mâu thuẫn. Còn lại: người học luật xác nhận các cách đọc (Q-K1–Q-K3) |
| B9 | Mười luật thử (`eval/laws10/`): bảng thuật ngữ AI soạn, 32 điều dịch bằng Qwen3.5-9B, chạy Lean (nháp), nạp lên web (`eval/laws10/to_web.py`) | Phong xác nhận phân loại 35 cặp xung đột (phiếu `docs/review/duyet-xung-dot-laws10.md`) | ✅ 2026-12-12: 31/32 điều qua `check`, 310 norm, 35 cặp ở 5 luật; AI cho là cả 35 do bản dịch (điều kiện 16, loại quy định 7, mất phủ định 7, nhầm hành vi 5). Chờ Phong. 2026-12-16: Phong xác nhận cả 10 nhóm (35 cặp) là lỗi bản dịch; H1: «trái phép» rộng hơn «không được cho phép» (gồm sai hoặc vượt nội dung giấy phép), bảng thuật ngữ 73/2021 chưa sửa theo |
| B10 | Bộ ca kiểm mới cho Luật 91/2025 (`eval/law91-cases/`, thiết kế ghi trước 2026-12-19) và baseline v2 (`eval/baseline/README.md#thủ-tục-v2`) | 60 ca đóng băng trước khi mã hóa; hai người gán nhãn độc lập; chấm bằng `score.py` (Wilson, McNemar) | 🟡 2026-12-19: thiết kế và công cụ xong (`build.py check/freeze`, `labels.py`, `stats.py`, `score.py` bộ `law91`, 13 test); chờ Phương viết ca, Phong xác nhận giả định chung, P1/P2 |
| B6 | ADR-0038 (sửa (b), (c)): làm sau B2, khi có xung đột thật để sửa | — | ⏸ P8 |

### Người phụ trách dự án

| Mã | Việc | Mốc | Trạng thái |
|---|---|---|---|
| P1 | Chốt người mới là người gán nhãn hay người duyệt thứ hai | M2 | ⏸ |
| P2 | Điền phiếu đồng ý, gửi người gán nhãn | M2 | ⏸ |
| P3 | Gửi tài liệu cho Phong và người gán nhãn | M2 | ⏸ |
| P4 | Quyết gộp `level2-corpus` vào `main` (pull request) | M1 | ✅ 2026-12-10: `main` tiến nhanh (fast-forward) tới `ba05cf3` của `level2-corpus`, CI xanh ở commit đó |
| P5 | Dịch qua API: tiếp tục hoãn hay làm | M4 | ⏸ |
| P6 | Đồng tác giả | trước khi nộp bài | ⏸ |
| P7 | Duyệt ADR-0037 (tạm ngừng một phần) | M4 | ✅ 2026-12-08 |
| P8 | Duyệt ADR-0038 (thiết kế sửa (b), (c)) | M4 | ⏸ |
| P9 | Chọn văn bản thứ hai cho Level 1 (B2) | L1 | ✅ 2026-12-10: Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 |

### Người duyệt và người gán nhãn

| Mã | Việc (mã chi tiết trong `docs/review/huong-dan-doi-chieu.md#viec-can-nguoi`) | Mốc | Trạng thái |
|---|---|---|---|
| H1 | Q11, Q15 (chặn ca C24) — R1 | M3 | ⏸ L2 |
| H2 | Q14, Q20 — R2 | M3 | ⏸ L2 |
| H3 | Duyệt phiếu nguồn S1, S2, S2b, S3 — R3–R6 | M3 | ⏸ L2 |
| H4 | Chấm 30 dòng mẫu và 7 ứng viên 66.x — R9 | M3 | ⏸ L2 |
| H5 | Gán nhãn 70 ca `Law44` (hai người) — A-1 | M3 | ⏸ |
| H6 | Gán nhãn 14 ca Level 2 — A-3 | M4 | ⏸ L2 |
| H7 | Thảo luận bất đồng, kappa — A-4 | M4 | ⏸ |
| H9 | Người học luật chấm bảng dự đoán hết hạn (bước 3, `data/level2/sunset-66-18.md`) | sau M5 | ⏸ (từ 01/3/2027) |
| H8 | Chạy baseline LLM theo `eval/baseline/README.md` (người không phải AI đang viết repo) | M3 | ⏸ |

### Khóa luận

| Mã | Việc | Mốc | Trạng thái |
|---|---|---|---|
| T1 | Chương Level 2 từ ADR-0035, 0036 và kết quả | 04/2027 | ⬜ |
| T2 | Chương đánh giá: nhãn độc lập, baseline | 05/2027 | ⬜ |
| T3 | Hoàn thiện, slide, nộp | M6 | ⬜ |

### Nhật ký

- 2026-12-16: phép đo mù (`eval/known/blind/`): Qwen3.5-9B nêu đúng cách đọc còn thiếu ở 1/6 ca, báo nhầm 2/30 đối chứng. Điều kiện bỏ đã ghi trước xảy ra: không dùng model 9B (không suy nghĩ) làm bộ phát hiện.
- 2026-12-16: **áp bản sửa Q20**: Phong chấp nhận đủ hai phiếu Điều 12, 13 lần 2; `Law44` có 86 norm, vẫn `consistent`; `Law44Drafting` 86/86, 610, 8/8, 0 «không biết»; `Level2Fill` theo bản mới (9 norm đổi; ngưỡng 5,5 độ của bia đọc đúng mục). Báo cáo `reports/law44-2026-12-16.md`. Thêm `Verify/ClashPairs.lean`: kernel bỏ qua các cặp không thể xung đột (có chứng minh), `Article12` 810 → 16 giây.
- 2026-12-16: soạn bản sửa Q20 cho `Law44` (`eval/patches/q20/`): Điều 12 đọc đúng độ cồn của bia, Điều 13 kéo 9 lệnh cấm của Điều 12 (77 → 86 norm). Kernel kiểm hợp lệ, không xung đột, cục bộ, không mất lệnh cấm cũ. **Chưa áp**, chờ Phong duyệt hai phiếu `docs/review/duyet-ban-dich-dieu-12-lan-2.md`, `-13-lan-2.md`.
- 2026-12-16: nhận và áp phiếu của Phong: bảng thuật ngữ 91/2025 và 105/2017, cạnh 91/2025, xung đột mười luật; trả lời Q1 (giữ nguyên, khớp bản mã hóa) và Q20 (**có**: Điều 13 kéo Điều 12 sang rượu 5,5–15 độ và bia từ 5,5 độ). Q20 nghĩa là `Law44` đang mã hóa thiếu; cần bản vá và phiếu duyệt mới, kết luận «nhất quán» phải chạy lại sau đó.
- 2026-12-16: B8, lượt tìm có hệ thống: thêm 16 ứng viên có nguồn, mã hóa và chạy 9 ca (`eval/known/`, đăng ký trước, AI mã hóa, chưa duyệt). Theo chữ tìm lại 1/8; các ca khác chỉ xung đột khi thêm cách đọc (cạnh kéo theo). K4 (Nghị định 60/2021) đã được Nghị định 111/2025 sửa đúng chỗ. K11 còn một ứng viên trên Luật 32/2026, chờ người học luật.
- 2026-12-14: Kiểm nhất quán bắt được lỗi dịch nào (`eval/detect/`, đăng ký trước): trên Luật 44, xung đột Lean bắt 27% hành vi dịch sai, đúng 91% khi báo; 71% hành vi sai nằm trong vùng mù (hành vi không có hai tính chất khắc nhau, định lý `not_conflict_of_noClashAct`), ngoài vùng mù bắt 30/32. Thêm cảnh báo phủ định (`pipeline/polarity.py`, in trong báo cáo nháp và phiếu duyệt): mười luật thử 5/5 đúng, Luật 44 và các bản đã duyệt 0 cảnh báo.
- 2026-12-12: B9 mười luật thử: 31/32 điều qua `check`, 310 norm. Lean báo 35 cặp ở 5 luật, AI đối chiếu chữ luật và cho là cả 35 do bản dịch. Kiểu lỗi mới là mất phủ định («không thực hiện», «chấm dứt»). Điều 11 của 60/2024 bị dừng tay vì model lặp quá 60 phút. Mười luật đã nạp lên web; phiếu cho Phong `docs/review/duyet-xung-dot-laws10.md`.
- 2026-12-12: W2 lần 11 (`--cover`: mỗi khoản có nhãn phải có norm, `not_encoded` chỉ cho «không mã hóa»): tính chất 50 → 54/69, sáu điều đích 7 → 15/20, nhưng hành vi quyết định giống 20 → 17/48, norm giống 24 → 20/77. Chỗ nghẽn đã sang điều kiện; bước tiếp là model lớn hơn, không thêm ràng buộc lược đồ.
- 2026-12-12: W2 lần 10 (một mẫu nhiệt độ 0,7): chỗ hai lần trả lời quyết định khác nhau bắt được 16/21 hành vi sai, 16/20 chỗ bị đánh dấu là sai (bỏ Điều 5: mẫu hỏng JSON khi máy ngủ; tính cả Điều 5 theo cách ghi trước: 22/35 = 63%, dưới dự đoán 70%).
- 2026-12-12: đọc câu hỏi lần 3 (nói lại câu hỏi bằng từ của luật trước): hành vi khớp nhất 12 → 15/20, trong 3 đề xuất 20 → 19/20, sự kiện 16 → 18/25, 18 phút. Web chưa đổi; cần bộ câu hỏi mới để đo thật.
- 2026-12-12: W2 lần 8 (mục «requirement», quy tắc v4): tính chất 48 → 51/69, sáu điều đích 7/20, giống 26/77; dự đoán sai. Lần 9 (bước 1 chỉ chọn loại quy định, bước 2 khóa theo nhãn): bước 1 65/69 (đích 17/20), bước 2 50/69, giống 24/77; 8 đơn vị bị đẩy vào `not_encoded`, 8 lệch cấp nguồn, 3 sai đúng chỗ bước 1 sai. Thêm `semdiff` (so hai bản dịch theo quyết định, mọi tình huống): hành vi quyết định giống bản duyệt 20–23/48 ở các lần 5–9. Lần 10, 11 đã ghi trước.
- 2026-12-11: đọc câu hỏi lần 2: hành vi đúng trong 3 đề xuất 20/20 (khớp nhất 12/20), «thêm» 5. Cần bộ câu hỏi mới để đo thật.
- 2026-12-11: đo việc đọc câu hỏi (W4): hành vi 14/20, sự kiện 15/25, sai 1; dự đoán sai (16/20, 75%). Tài liệu kiến trúc, lộ trình, FR17 cập nhật.
- 2026-12-11: chốt văn bản thứ ba cho Level 1: Nghị định 105/2017/NĐ-CP (B7); mở bộ «mâu thuẫn đã biết» (B8) làm phép đo độc lập.
- 2026-12-11: giao diện web làm lại cho dễ đọc (thanh điều hướng, kết quả bằng thẻ màu, «Vì sao» bằng câu đọc lại, nút dùng giá trị bình thường, trang «Cách đọc kết quả», thanh bước cho văn bản mới). Hướng dẫn cài cho người khác: `docs/conventions.md#huong-dan-cai-dat` (cách A: tự cài trên máy họ).
- 2026-12-11: W2 lần 7 (lược đồ v4 đóng): qua `check` 9 → 15/15, giống 24 → 26/77, 103 phút. Lỗi còn lại là cách đọc (cấm thành bắt buộc; Điều 19 gộp điều kiện), không còn lỗi hình thức.
- 2026-12-10: ADR-0040 (người phụ trách dự án chọn): web có trang đọc kết quả `/read` và hỏi bằng lời qua Qwen3.5-9B; model chỉ đổi câu hỏi thành sự kiện, câu trả lời tất định do kernel tính. CLAUDE.md đổi câu «chatbot sau Level 2».
- 2026-12-10: W2: quy tắc v2 (atom tham số dùng `param`); `localmodel` gọi được OpenRouter (key từ biến môi trường, `data_collection: deny`, ghi chi phí, `--max-usd`); lần 6+ (API) ghi trước trong README. Chờ key.
- 2026-12-10: B3 xong (post-hoc, không phải tỉ lệ phát hiện): cảnh báo «lần đầu dùng act ở khoản» bắt 14/18 M7a, danh mục bắt 18/18 M7b. Điểm mù còn lại: khoản nêu nhiều hành vi cùng lúc (Điều 5 khoản 3). 18 cạnh kéo theo nháp cho Luật Bảo vệ dữ liệu cá nhân.
- 2026-12-10: B1 xong: bản dùng thử dòng lệnh `pipeline/ask.py`; khớp bộ chạy ca trên 107 ca; xuất chứng minh kernel. Chưa có giao diện web cho nó.
- 2026-12-10: `ask` lên trang web (`/ask`): chọn hành vi, chọn sự kiện từ danh sách, kết quả kèm giả định, nút xuất chứng minh kernel.
- 2026-12-10: B5 xong: cổng duyệt kiểm trên chính `LexProof/Laws/` (không chỉ lúc `promote`), chạy trong CI. G2.1 Planned → Partial.
- 2026-12-10: B4 xong: phiếu duyệt norm đọc lại mỗi norm thành câu tiếng Việt từ giải thích của bảng thuật ngữ (không LLM). G2.2 Open → Partial.
- 2026-12-10: P4: gộp `level2-corpus` vào `main` (fast-forward, 45 commit, không cần commit gộp). Phong làm việc từ `main`.
- 2026-12-10: W2 lần 5 (ví dụ mẫu + quy tắc): qua `check` 8 → 9/15, norm giống 13 → 24/77, 219 phút; Điều 21 hết giờ; Điều 16 vẫn sai nghĩa. Đo trong mẫu, lạc quan.
- 2026-12-10: P9 chốt văn bản thứ hai cho Level 1: Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15. Đã tải và tách (B2). Nút «dịch bằng model» trên web dùng lược đồ v3 và 2 vòng sửa. W2 lần 5 (bước 3) đang chạy. Bảng thuật ngữ nháp cho 91/2025/QH15 xong, chờ Phong duyệt.
- 2026-12-10: W2 lần 4 (lược đồ v3 + vòng sửa theo `check`, tối đa 3 vòng): qua `check` 3 → 8/15, norm giống bản đã duyệt 10 → 13/77, nhưng 196 phút. Vòng sửa ngừng tiến bộ sau 1–2 vòng; lỗi còn lại là atom tự đặt và trích dẫn không nguyên văn. Điều 16 vẫn sai nghĩa.
- 2026-12-09: W2 lần 2, 3 (lược đồ JSON v1, v2): norm giống bản đã duyệt 2 → 10/77, nhưng số điều qua `check` vẫn 3–4/15; lỗi còn lại cần bước 2 (vòng sửa theo `check`). Hai lỗi lược đồ của AI đã ghi.
- 2026-12-09: W2 lần 1: Qwen3.5-9B không suy nghĩ chưa dùng được làm cách dịch mặc định (4/15 qua `check`, 2/77 norm giống bản đã duyệt).
- 2026-12-09: chốt model mở Qwen3.5-9B cho W2 (thay Qwen2.5-7B tôi chọn ban đầu). Nếu cần GPU lớn (fine-tune), người phụ trách có RTX PRO 6000 trên Kaggle Competitions.
- 2026-12-09: W3 xong: duyệt trên web ghi phiếu đúng định dạng `promote.py`; mỗi quyết định duyệt được lưu (dữ liệu cho fine-tune sau này). `promote` nhận văn bản khác Luật 44.
- 2026-12-09: ADR-0039 (Accepted): hệ thống web trên máy. W1 xong; bộ tách nhận mẫu chung (không đổi kết quả của Luật 44, có test).
- 2026-12-09: người phụ trách dự án tạm dừng Level 2 tới 01/01/2027, tập trung Level 1. Thêm mục B1–B6, mốc L1; đánh dấu ⏸ L2.
- 2026-12-09: A10: ADR-0038 (Proposed) và khảo sát thay đổi chuẩn tắc (ADR-0034 đòi khảo sát trước khi thiết kế (c)).
- 2026-12-08: ADR-0037 được duyệt. A9: dự đoán hết hạn Nghị quyết 66.18 ghi trước, kernel chứng minh danh sách 10 norm đổi là đủ (trên bản mã hóa, cách đọc «như văn bản ghi»).
- 2026-12-08: A7 phần mã: `suspendsPart` + cách đọc bằng phép thay atom; mục III của Nghị quyết 66.18 vào kho, kho có 3 đơn vị tạm ngừng. Bản in báo cáo Level 2 nay có 3 tác động lên văn bản bậc cao trong 01/7/2026–28/02/2027.
- 2026-12-08: A4, A6 xong. CI xanh trở lại (A5); `main` còn đỏ cho tới khi gộp nhánh (P4).
- 2026-12-08: A2, A3 xong. Bản in đầu tiên lộ lỗi: tác động của Nghị quyết 66.18 hiện cả ở năm 2020; đã sửa, thêm định lý và ca thử.
- 2026-12-08: lập plan; push `level2-corpus` (kèm 52 tệp 66.x). Kiểm cùng ngày: `lake build` 118/118, audit 5 188 khai báo, 150 test Python đạt.
