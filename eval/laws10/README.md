# Mười luật: phân tích nháp (2026-12-12)

**Đây là bản nháp, không phải kết luận về luật.**
- Bảng thuật ngữ (`data/glossary/<luật>.json`) do AI soạn, trạng thái `proposed`, chưa ai duyệt.
- Bản dịch các điều do Qwen3.5-9B chạy trên máy làm, chưa ai duyệt.
- Phân loại 35 cặp xung đột: người duyệt (Vũ Đức Phong, 2026-12-16) xác nhận cả 35 là lỗi bản dịch, không phải luật mâu thuẫn.
- Kết quả là của đường nháp `pipeline/run.py` («Evaluated»), không phải định lý do kernel Lean chứng minh, và không đi vào `Laws`.

«Nhất quán» chỉ nói về các norm đã dịch của các điều đã chọn. «Xung đột» chỉ là ứng viên, và mọi ứng viên dưới đây đã được đối chiếu với văn bản.

**Cách chạy.** Công thức W2 lần 11 (`eval/localmodel/README.md`):
- bước 1 gán nhãn từng đơn vị;
- bước 2 dịch theo bảng thuật ngữ đóng, có `--cover`, quy tắc v4, 2 ví dụ Luật 44 và 2 vòng sửa.

Chọn điều: điều «hành vi bị nghiêm cấm» cùng vài điều quyền, nghĩa vụ hay điều kiện của mỗi luật, xem `laws.json`.

Lệnh chạy: `python eval/laws10/run.py`. Chỉ chạy lại Lean: `--lean-only`. Kết quả nằm trong `out/<luật>/`:
- `articleN.labels.json`: nhãn của bước 1;
- `articleN.json`: bản dịch;
- `articleN.compiled.json`;
- `log.tsv`;
- `run/<luật>-2026-12-12.md`: báo cáo nháp, có phản ví dụ.

Nguồn văn bản là PDF Công báo, mã băm ghi trong `data/README.md`.

**Xem trên web.** Chạy `python eval/laws10/to_web.py` (thêm `--force` để nạp lại thư mục do chính script này tạo), rồi `python pipeline/web.py`. Mở `http://127.0.0.1:8765/docs` và chọn một luật để xem từng điều, bản dịch và báo cáo Lean. Script dựng lại `eval/web/<luật>/` (git bỏ qua thư mục này) từ `data/` và `out/`, rồi chạy lại `check` và Lean.

**Duyệt.** Phiếu cho người duyệt: `docs/review/duyet-xung-dot-laws10.md`. Ở đó người duyệt xác nhận hoặc bác phân loại 35 cặp dưới đây.

## Kết quả

32 điều được chọn. 31 điều dịch xong và qua `translate.check`, cho 310 norm.

60/2024 Điều 11 không có bản dịch: bước 2 chạy quá 60 phút mà không trả lời (model lặp), nên bị dừng tay. Trong lúc đó máy còn chạy một tiến trình huấn luyện khác. Điều này được tính là chưa mã hóa, không phải là đạt.

| Luật | Điều | Norm | Kết quả nháp | Cặp xung đột / cặp cùng act đã kiểm |
|---|---|---|---|---|
| 09/2012/QH13 Phòng, chống tác hại của thuốc lá | 9, 11, 12, 13, 25 | 33 | xung đột | 12 / 91 |
| 73/2021/QH14 Phòng, chống ma túy | 5, 12, 22, 24 | 28 | xung đột | 10 / 20 |
| 13/2022/QH15 Phòng, chống bạo lực gia đình | 5, 9, 10, 21 | 23 | xung đột | 1 / 6 |
| 19/2023/QH15 Bảo vệ quyền lợi người tiêu dùng | 4, 5, 10, 18 | 47 | nhất quán trên phần đã mã hóa | 0 / 32 |
| 20/2023/QH15 Giao dịch điện tử | 6, 25, 36 | 13 | nhất quán trên phần đã mã hóa | 0 / 2 |
| 26/2023/QH15 Căn cước | 5, 7, 19, 29 | 33 | xung đột | 10 / 37 |
| 36/2024/QH15 Trật tự, an toàn giao thông đường bộ | 9, 30 | 96 | nhất quán trên phần đã mã hóa | 0 / 2024 |
| 53/2024/QH15 Phòng, chống mua bán người | 3, 36 | 14 | xung đột | 2 / 2 |
| 55/2024/QH15 Phòng cháy, chữa cháy và cứu nạn, cứu hộ | 14, 20 | 19 | nhất quán trên phần đã mã hóa | 0 / 4 |
| 60/2024/QH15 Dữ liệu | 10 (11 không dịch được) | 4 | nhất quán, **rỗng** | 0 / 0 |

Ở 60/2024, không có cặp nào cùng act, nên kết quả «nhất quán» không nói gì. Ở 20/2023 và 55/2024 cũng gần như vậy, vì chỉ có 2 và 4 cặp được kiểm.

## Đối chiếu 35 cặp xung đột với văn bản

Cả 35 cặp đều do bản dịch, không cặp nào là mâu thuẫn của luật. Chia theo kiểu lỗi:

| Kiểu lỗi | Cặp | Ví dụ |
|---|---|---|
| Điều kiện sai hoặc bị bỏ | 16 | Ở 09/2012 Điều 12, khoản 1 cho phép bố trí nơi dành riêng; các điều kiện của khoản 2 bị tách thành từng điểm, không gắn vào quyền (9 cặp). Ở 73/2021, «trái phép» (5.2) và «được cơ quan có thẩm quyền cho phép» (12.1) là hai atom độc lập, nên Lean dựng được tình huống vừa được phép vừa trái phép (3 cặp). Ở 26/2023, Điều 7 khoản 1 và 2 mất điều kiện «trái quy định của pháp luật», nên đụng nghĩa vụ thu hồi, giữ thẻ ở Điều 29 (4 cặp). |
| Sai loại quy định | 7 | Ở 73/2021, «được kiểm soát chặt chẽ» (12.2) bị dịch thành cấm (3 cặp). Danh sách người phải xét nghiệm (22.1) cũng bị dịch thành cấm, nên đụng 22.2 (4 cặp). |
| Mất phủ định | 7 | Ở 26/2023, «*Không* thực hiện thủ tục cấp thẻ» (7.5, bị cấm) bị dịch thành cấm làm thủ tục, nên đụng 5.1.c, 5.2.c, 5.3.a, 19.1, 19.2 và 19.3 (6 cặp). Ở 13/2022, «chấm dứt hành vi bạo lực» (10.1.a) bị dịch thành nghĩa vụ *thực hiện* hành vi bạo lực, nên đụng 5.1 (1 cặp). |
| Gán nhầm act | 5 | Ở 09/2012, «bỏ tàn thuốc đúng nơi» (13.3) bị gắn vào act bố trí nơi dành riêng (3 cặp). Ở 53/2024, nghĩa vụ giữ bí mật (36.1) bị gắn vào act «giả mạo là nạn nhân», còn «hành vi khác vi phạm Luật này» (3.12) bị gắn vào act «xét xử kín» (2 cặp). |

**Điều rút ra.**
- Kết quả khớp W2 lần 11: model 9B chọn khá đúng loại quy định nhưng yếu ở điều kiện.
- Kiểu lỗi mới là mất phủ định («không thực hiện», «chấm dứt»). Bộ kiểm cấu trúc không bắt được lỗi này. Lean bắt được nó dưới dạng xung đột, nhưng chỉ người đọc luật mới biết đó là lỗi bản dịch.
- Lỗi «trái phép» / «được cho phép» ở 73/2021 cho thấy bảng thuật ngữ cần một ràng buộc giữa hai atom, hoặc một atom duy nhất. Đó là việc của người duyệt bảng.
- Không cặp nào đáng chuyển cho người học luật như một mâu thuẫn thật. Mỗi cặp là một trường hợp kiểm thử tốt cho bước sửa bản dịch (ADR-0034 (b)).

Không đo độ khớp với luật, vì không có đáp án do người viết cho các điều này. Các điều «nhất quán» có thể vẫn dịch sai.
