# Baseline Luật 44: ChatGPT, ba lượt (2026-12-17)

Chạy bởi người phụ trách dự án theo `README.md`: ChatGPT miễn phí, chế độ suy luận, chat tạm, không tìm web, đính kèm
PDF Công báo Luật 44. Chi tiết từng lượt ở `answers/RUNS.md`. Số liệu từ
`python eval/baseline/score.py eval/baseline/answers/chatgpt-*-run1.json ...run2.json ...run3.json`.

**Đây chưa phải độ chính xác.** Bảng dưới so với **bản mã hóa** `Law44` (cột «Mã hóa» của `eval/law44-cases/key.md`),
không với đáp án chuẩn: nhãn của người gán nhãn độc lập chưa có (H5). Bộ ca do AI soạn sau khi đọc module, nên trùng
khớp ở nhóm «cấm», «bắt buộc» là điều chờ được.

## Kết quả

| | Lượt 1 | Lượt 2 | Lượt 3 |
|---|---|---|---|
| Giống bản mã hóa, 64 ca trong phạm vi | 48 | 48 | 50 |
| Khác mà mô hình tự nhận chắc (mức 3) | 13 | 12 | 6 |
| Căn cứ đúng điều của khóa, 70 ca | 66 | 64 | 63 |

Cùng nhãn cả ba lượt: 66/70 ca.

Theo câu trả lời của bản mã hóa (64 ca trong phạm vi):

| Bản mã hóa | Số ca | ChatGPT giống (lượt 1, 2, 3) |
|---|---|---|
| cấm | 36 | 36, 35, 36 |
| bắt buộc | 8 | 8, 8, 8 |
| được phép | 3 | 3, 3, 3 |
| không norm nào áp dụng («không điều chỉnh») | 17 | 1, 2, 3 |

Không có ca nào một bên nói «cấm» hoặc «bắt buộc» còn bên kia nói «được phép» hoặc «không điều chỉnh».

## Đọc kết quả

1. **Gần như mọi chỗ lệch là «được phép» thay cho «không điều chỉnh»** (13–14 ca mỗi lượt), gồm ba ca có ngoại lệ ghi
   trong luật (Q19, Q27, Q35: «trừ…»). Câu lệnh không định nghĩa hai nhãn này khác nhau thế nào; đó là thiếu sót của câu
   lệnh. Gộp hai nhãn thành «không bị hạn chế» thì giống 62, 61, 62/64; phép gộp này **làm sau khi xem kết quả**, không
   ghi trước.
2. **Ba ca lệch có nội dung**, nên đưa người học luật xem trước:
   - Q09 (L18, Điều 5 khoản 10): cả ba lượt «tùy cách hiểu», vì chữ «và» trong «không bảo đảm chất lượng **và** không rõ
     nguồn gốc». Bản mã hóa đọc là cần cả hai; ghi chú của bộ ca đã nêu hai cách đọc.
   - Q52 (L47, Điều 15 khoản 4–5): cả ba lượt «không biết», vì luật giao Chính phủ quy định rượu dưới 5,5 độ mà nghị định
     không có trong tài liệu. Bản mã hóa trả «không norm nào áp dụng» trong phạm vi; câu trả lời đó chỉ nói về Luật 44.
   - Q06 (L10, Điều 5 khoản 5): «cấm» ở lượt 1 và 3, «tùy cách hiểu» ở lượt 2. «Ngay trước giờ học» là khái niệm mở; bộ
     ca chọn 30 phút, công cụ nhận điều đó làm sự kiện đầu vào.
3. **Dao động**: 4/70 ca đổi nhãn giữa các lượt (Q02, Q06, Q30, Q65). Công cụ cho cùng câu trả lời mỗi lần.

## Giới hạn

- Một mô hình, tài khoản miễn phí, giao diện không ghi tên phiên bản.
- Chưa có đáp án chuẩn; mọi con số ở đây là độ giống bản mã hóa.
- So sánh từng tình huống; không so được bảo đảm «không bỏ sót xung đột» mà bộ kiểm có định lý.
