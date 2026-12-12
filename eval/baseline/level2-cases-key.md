# Đáp án của AI cho phiếu Level 2 đợt 1 — KHÔNG GỬI CHO NGƯỜI GÁN NHÃN

Bản nháp do AI lập (2026-11-30). Dùng để so với nhãn của người gán nhãn độc lập sau khi họ nộp, giống `../../eval/law44-cases/key.md`. Mỗi dòng ghi:
câu trả lời AI đọc từ chữ văn bản, và **công cụ hiện nói gì** (định lý nào), để đo công cụ chứ không phải để chấm người.

| Mã | AI đọc | Công cụ hiện nói | Câu hỏi treo |
|---|---|---|---|
| L2-01 | cấm (Luật 44 Điều 5 khoản 11 vế đầu); Nghị quyết 66.18 chưa có hiệu lực | quy định có hiệu lực với mọi cách đọc (`c24_outside`) | — |
| L2-02 | tùy cách hiểu / có điều kiện: Nghị quyết 66.18 Phụ lục I.2 tiểu mục 3.2 B.I «không thực hiện» quy định đó; có hiệu lực với luật chỉ qua trao quyền của Nghị quyết 206 Điều 4 khoản 2, kèm điều kiện thủ tục | bảng 3 × 3 (`c24_table`): không quyết, phụ thuộc cách đọc và nhãn | Q11, Q15 |
| L2-03 | cấm (Nghị quyết 66.18 hết hiệu lực sau 28/02/2027) | có hiệu lực với mọi cách đọc (`c24_outside`) | Q12 (văn bản thay thế) |
| L2-04 | như L2-02 nhưng cho Điều 15 khoản 1 điểm d (mục B.II) | `sunset_back` (dưới `asStated`); chưa có bảng cách đọc riêng cho Điều 15 | đọc mục B.II |
| L2-05 | không biết: Nghị quyết 66.18 tạm ngừng Nghị định 98/2020 Điều 6 khoản 5, Điều 25, Điều 26, không nhắc Điều 6 khoản 3 (phạt chung ngành nghề có điều kiện) | không mã hóa chế tài (bản đồ chế tài là ứng viên, `docs/corpus.md#corpus-level2` mục 6) | Q13 |
| L2-06 | cấm: Luật 44 Điều 12 khoản 3 điểm c; «trường hợp khác theo quy định của Chính phủ» chưa có văn bản (Nghị định 24/2020 có hiệu lực từ 24/02/2020) | chỗ giao L44.12.3.c treo trong kho ngày đó (`timeline_eq`); Luật 44 một mình: thiếu dữ liệu (`law44_alone_open`) | — |
| L2-07 | được phép (ngoại lệ): Nghị định 24/2020 Điều 5 khoản 1 | ca F1 của `Level2Fill` (bản nháp): không norm nào áp dụng | Q19 |
| L2-08 | cấm | ca F1b: bị cấm (Điều 12 khoản 3 điểm c nhánh ii) | Q19 |
| L2-09 | cấm: Nghị định 24/2020 Điều 5 khoản 2 điểm b (dưới 100 m tới trường đại học), quảng cáo đặt sau ngày nghị định có hiệu lực | ca F2: bị cấm (Điều 12 khoản 3 điểm d) | — |
| L2-10 | cấm: Luật 44 Điều 12 khoản 4, Nghị định 24/2020 Điều 5 khoản 3 điểm c (tối thiểu 10%) | ca F3: bị cấm (Điều 12 khoản 4) | gộp điểm b–đ |
| L2-11 | cấm: Luật 44 Điều 13 câu dẫn «phải tuân thủ quy định tại Điều 12» kéo Điều 12 khoản 3 điểm c (18–21 giờ) sang rượu 5,5–15 độ | **khác**: `Law44` cho Điều 12 chỉ áp dụng dưới 5,5 độ, nên không norm nào áp dụng — ứng viên sửa bản mã hóa | Q20 |
| L2-12 | không điều chỉnh / được phép tạm: Nghị định 24/2020 Điều 6 khoản 4 cho người bán đã hoạt động thời hạn đến 30/6/2020 | khoản 4 không mã hóa (`Level2Fill`): công cụ không trả lời đúng ngày này | — |
| L2-13 | bị phạt; có hai chỗ: Nghị định 90/2026 Điều 35 khoản 2 điểm a (mua, bán: 10–15 triệu) và Nghị định 98/2020 Điều 30 khoản 2 điểm b bản 17/2022 (sản xuất, mua bán: 3–5 triệu) | không mã hóa chế tài; ứng viên chồng chế tài (`docs/corpus.md#corpus-level2` mục 6) | — |
| L2-14 | như L2-02: Luật 44 Điều 5 khoản 11 với Nghị quyết 66.18 B.I; quyết theo Nghị quyết 206 nếu trao quyền phủ tới đó | `standing_table`: `authorized` (kèm 4 điều kiện) / `unauthorized` / `unlabelled` theo nhãn | Q11, Q15 |
