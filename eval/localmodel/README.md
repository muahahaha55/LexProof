# W2: model mở chạy trên máy dịch 15 điều đã duyệt của Luật 44 (ADR-0039)

Ghi **trước lần chạy đầu** (2026-12-09).

## Câu hỏi

Một model mở chạy được trên máy này (RTX 4050 Laptop 6 GB, RAM 16 GB), **chưa fine-tune**, dịch điều luật thành norm tốt tới đâu so với
bản dịch mà người duyệt đã chấp nhận? Kết quả quyết định model mở có đáng làm cách dịch mặc định của hệ thống web không, và làm mốc
để so khi fine-tune sau này.

## Cách đo

- 15 điều đã vào `LexProof/Laws/` (5, 10, 12–21, 32–34). Câu lệnh giống hệt câu lệnh repo đưa cho LLM (chế độ bảng thuật ngữ, như các
  bản đã duyệt). Một câu trả lời mỗi điều, nhiệt độ 0, không chạy lại để chọn câu đẹp.
- Đáp án so sánh: bản dịch người duyệt đã chấp nhận (`eval/translate/*.json` có tên trong đầu module `Laws`). Đó là bản của Claude
  được Phong chấp nhận, **không** phải chân lý: «khác» có thể là model mở đọc khác nhưng vẫn đúng.
- Đo cho từng điều: JSON đọc được không; số phát hiện của `translate.check` (0 mới được dùng); số norm; số norm **giống** bản đã chấp
  nhận theo `compare` chặt và nới (cùng tính chất, hành vi, nguồn, điều kiện, ngoại lệ); thời gian.
- Tổng hợp: tỉ lệ điều qua `check`; tổng norm giống / tổng norm của bản đã chấp nhận (độ phủ) và / tổng norm model sinh (độ chính xác
  so với bản đã chấp nhận).

## Không kết luận được

- Không nói model đúng luật hay sai luật; chỉ nói giống hay khác bản đã duyệt.
- Câu lệnh có bảng thuật ngữ, mà bảng đã chứa các thuật ngữ lấy từ chính các điều này: model mở được lợi thế mà lần dịch đầu không có.
  So với Claude cũng phải chạy Claude với cùng câu lệnh hiện tại.
- Một lần chạy mỗi điều.

## Kết quả

`results.tsv` (mỗi lần chạy thêm dòng), câu trả lời thô ở `out/<model>/`.
