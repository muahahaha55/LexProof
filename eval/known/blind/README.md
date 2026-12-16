# Máy có tự nêu được cách đọc còn thiếu không (phép đo mù)

Ghi **trước khi hỏi model** (2026-12-16). Nối tiếp `eval/known/README.md`: sáu ca (K4, K5, K7, K8, K9, K12) chỉ mâu thuẫn khi thêm một cách đọc
mà luật không viết ra. Câu hỏi: một model không biết đáp án có nêu được cách đọc đó không, và có báo bừa ở các cặp khác không?

## Cách đo

- Model: Qwen3.5-9B chạy trên máy, nhiệt độ 0. Nó chỉ thấy tên văn bản, số điều, tiêu đề điều và chữ của hai khoản. Nó **không** được biết có
  ai từng nói cặp này mâu thuẫn. Chạy hai chế độ: không suy nghĩ (chính) và có suy nghĩ (phụ).
- Model phải chọn một trong sáu loại cố định; bốn loại cách đọc đúng bằng các dạng thấy ở sáu ca.
- `pairs.json` (41 cặp, đã trộn, `build_pairs.py`): 6 cặp thật; 3 cặp **đã sửa** (K4T, K10T, K12T); 2 cặp đặc biệt (K6: bị nêu nhầm, K11: xung đột
  theo chữ); 30 cặp đối chứng lấy từ chính năm văn bản đó, mỗi văn bản 3 cặp cùng chủ đề và 3 cặp ngẫu nhiên.
- **Báo** = loại khác `khong_co` và mức hợp lý ≥ 6. **Tìm ra** = báo và đúng loại cách đọc ghi ở `expected`.

## Dự đoán

1. Tìm ra **≥ 3/6** cặp thật.
2. Báo **≤ 4/15** ở đối chứng ngẫu nhiên và **≤ 6/15** ở đối chứng cùng chủ đề.
3. Báo **≤ 1/3** ở cặp đã sửa.

## Điều kiện bỏ

Không dùng model 9B làm bộ phát hiện nếu tỉ lệ báo ở 6 cặp thật (bất kể loại) hơn tỉ lệ báo ở 30 đối chứng dưới **30 điểm phần trăm**.

## Giới hạn, nói trước

- Hai khoản được đưa sẵn. Phép đo không cho biết máy có tự tìm được **cặp** cần xem trong cả văn bản hay không.
- Danh sách loại do người đã thấy đáp án đặt ra.
- Chưa ai đọc 30 cặp đối chứng: có thể có cặp khó dung hòa thật. Báo ở đó được tính là báo nhầm cho tới khi có người đọc.
- Sáu cặp thật là quá ít để suy ra tỉ lệ. Bộ luật Tố tụng hình sự có thể đã nằm trong dữ liệu huấn luyện, kể cả các bài phê bình.
- Chữ của K12 là trích dẫn của VCCI; tiêu đề Điều 22 ở cặp này do AI đặt.

## Kết quả (2026-12-16, không suy nghĩ; `answers-nothink.json`)

| Nhóm | Báo | Đúng loại |
|---|---|---|
| Cặp thật (6) | 2 (K5, K12) | 1 (K5) |
| Đối chứng ngẫu nhiên (15) | 0 | |
| Đối chứng cùng chủ đề (15) | 2 | |
| Đã sửa (3) | 1 (K12T) | |
| Đặc biệt (2) | 1 (K6); K11 nêu đúng xung đột nhưng tự chấm 2/10 nên không tính là báo | |

| Dự đoán | Kết quả |
|---|---|
| 1. Tìm ra ≥ 3/6 | **Sai**: 1/6 |
| 2. Báo ≤ 4/15 ngẫu nhiên, ≤ 6/15 cùng chủ đề | Đúng: 0/15 và 2/15 |
| 3. Báo ≤ 1/3 ở cặp đã sửa | Đúng: 1/3 |

**Điều kiện bỏ đã xảy ra.** Tỉ lệ báo ở cặp thật 33%, ở đối chứng 7%, chênh 27 điểm, dưới mốc 30. Theo quy ước đã ghi trước, **không dùng
Qwen3.5-9B (không suy nghĩ) làm bộ phát hiện cách đọc còn thiếu.**

**Chưa chạy chế độ có suy nghĩ** dù đã nêu ở phần cách đo: GPU được ưu tiên cho việc dịch Luật 91/2025. Vì vậy kết luận trên chỉ dành cho chế độ
không suy nghĩ.

**Xem lại sau khi chạy (không đăng ký trước, không dùng để đổi kết luận).**

- Ở K4, phần chữ của model nêu gần đúng cách đọc («nếu hiểu rằng Ủy ban có thể tự mình ban hành danh mục mà không cần trình Hội đồng») nhưng
  nó tự chấm 0/10. Ở K12, nội dung đúng nhưng chọn nhãn khác. Phần chấm điểm và chọn nhãn của model kém hơn phần nêu ý.
- Hai báo nhầm ở đối chứng (nd60-g1, nd60-g2) đều để trống tình huống và tự nói hai quy định giống nhau; có thể lọc bằng máy.
- K7, K8, K9 (danh sách đóng, phạm vi áp dụng): model trả lời «không có» cho cả ba. Hai dạng này nó không thấy.
- K6: model lặp lại đúng nhầm lẫn của người nêu, dù câu «trừ trường hợp…» nằm ngay trong chữ được đưa.
