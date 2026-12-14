# Kiểm nhất quán bắt được lỗi dịch nào

Ghi **trước khi chạy** (2026-12-14). Ý tưởng A ở `docs/research.md` mục 6.2.

## Câu hỏi

Khi model dịch quy định, «Lean không thấy xung đột» bảo đảm được gì về bản dịch? Phép đo so bốn tín hiệu không cần đáp án với
đáp án là bản đã duyệt:

| Tín hiệu | Nguồn |
|---|---|
| C. Xung đột | Lean trên bản dịch gộp 15 điều của một lần chạy (`pipeline/run.py`) |
| N. Cảnh báo phủ định | `pipeline/polarity.py` |
| R. Phải sửa | bản trả lời đầu tiên (vòng 0) có phát hiện của `translate.check` |
| D. Hai lần trả lời khác nhau | chỉ lần 9, mẫu là lần 10 (đã đo, `eval/localmodel/README.md`) |

Thêm một phép đếm, không phải tín hiệu:

- **M. Vùng mù.** Hành vi mà mọi norm của nó (trong cả bản gộp) không có hai tính chất khắc nhau. Định lý
  `not_conflict_of_noClashAct` (`Verify/AnalyzeReport.lean`) chứng minh C không bao giờ báo gì ở đó, dù điều kiện sai thế nào.
  Lỗi nằm trong M là lỗi C không thể bắt.

## Dữ liệu và đáp án

- Bốn lần chạy dùng bảng thuật ngữ đóng trên 15 điều đã duyệt của Luật 44: lần 7, 8, 9, 11 (thư mục ở `eval/localmodel/out/`).
  Lần 1–6 không dùng bảng thuật ngữ nên hành vi không so được; lần 10 chỉ là mẫu cho D.
- Đơn vị: một hành vi của bản đã duyệt trong một điều, ở một lần chạy. **Sai** khi bản của model không quyết định giống bản đã duyệt
  ở mọi tình huống (`pipeline/semdiff.py`). Hành vi chỉ model dùng («thừa») được đếm riêng.
- Một tín hiệu **đánh dấu** đơn vị khi nó chỉ tới một norm của điều đó có cùng hành vi (C, N) hoặc tới cả điều (R).

## Dự đoán

1. C bắt được **≤ 15%** số đơn vị sai (trung bình bốn lần chạy). Trong các đơn vị C đánh dấu, **≥ 50%** là sai.
2. **≥ 70%** đơn vị sai nằm trong M.
3. N đánh dấu **≤ 3** đơn vị mỗi lần chạy (Luật 44 có ít câu «Không…»/«Chấm dứt…» đầu khoản), và **≥ 50%** trong số đó là sai.
4. Hợp của C, N, R bắt **< 40%** đơn vị sai.

## Giới hạn, nói trước

- Đáp án do một người duyệt (Phong), người đó đã xem bản nháp AI. Bản duyệt sai thì phép đo sai theo.
- Bốn lần chạy dùng cùng model và gần cùng câu lệnh: chúng không độc lập; không tính khoảng tin cậy như thể độc lập.
- Một văn bản, 15 điều. Kết quả không nói gì về văn bản khác.
- `semdiff` xét cả tình huống mà ràng buộc giữa các sự kiện loại bỏ, nên có thể đếm «sai» ở tình huống không xảy ra được.
- N đã được thử trên mười luật trước khi ghi dự đoán (5 cảnh báo, cả 5 đúng là mất phủ định khi đọc lại); Luật 44 chưa.

## Điều kiện bỏ ý tưởng

Bỏ ý tưởng A nếu C bắt dưới 10% đơn vị sai **và** M không giải thích được phần lớn số còn lại (dưới 50% đơn vị sai nằm trong M):
khi đó con số không cho bài học nào ngoài «kiểm nhất quán yếu».

Chạy: `python eval/detect/run.py` (Lean, vài phút mỗi lần chạy).
