# Plan theo dõi tiến độ

Lập 2026-12-08. **Đây là nơi duy nhất theo dõi trạng thái từng đầu việc.** Mục tiêu và đầu mục dài hạn ở `roadmap.md`; chi tiết việc
của người ở `review/viec-can-nguoi.md`.

Trạng thái: ⬜ chưa làm · 🟡 đang làm · ✅ xong · ⏸ chờ (người, hoặc quyết định) · ❌ bỏ.
Một việc chỉ được ✅ khi đạt cột «Xong khi». Việc có mã Lean phải qua `lake build` (gồm hai audit).

> **2026-12-09: Level 2 TẠM DỪNG tới 01/01/2027** (quyết định của người phụ trách dự án). Tới ngày đó chỉ làm Level 1 (mục «Level 1:
> tập trung tới 01/01/2027»). Việc Level 2 ghi «⏸ L2»: không làm, không gửi phiếu Level 2 cho người. Ngày 01/01/2027 xem lại mốc M4.
> Ngoại lệ: A9 đã ghi xong; A11, H9 vốn chỉ làm sau 01/3/2027.

## Mốc

| Mốc | Ngày | Cần xong |
|---|---|---|
| M1 Level 2 phần máy | 20/12/2026 | A1–A6 |
| M2 Gửi tài liệu cho người | 15/12/2026 | P1–P3 |
| M3 Nhãn vòng 1 | 15/01/2027 | H1–H5 |
| L1 Level 1 làm tốt (mục riêng) | 31/12/2026 | B1–B5 |
| M4 «Level 2 xong» (ADR-0035 mục 7) | ~~15/02/2027~~ xem lại 01/01/2027 | A7, H6–H7 |
| M5 Nghị quyết 66.x hết hạn: so dự đoán với thực tế | 01/3/2027 | A9 |
| M6 Nộp khóa luận | cuối 06/2027 | T1–T3 |

## AI làm

| Mã | Việc | Xong khi | Mốc | Trạng thái |
|---|---|---|---|---|
| A0 | Sao lưu: push nhánh, đưa tệp 66.x vào `data/raw/nq66/` | nhánh có trên GitHub, sha256 khớp | — | ✅ 2026-12-08 (`dbe36c2`) |
| A1 | Sửa tài liệu đã cũ (FR12, tiến độ roadmap) | không còn câu trái với repo | M1 | ✅ 2026-12-08 |
| A2 | Báo cáo Level 2: một cửa vào, kiểm dữ liệu trước, ba giá trị, in cửa sổ thời gian và trạng thái duyệt (điều kiện 5 của ADR-0035) | có định lý «dữ liệu hỏng ⇒ không biết» và «nhất quán ⇒ đúng mọi ngày trong cửa sổ»; in được cho kho rượu, bia | M1 | ✅ 2026-12-08 (`Verify/ReportL2.lean`; trên kho rượu, bia phần xung đột giữa norm còn **rỗng**) |
| A3 | L2-c chiều ngược: điều kiện của quy tắc đúng ⇒ kết luận đúng như vậy | định lý kernel cho M1, M2, M4a | M1 | ✅ 2026-12-08 (X1, X4 chưa có chiều ngược) |
| A4 | Gói baseline: câu lệnh hỏi thẳng LLM cho ca Level 2 và ca `Law44`, ghi trước khi chạy | tệp câu lệnh có sha256, không lộ đáp án; hướng dẫn chạy tay | M1 | ✅ 2026-12-08 (`eval/baseline/`); **chưa chạy** (H8) |
| A5 | CI xanh trên nhánh | lần chạy GitHub Actions thành công | M1 | ✅ 2026-12-08 (`177a243`). CI đỏ từ 25/11: clone nông làm test tra lịch sử bảng thuật ngữ hỏng |
| A6 | Bản giới thiệu để gửi người: gói tệp cho từng vai | mỗi vai có danh sách tệp, không lẫn đáp án | M1 | ✅ 2026-12-08 (`python eval/packets/build.py` → `eval/packets/out/`) |
| A7 | Mã hóa đơn vị nhỏ hơn khoản (mục III của Nghị quyết 66.18), đủ ≥ 3 đơn vị tạm ngừng | điều kiện 2 của ADR-0035 (phần mã) | M4 | 🟡 mã xong 2026-12-08 theo [ADR-0037](decisions/0037-partial-suspension.md) (Accepted); chờ Phong duyệt phiếu S1 (H3) · ⏸ L2 |
| A8 | `cites` và X7 (định nghĩa lệch) | có phát hiện, ca thử | sau M4 | ⬜ · ⏸ L2 |
| A9 | Dự đoán trước ngày 28/02/2027: tình huống nào đổi kết quả khi 66.x hết hạn (I2) | ghi và commit trước 28/02/2027 | M5 | ✅ 2026-12-08 dự đoán đã ghi (`data/level2/sunset-66-18.md`, định lý `Level2Sunset.complete`); đối chiếu sau 01/3/2027 là A11, H9 |
| A11 | Đối chiếu dự đoán A9 với văn bản thật (bước 1–2 phần 3 của `sunset-66-18.md`) | phần 5 điền xong, sai được phân loại | sau M5 | ⬜ (từ 01/3/2027) |
| A10 | ADR thiết kế sửa bản mã hóa (S1–S4) và đề xuất sửa văn bản | ADR được duyệt trước khi viết mã | M4 | 🟡 2026-12-09 [ADR-0038](decisions/0038-repair-design.md) Proposed, kèm khảo sát `related-work.md` mục I; chờ duyệt (P8) |

## Level 1: tập trung tới 01/01/2027 (đề xuất 2026-12-09, chờ bạn chốt thứ tự)

Ba điểm yếu đã thấy (2026-12-09): (1) chưa có bản để người dùng thử; (2) kết luận «nhất quán» trên Luật 44 gần như rỗng: 37/41 hành vi
chỉ có norm cấm, 4 hành vi còn lại là cặp «cấm khi thiếu / được phép khi đủ» của Điều 15; (3) hai việc cùng nghĩa mà mang tên hành vi
khác nhau thì máy không thấy (đột biến M7a, M7b).

| Mã | Việc | Xong khi | Trạng thái |
|---|---|---|---|
| W1 | Hệ thống web ([ADR-0039](decisions/0039-local-web-system.md)), phần (i): tải lên PDF/.docx/.txt, tách chung, dịch dán tay, `check`, Lean bản nháp, báo cáo | chạy hết đường trên một văn bản ngoài Luật 44; test | ✅ 2026-12-09 (`pipeline/web.py`; thử trên Nghị định 105/2017: 41 điều, S1–S5 đạt) |
| W2 | Phần (ii): model mở chạy trên máy qua Ollama; đo trên 15 điều đã duyệt bằng `translate.py compare` | có số đo khớp chặt/nới so với bản tay | 🟡 lần 7 xong 2026-12-11 (lược đồ v4 đóng theo bảng thuật ngữ): qua `check` 15/15, giống bản đã duyệt 26/77, 103 phút; nhưng sai tính chất (cấm ↔ bắt buộc) ở khoảng một nửa số điều (`eval/localmodel/README.md`). Chưa đạt ngưỡng ≥ 40/77. Còn: model lớn qua OpenRouter (chờ key) |
| W3 | Phần (iii): duyệt trên web (chấp nhận/bác từng norm, lý do, người duyệt) → phiếu đúng định dạng `promote.py` → `promote` | một văn bản thử đi từ tải lên tới báo cáo đã duyệt | ✅ 2026-12-09: chạy hết đường trên Nghị định 105/2017 với bản dịch thử (`lake build`, định lý `consistent`, `no_conflict`), rồi gỡ khỏi thư viện vì bản dịch là bản thử; 6 test mới |
| W4 | Đọc kết quả và hỏi bằng lời trên web ([ADR-0040](decisions/0040-question-in-words.md)): trang `/read` (kết luận, độ rỗng, định lý và tiên đề, từng điều bằng lời, khoản không mã hóa); `/ask` nhận câu hỏi bằng lời, Qwen3.5-9B chỉ rút hành vi và sự kiện có căn cứ trong câu hỏi, người dùng xác nhận, câu trả lời do bộ chạy ca tính | chạy trên Luật 44; test | ✅ 2026-12-10: thử thật 2 câu hỏi, đúng hành vi và tuổi, bỏ 6 và 12 giá trị model đoán không có căn cứ; khoảng 1,5 phút mỗi câu. Đo 2026-12-11 trên 20 câu do AI soạn (`eval/askwords/`): hành vi đúng 14/20, sự kiện nói rõ đúng 15/25, sai 1; lần 2 (3 hành vi đề xuất, lọc phủ định): hành vi đúng nằm trong 3 đề xuất 20/20, «thêm» 16 → 5 (cùng bộ câu, lạc quan) |
| B1 | Bản dùng thử: `lexproof ask` hỏi một tình huống (chọn sự kiện từ bảng atom đã duyệt) → norm áp dụng, nguồn, xung đột, «ngoài phạm vi», «không biết», trạng thái duyệt; nút xuất chứng minh kernel. Không LLM, không phải chatbot | chạy được 37 ca nhóm «bán» và 70 ca `Law44` qua công cụ, kết quả khớp bộ chạy ca có định lý | ✅ 2026-12-10: `pipeline/ask.py` (law44, alcohol-sale): chọn hành vi và sự kiện từ bảng atom, trả lời cấm / bắt buộc / được phép / xung đột / không norm nào áp dụng (kèm phạm vi) / không biết / ngoài phạm vi, kèm norm, nguồn, trạng thái duyệt; `--proof` viết tệp Lean và kernel kiểm (chỉ tiên đề whitelist). `pipeline/tests/test_ask.py`: 37/37 ca nhóm «bán» và 70/70 ca `Law44` cho đúng kết quả, norm áp dụng và phạm vi của bộ chạy ca |
| B2 | Văn bản thứ hai cho Level 1: một luật có nhiều quyền, nghĩa vụ (quyết định Q5 ngày 27/11, chưa chọn). AI đề xuất 3 ứng viên kèm số norm cho phép/bắt buộc ước tính; bạn chọn (P9) | đã chọn, đã tải bản Công báo, đã tách điều khoản | 🟡 2026-12-10: chọn Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 (39 điều); đã tải bản Công báo (PDF, .doc, khớp chữ), đã tách (`data/segmented/91-2025-QH15.json`, S1–S5 đạt), ghi ở `data/README.md`. Bảng thuật ngữ nháp của AI (`data/glossary/91-2025-QH15.json`: 33 act, 46 atom, đều «proposed»), phiếu `docs/review/duyet-bang-thuat-ngu-91-2025-QH15.md` chờ Phong duyệt. Còn: duyệt bảng, dịch, duyệt norm |
| B3 | Điểm mù tên hành vi: danh mục hành vi (D49) và đề xuất cạnh kéo theo cho mọi cặp hành vi gần nghĩa; đo lại trên mutant M7a, M7b | số mutant M7 bị bắt trước/sau, có cạnh chờ duyệt | ✅ 2026-12-10: `pipeline/acts.py`: danh mục act, cảnh báo «lần đầu dùng act ở khoản» (in trên phiếu duyệt norm), cặp gần nghĩa và cạnh của chúng. Đo lại post-hoc (`docs/mutation-posthoc-acts.md`): M7a 3 → 14/18, M7b 0 → 18/18 có cảnh báo; 0 cảnh báo ở đối chứng lành và trên mọi bản dịch đã duyệt. Cạnh chờ duyệt: 11 của Luật 44, 18 mới cho 91/2025/QH15 (`docs/review/duyet-canh-keo-theo-91-2025-QH15.md`) |
| B4 | Dịch ngược tiếng Việt từ norm để người duyệt đối chiếu (FR5, G2.2 đang Open) | phiếu duyệt in câu dịch ngược cạnh chữ luật | ✅ 2026-12-10: mục «1a. Đọc lại từng norm bằng lời» trên phiếu duyệt (`promote.sentence`, tất định, dùng giải thích của bảng thuật ngữ); 2 test |
| B5 | Cổng duyệt cưỡng chế (G2.1): `promote` từ chối norm không có phiếu đã duyệt khớp sha256 | test chứng tỏ bản chưa duyệt bị từ chối | ✅ 2026-12-10: `pipeline/gate.py` (chạy trong CI qua test); 16 module ghi «đã duyệt» đều đạt; 3 test (module tự ghi «đã duyệt» không có phiếu, bản dịch đổi, người duyệt khác: đều bị từ chối) |
| B7 | Văn bản thứ ba cho Level 1: Nghị định 105/2017/NĐ-CP (kinh doanh rượu; khác loại văn bản, có quyền và điều kiện cấp phép; là D4 của cụm Level 2 nên Level 2 dùng lại) | bảng thuật ngữ duyệt, dịch, duyệt norm, chạy | 🟡 2026-12-11: đã tách (`data/segmented/105-2017-ND-CP.json`, S1–S5 đạt), bảng thuật ngữ nháp 26 act, 47 atom (`docs/review/duyet-bang-thuat-ngu-105-2017-ND-CP.md`), chờ Phong sau văn bản 2 |
| B8 | Bộ «mâu thuẫn đã biết» (`docs/known-defects.md`): mâu thuẫn trong một văn bản đã được công bố, phân loại D/R/S/X/N, đo tỉ lệ LexProof tìm lại | ≥ 10 ứng viên đã kiểm nguồn, các ứng viên D/R/S đã mã hóa và chạy | 🟡 2026-12-11: lượt tìm đầu 3 ứng viên (đều loại N); cần người học luật tìm có hệ thống |
| B6 | ADR-0038 (sửa (b), (c)): làm sau B2, khi có xung đột thật để sửa | — | ⏸ P8 |

## Người phụ trách dự án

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

## Người duyệt và người gán nhãn

| Mã | Việc (mã chi tiết trong `viec-can-nguoi.md`) | Mốc | Trạng thái |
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

## Khóa luận

| Mã | Việc | Mốc | Trạng thái |
|---|---|---|---|
| T1 | Chương Level 2 từ ADR-0035, 0036 và kết quả | 04/2027 | ⬜ |
| T2 | Chương đánh giá: nhãn độc lập, baseline | 05/2027 | ⬜ |
| T3 | Hoàn thiện, slide, nộp | M6 | ⬜ |

## Nhật ký

- 2026-12-11: đọc câu hỏi lần 2: hành vi đúng trong 3 đề xuất 20/20 (khớp nhất 12/20), «thêm» 5. Cần bộ câu hỏi mới để đo thật.
- 2026-12-11: đo việc đọc câu hỏi (W4): hành vi 14/20, sự kiện 15/25, sai 1; dự đoán sai (16/20, 75%). Tài liệu kiến trúc, lộ trình, FR17 cập nhật.
- 2026-12-11: chốt văn bản thứ ba cho Level 1: Nghị định 105/2017/NĐ-CP (B7); mở bộ «mâu thuẫn đã biết» (B8) làm phép đo độc lập.
- 2026-12-11: giao diện web làm lại cho dễ đọc (thanh điều hướng, kết quả bằng thẻ màu, «Vì sao» bằng câu đọc lại, nút dùng giá trị bình thường, trang «Cách đọc kết quả», thanh bước cho văn bản mới). Hướng dẫn cài cho người khác: `docs/huong-dan-cai-dat.md` (cách A: tự cài trên máy họ).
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
