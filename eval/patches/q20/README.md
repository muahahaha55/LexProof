# Bản sửa Q20: Luật 44, Điều 12 và Điều 13 (2026-12-16)

**Đã áp 2026-12-16.** Bản sửa do AI soạn; Vũ Đức Phong chấp nhận đủ hai phiếu `docs/review/duyet-ban-dich-dieu-12-lan-2.md` (9/9 norm) và
`docs/review/duyet-ban-dich-dieu-13-lan-2.md` (11/11 norm). `Article12`, `Article13`, `Law44` đã promote lại; `Law44.norms` hiện là bản sau sửa.
`proof.lean` so với `Law44` **trước** khi áp (77 norm), nên chỉ chạy lại được trên commit `ca6145d`.

## Lỗi

1. **Thiếu dẫn chiếu.** Điều 13 viết: quảng cáo rượu từ 5,5 đến dưới 15 độ và bia từ 5,5 độ «phải tuân thủ quy định tại Điều 12». Bản mã
   hóa chỉ áp Điều 12 cho đồ uống dưới 5,5 độ và để câu dẫn chiếu ở `notEncoded`. Người duyệt trả lời Q20 (2026-12-13): các khoản của Điều 12
   có áp dụng ở đó. Vì vậy quảng cáo rượu vang 10 độ không có cảnh báo tác hại đang được trả lời «không quy định nào áp dụng».
2. **Một đại lượng ghi ở hai chỗ.** Điều 12 đọc độ cồn của bia từ mục «độ cồn của *rượu*» (`do_con_nguong_5_5`); Điều 13 đọc từ mục riêng
   của bia (`do_con_bia_nguong_5_5`). Hai mục độc lập, nên có thể khai cùng một loại bia vừa dưới vừa từ 5,5 độ.

## Cách sửa

- Điều 12 (9 norm): nội dung giữ nguyên, phạm vi thành «rượu dưới 5,5 độ, hoặc bia dưới 5,5 độ», mỗi loại đọc đúng mục của nó.
- Điều 13: thêm 9 norm `13.dan.12.x`, chép nội dung của norm 12.x với phạm vi của Điều 13, nguồn «Điều 13», có dẫn chiếu tới khoản của
  Điều 12. Tổng số norm 77 → 86.

## Kernel đã kiểm (`proof.lean`, chỉ ba tiên đề chuẩn; điều kiện S1–S4 của ADR-0034)

| | Định lý | Nội dung |
|---|---|---|
| S1 | `valid`, `no_conflict` | không phát hiện nào; không cặp norm nào xung đột ở bất kỳ tình huống nào |
| S2 | `trigger_before`, `trigger_after` | quảng cáo rượu 10 độ không có cảnh báo: trước không norm nào, sau là 13.dan.12.4 |
| S3 | `frame`, `changed_ids` | ngoài 18 id nêu trên, mọi norm cho kết quả như cũ ở mọi tình huống |
| S3 | `only_new` | chỗ mới bị cấm chỉ gồm rượu từ 5,5 đến dưới 15 độ, và bia trước đây bị khai «độ cồn của rượu» từ 5,5 độ |
| S4 | `not_weaker` | mọi lệnh cấm của Điều 12 cũ vẫn có một norm cấm ở cùng tình huống |

Chạy lại 70 ca của `eval/law44-cases` (Evaluated, không phải định lý): 69 ca không đổi, 1 ca về quảng cáo rượu 10 độ đổi từ «không norm nào» sang «cấm».

**Kernel không kiểm:** bản sửa có đúng luật hay không. `no_conflict` ở đây gần như có sẵn: hành vi quảng cáo chỉ có lệnh cấm, nên không thể có
xung đột (vùng mù). Chính vì vậy lỗi này không hiện ra qua kiểm nhất quán; nó được thấy khi đọc Nghị định 24/2020.

## Câu hỏi còn lại cho người duyệt

Bảng thuật ngữ có hai mục cùng nghĩa «quảng cáo trên phương tiện quảng cáo ngoài trời»: `phuong_tien_quang_cao_ngoai_troi` (Điều 12) và
`quang_cao_tren_phuong_tien_quang_cao_ngoai_troi` (Điều 13). Có nên gộp không? Bản này chưa gộp.

Phong chấp nhận bản «chưa gộp» (giả định A:13 của Điều 13) nhưng chưa trả lời riêng câu này.

Dựng lại (trên commit `ca6145d`): `python eval/patches/q20/build.py`, sau đó `lake env lean eval/patches/q20/proof.lean` (khoảng 2,5 phút).
