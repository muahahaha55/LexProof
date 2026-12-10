# POST-HOC: cảnh báo «lần đầu dùng act ở khoản» (B3) trên các mutant

**Nhãn: post-hoc.** Cảnh báo này (`pipeline/acts.py`, B3) được thiết kế ngày 2026-12-10, **sau khi đã thấy** kết quả ở
[mutation-results.md](mutation-results.md) và nhắm đúng điểm mù M7 (đổi act của norm). Vì vậy đây **không phải tỉ lệ phát
hiện**. Tài liệu thí nghiệm gốc không sửa; tệp này chỉ thêm. Sinh bằng `python eval/mutation/posthoc_acts.py`.

**Cách đếm.** Điều người duyệt đã thấy = các norm của bản gốc cùng biến thể (B0/B1/B2) và nguồn của act trong bảng thuật ngữ
Luật 44. Một mutant được cảnh báo khi một norm của nó (a) dùng act không có trong bảng thuật ngữ (danh mục, như D49), hoặc
(b) dùng một act có sẵn ở một khoản mà không norm gốc hay nguồn nào trong bảng phủ cho act đó. Cảnh báo là việc cho người
duyệt nhìn, **không** phải finding của bộ kiểm và không đổi kết luận nhất quán. Cột «analyzeP bắt» lấy từ `results.csv`.

| Toán tử | n | analyzeP bắt (trước) | act ngoài danh mục | lần đầu dùng act ở khoản | cảnh báo B3 (một trong hai) | analyzeP hoặc cảnh báo B3 |
|---|---|---|---|---|---|---|
| base | 3 | 0 | 0 | 0 | 0 | 0 |
| M5 | 18 | 18 | 0 | 0 | 0 | 18 |
| M6a | 18 | 18 | 0 | 0 | 0 | 18 |
| M8b | 18 | 18 | 0 | 0 | 0 | 18 |
| M8c | 18 | 18 | 0 | 0 | 0 | 18 |
| M8e | 18 | 18 | 0 | 0 | 0 | 18 |
| M9b | 18 | 18 | 0 | 0 | 0 | 18 |
| M9c | 18 | 18 | 0 | 0 | 0 | 18 |
| M11a | 18 | 18 | 0 | 0 | 0 | 18 |
| M11b | 6 | 6 | 0 | 0 | 0 | 6 |
| M11c | 18 | 18 | 0 | 0 | 0 | 18 |
| M11d | 6 | 6 | 0 | 0 | 0 | 6 |
| M1 | 18 | 15 | 0 | 0 | 0 | 15 |
| M2 | 30 | 29 | 0 | 30 | 30 | 30 |
| M3 | 3 | 0 | 0 | 0 | 0 | 0 |
| M4 | 18 | 1 | 0 | 0 | 0 | 1 |
| M7a | 18 | 3 | 0 | 14 | 14 | 14 |
| M7b | 18 | 0 | 18 | 0 | 18 | 18 |
| M8a | 18 | 2 | 0 | 0 | 0 | 2 |
| M8d | 18 | 4 | 0 | 0 | 0 | 4 |
| M9a | 18 | 0 | 0 | 0 | 0 | 0 |
| M10a | 10 | 10 | 0 | 10 | 10 | 10 |
| M10b | 10 | 10 | 0 | 10 | 10 | 10 |
| C1 | 18 | 0 | 0 | 0 | 0 | 0 |
| C2 | 18 | 0 | 0 | 0 | 0 | 0 |
| C3 | 18 | 0 | 0 | 0 | 0 | 0 |

**Cách đọc.**

- M7b (đổi sang act mới): mọi mutant đều bị cảnh báo qua danh mục. Ở chế độ bảng thuật ngữ, `translate.check` vốn đã từ chối
  act không có trong bảng hay đề xuất, nên điểm mù này chỉ còn với bản mã hóa viết tay không qua bảng.
- M7a (đổi sang act có sẵn): bị cảnh báo khi khoản của norm không thuộc nguồn của act mới. Không bị cảnh báo khi khoản
  nêu nhiều hành vi cùng lúc (Điều 5 khoản 3: «Bán, cung cấp, khuyến mại»; Điều 5 khoản 9): đổi qua lại giữa chúng vẫn
  là điểm mù, chỉ người duyệt (và cạnh kéo theo, ADR-0029) chạm tới.
- Toán tử thêm norm (M2, M10): norm thêm mang khoản giả («(đột biến M2)», «(đột biến M10)») không có trong luật, nên bị cảnh báo; đây là cảnh báo đúng
  về một norm chưa ai duyệt, không phải báo động giả, nhưng cũng không phải phát hiện điểm mù mô hình hóa.
- Đối chứng lành (C1–C3) và các toán tử không đổi act hay khoản: 0 cảnh báo là điều kiện cần (không báo động giả).

Ví dụ:

- B0.M2.00: first M2new-1 act ban_ruou_bia ở (đột biến M2)
- B0.M2.01: first M2new-7 act dung_ruou_bia_lam_qua_khuyen_mai ở (đột biến M2)
- B0.M2.02: first M2new-8 act ban_ruou_bia_bang_may_tu_dong ở (đột biến M2)
- B0.M7a.00: first 5.3-ban act dung_ruou_bia_lam_qua_khuyen_mai ở Điều 5 khoản 3
- B0.M7a.02: first 19.1 act ban_ruou_bia_bang_may_tu_dong ở Điều 19 khoản 1
- B0.M7a.03: first 19.2 act khuyen_mai_ruou_bia ở Điều 19 khoản 2
- B0.M7b.00: catalog 5.3-ban act act_moi_5.3-ban ở Điều 5 khoản 3
- B0.M7b.01: catalog 5.9-i act act_moi_5.9-i ở Điều 5 khoản 9
- B0.M7b.02: catalog 5.9-ii act act_moi_5.9-ii ở Điều 5 khoản 9
- B0.M10a.00: first Z-per-19.1 act ban_ruou_bia ở (đột biến M10)
- B0.M10a.01: first Z-obl-19.1 act ban_ruou_bia ở (đột biến M10)
- B0.M10a.02: first Z-per-19.2 act ban_ruou_bia ở (đột biến M10)
- B0.M10b.00: first Z-per-19.1 act ban_ruou_bia ở (đột biến M10)
- B0.M10b.01: first Z-obl-19.1 act ban_ruou_bia ở (đột biến M10)
- B0.M10b.02: first Z-per-19.2 act ban_ruou_bia ở (đột biến M10)

**Trên bản mã hóa thật** (B3, cùng ngày): 0 cảnh báo trên mọi bản dịch đã duyệt của Luật 44, vì mỗi cặp (act, khoản) của
chúng đã nằm trong phiếu đã duyệt. Trước khi tính các cặp đã duyệt, chỉ dùng nguồn trong bảng thuật ngữ thì 24/77 norm của
`Law44` bị cảnh báo (act dùng lại ở điều khác, ví dụ `uong_ruou_bia` ở Điều 10): nguồn trong bảng không đủ để làm danh sách
«đã duyệt».
