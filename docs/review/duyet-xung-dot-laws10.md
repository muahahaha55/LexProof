# Phiếu duyệt: 35 cặp xung đột nháp trong mười luật (eval/laws10)

Phiếu này do tay lập. Không công cụ nào đọc nó, và nó không đưa gì vào thư viện `Laws`. Nó ghi lại quyết định của người duyệt để `eval/laws10/README.md` nêu đúng trạng thái.

**Bối cảnh.**
- Ngày 2026-12-12, model Qwen3.5-9B dịch 31 điều của mười luật, theo bảng thuật ngữ do AI soạn. Cả bảng thuật ngữ lẫn bản dịch đều **chưa duyệt**.
- Lean báo 35 cặp xung đột ở 5 luật.
- AI repo đã đối chiếu từng cặp với chữ luật và cho rằng **cả 35 đều do bản dịch sai, không phải luật mâu thuẫn**.
- Phiếu này hỏi anh có đồng ý không. Kết luận «không có mâu thuẫn thật» hiện chỉ là ý kiến của AI. Anh xác nhận thì nó mới thành kết luận của người đọc luật.

**Cách điền.** Ở mỗi hàng, đánh dấu **đúng một** ô bằng cách đổi `[ ]` thành `[x]`:
- **Lỗi bản dịch**: luật không mâu thuẫn; bản dịch hiểu sai.
- **Có thể mâu thuẫn thật**: hai quy định trong luật thật sự khó dung hòa ở tình huống đó. Ghi lý do.
- **Không chắc**: ghi điều anh cần biết thêm.

Chữ luật đầy đủ và tình huống phản ví dụ (cả hai quy định cùng áp dụng và trái nhau) nằm trong báo cáo nháp của từng luật. Có hai cách xem:
- trên web: `python pipeline/web.py`, mở `http://127.0.0.1:8765/docs`, chọn luật, rồi «Báo cáo»;
- trong repo: `eval/laws10/out/<luật>/run/<luật>-2026-12-12.md`.

Báo cáo dùng để lập phiếu (sha256, CRLF tính như LF):
- 09/2012/QH13 `e315d8f0c08fb1e60bea13a034f933ea90a37e35eff70d571f9018c0beae98ca`
- 73/2021/QH14 `4277b539ff5b18fda6647fa24b83bac0c53b77c18ccab00669c4243a4c84f1de`
- 13/2022/QH15 `0383906a75a9b2c6b42c02033514d89f08510947167ad4192e16ee6e8a27d2fd`
- 26/2023/QH15 `6869e60bd647485a704ab078bf426064b82a808c7848de2da7b28f29c949a796`
- 53/2024/QH15 `92955b1d19a47f51249ab8ef7cbfeb641e6df73a5ee13a20f9eceb06e2466743`

Người duyệt: Vũ Đức Phong
Ngày duyệt (YYYY-MM-DD): 2026-12-16

## A. Các nhóm cặp

| ID | Luật | Cặp | Chữ luật (rút gọn) | AI cho là | Quyết định | Lý do / ghi chú |
|---|---|---|---|---|---|---|
| C1 | 09/2012 | 12.1.a, 12.1.b, 12.1.c × 12.2.a, 12.2.b, 12.2.c (9 cặp) | 12.1: sân bay (khu cách ly), quán bar, karaoke, vũ trường, khách sạn, tàu thủy, tàu hỏa «được phép có nơi dành riêng cho người hút thuốc lá». 12.2: nơi đó «phải bảo đảm» phòng và thông khí tách biệt, dụng cụ chứa tàn, biển báo, thiết bị phòng cháy. | Điều kiện sai: quyền ở 12.1 được dịch không kèm điều kiện của 12.2, nên «được phép» đụng «phải bảo đảm» khi điều kiện chưa đủ. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C2 | 09/2012 | 12.2.a, 12.2.b, 12.2.c × 13.3 (3 cặp) | 13.3: người hút thuốc «bỏ tàn, mẩu thuốc lá đúng nơi quy định». | Gán nhầm hành vi: 13.3 được gắn vào hành vi «bố trí nơi dành riêng», trong khi bảng có hành vi riêng là bỏ tàn đúng nơi. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C3 | 73/2021 | 5.2 × 12.1.a, 12.1.b, 12.1.c (3 cặp) | 5.2 cấm nghiên cứu, sản xuất, vận chuyển, mua bán, xuất nhập khẩu… «trái phép» chất ma túy. 12.1: các hoạt động đó «được cơ quan quản lý nhà nước có thẩm quyền cho phép» là hợp pháp. | Điều kiện sai: «trái phép» và «được cho phép» là hai sự kiện độc lập, nên Lean dựng được tình huống có cả hai cùng đúng. Xem câu hỏi H1. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C4 | 73/2021 | 12.1.a, 12.1.b, 12.1.c × 12.2 (3 cặp) | 12.2: hoạt động hợp pháp «được kiểm soát chặt chẽ theo quy định của Luật này». | Sai loại quy định: 12.2 bị dịch thành cấm. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C5 | 73/2021 | 22.1.a, 22.1.b, 22.1.c, 22.1.d × 22.2 (4 cặp) | 22.1: xét nghiệm ma túy trong cơ thể «được thực hiện đối với» người bị phát hiện sử dụng trái phép, v.v. 22.2: người đứng đầu cơ sở cai nghiện, người có thẩm quyền xử phạt «tiến hành xét nghiệm». | Sai loại quy định: danh sách người phải xét nghiệm ở 22.1 bị dịch thành cấm xét nghiệm. | [x] Lỗi bản dịch<br>[] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C6 | 13/2022 | 5.1 × 10.1.a (1 cặp) | 5.1 cấm «hành vi bạo lực gia đình». 10.1.a: người có hành vi bạo lực có trách nhiệm «chấm dứt hành vi bạo lực gia đình». | Mất phủ định: «chấm dứt» bị dịch thành nghĩa vụ *thực hiện* hành vi bạo lực. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C7 | 26/2023 | 7.5 × 5.1.c, 5.2.c, 5.3.a, 19.1, 19.2, 19.3 (6 cặp) | 7.5 cấm «*không* thực hiện thủ tục cấp thẻ căn cước theo khoản 2 Điều 19». 19.2: công dân từ đủ 14 tuổi «phải thực hiện thủ tục cấp thẻ». | Mất phủ định: 7.5 bị dịch thành cấm *làm* thủ tục cấp thẻ. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C8 | 26/2023 | 7.1 × 29.5.a, 29.5.b, 29.6; 7.2 × 29.5.c (4 cặp) | 7.1 cấm cấp, thu hồi thẻ «trái quy định của pháp luật». 7.2 cấm giữ thẻ «trái quy định của pháp luật». 29.5, 29.6: thẩm quyền thu hồi, giữ thẻ trong các trường hợp luật nêu. | Điều kiện bị bỏ: 7.1 và 7.2 mất điều kiện «trái quy định», nên mọi việc thu hồi hay giữ thẻ đều thành bị cấm. | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C9 | 53/2024 | 3.11 × 36.1 (1 cặp) | 3.11 cấm «giả mạo là nạn nhân». 36.1: cơ quan, tổ chức, cá nhân có trách nhiệm «giữ bí mật» thông tin về nạn nhân. | Gán nhầm hành vi: nghĩa vụ giữ bí mật ở 36.1 bị gắn vào hành vi «giả mạo là nạn nhân». | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |
| C10 | 53/2024 | 3.12 × 36.2 (1 cặp) | 3.12 cấm «hành vi khác vi phạm quy định của Luật này». 36.2: Tòa án «xem xét, quyết định việc xét xử kín» theo yêu cầu của nạn nhân. | Gán nhầm hành vi: 3.12 bị gắn vào hành vi «xét xử kín». | [x] Lỗi bản dịch<br>[ ] Có thể mâu thuẫn thật<br>[ ] Không chắc | |

## B. Câu hỏi

**H1 (C3, 73/2021).** «Trái phép» ở Điều 5 khoản 2 có đúng nghĩa là «không được cơ quan quản lý nhà nước có thẩm quyền cho phép» theo Điều 12 khoản 1 không?

Nếu đúng, bảng thuật ngữ sẽ dùng một sự kiện duy nhất («được cho phép»), và «trái phép» là phủ định của nó; cặp C3 sẽ hết. Nếu không đúng, xin anh ghi «trái phép» còn gồm gì nữa, ví dụ được phép nhưng làm sai nội dung giấy phép.

[] Đúng, cùng một sự kiện<br>[x] Không, «trái phép» rộng hơn: gồm không có giấy phép, được phép nhưng làm sai nội dung được cấp phép, hoặc được phép nhưng vượt quá phạm vi được cấp phép.

**H2 (chung).** Ngoài 35 cặp, anh có thấy trong các điều đã chọn (`eval/laws10/laws.json`) chỗ nào hai quy định của cùng một luật khó dung hòa mà bản dịch bỏ sót không? Không bắt buộc. Nếu có, ghi điều, khoản và một câu vì sao.

Trả lời:

## C. Ngoài phiếu này

- Bảng thuật ngữ của mười luật (`data/glossary/<luật>.json`) chưa duyệt. Phiếu này **không** hỏi về chúng.
- Các bản dịch được Lean báo «nhất quán» cũng chưa ai đọc, nên «nhất quán» không có nghĩa là dịch đúng.
- Mười luật đã có trên web để dùng thử. Ở mỗi điều có nút «duyệt» từng norm, nhưng phiếu duyệt bảng 91/2025/QH15 và 105/2017/NĐ-CP vẫn đi trước.
