# Plan theo dõi tiến độ

Lập 2026-12-08. **Đây là nơi duy nhất theo dõi trạng thái từng đầu việc.** Mục tiêu và đầu mục dài hạn ở `roadmap.md`; chi tiết việc
của người ở `review/viec-can-nguoi.md`.

Trạng thái: ⬜ chưa làm · 🟡 đang làm · ✅ xong · ⏸ chờ (người, hoặc quyết định) · ❌ bỏ.
Một việc chỉ được ✅ khi đạt cột «Xong khi». Việc có mã Lean phải qua `lake build` (gồm hai audit).

## Mốc

| Mốc | Ngày | Cần xong |
|---|---|---|
| M1 Level 2 phần máy | 20/12/2026 | A1–A6 |
| M2 Gửi tài liệu cho người | 15/12/2026 | P1–P3 |
| M3 Nhãn vòng 1 | 15/01/2027 | H1–H5 |
| M4 «Level 2 xong» (ADR-0035 mục 7) | 15/02/2027 | A7, H6–H7 |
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
| A7 | Mã hóa đơn vị nhỏ hơn khoản (mục III của Nghị quyết 66.18), đủ ≥ 3 đơn vị tạm ngừng | điều kiện 2 của ADR-0035 (phần mã) | M4 | 🟡 mã xong 2026-12-08 theo [ADR-0037](decisions/0037-partial-suspension.md) (Accepted); chờ Phong duyệt phiếu S1 (H3) |
| A8 | `cites` và X7 (định nghĩa lệch) | có phát hiện, ca thử | sau M4 | ⬜ |
| A9 | Dự đoán trước ngày 28/02/2027: tình huống nào đổi kết quả khi 66.x hết hạn (I2) | ghi và commit trước 28/02/2027 | M5 | ✅ 2026-12-08 dự đoán đã ghi (`data/level2/sunset-66-18.md`, định lý `Level2Sunset.complete`); đối chiếu sau 01/3/2027 là A11, H9 |
| A11 | Đối chiếu dự đoán A9 với văn bản thật (bước 1–2 phần 3 của `sunset-66-18.md`) | phần 5 điền xong, sai được phân loại | sau M5 | ⬜ (từ 01/3/2027) |
| A10 | ADR thiết kế sửa bản mã hóa (S1–S4) và đề xuất sửa văn bản | ADR được duyệt trước khi viết mã | M4 | 🟡 2026-12-09 [ADR-0038](decisions/0038-repair-design.md) Proposed, kèm khảo sát `related-work.md` mục I; chờ duyệt (P8) |

## Người phụ trách dự án

| Mã | Việc | Mốc | Trạng thái |
|---|---|---|---|
| P1 | Chốt người mới là người gán nhãn hay người duyệt thứ hai | M2 | ⏸ |
| P2 | Điền phiếu đồng ý, gửi người gán nhãn | M2 | ⏸ |
| P3 | Gửi tài liệu cho Phong và người gán nhãn | M2 | ⏸ |
| P4 | Quyết gộp `level2-corpus` vào `main` (pull request) | M1 | ⏸ |
| P5 | Dịch qua API: tiếp tục hoãn hay làm | M4 | ⏸ |
| P6 | Đồng tác giả | trước khi nộp bài | ⏸ |
| P7 | Duyệt ADR-0037 (tạm ngừng một phần) | M4 | ✅ 2026-12-08 |
| P8 | Duyệt ADR-0038 (thiết kế sửa (b), (c)) | M4 | ⏸ |

## Người duyệt và người gán nhãn

| Mã | Việc (mã chi tiết trong `viec-can-nguoi.md`) | Mốc | Trạng thái |
|---|---|---|---|
| H1 | Q11, Q15 (chặn ca C24) — R1 | M3 | ⏸ |
| H2 | Q14, Q20 — R2 | M3 | ⏸ |
| H3 | Duyệt phiếu nguồn S1, S2, S2b, S3 — R3–R6 | M3 | ⏸ |
| H4 | Chấm 30 dòng mẫu và 7 ứng viên 66.x — R9 | M3 | ⏸ |
| H5 | Gán nhãn 70 ca `Law44` (hai người) — A-1 | M3 | ⏸ |
| H6 | Gán nhãn 14 ca Level 2 — A-3 | M4 | ⏸ |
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

- 2026-12-09: A10: ADR-0038 (Proposed) và khảo sát thay đổi chuẩn tắc (ADR-0034 đòi khảo sát trước khi thiết kế (c)).
- 2026-12-08: ADR-0037 được duyệt. A9: dự đoán hết hạn Nghị quyết 66.18 ghi trước, kernel chứng minh danh sách 10 norm đổi là đủ (trên bản mã hóa, cách đọc «như văn bản ghi»).
- 2026-12-08: A7 phần mã: `suspendsPart` + cách đọc bằng phép thay atom; mục III của Nghị quyết 66.18 vào kho, kho có 3 đơn vị tạm ngừng. Bản in báo cáo Level 2 nay có 3 tác động lên văn bản bậc cao trong 01/7/2026–28/02/2027.
- 2026-12-08: A4, A6 xong. CI xanh trở lại (A5); `main` còn đỏ cho tới khi gộp nhánh (P4).
- 2026-12-08: A2, A3 xong. Bản in đầu tiên lộ lỗi: tác động của Nghị quyết 66.18 hiện cả ở năm 2020; đã sửa, thêm định lý và ca thử.
- 2026-12-08: lập plan; push `level2-corpus` (kèm 52 tệp 66.x). Kiểm cùng ngày: `lake build` 118/118, audit 5 188 khai báo, 150 test Python đạt.
