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
