# Loạt nghị quyết 66.x của Chính phủ (theo Nghị quyết 206/2025/QH15): kiểm tra hàng loạt, đợt 1

**Bản nháp do AI lập (2026-12-01), chưa ai duyệt.** Mọi mục ở mục 3 là **ứng viên**: AI đọc chữ văn bản và so với Nghị quyết
206/2025/QH15; không mục nào là kết luận pháp lý, công cụ không nói văn bản nào trái luật.

## 1. Thu thập

- Danh sách: trang «Nghị quyết của Chính phủ» của Cổng TTĐT Chính phủ (`vanban.chinhphu.vn`, `classid=509`, đọc hết 34 trang, 1 669
  văn bản) và trang «Văn bản loại Nghị quyết» của Công báo (40 trang). Lọc theo số hiệu `66.N/NĂM/NQ-CP`.
- Kết quả: **26 số hiệu** 66.1/2025 đến 66.26/2026. Công báo có 25 (thiếu **66.21/2026**); Cổng TTĐT có 23 (thiếu 66.3, 66.9, 66.11).
  Bản trên Cổng TTĐT đều là **ảnh quét**; dùng bản Công báo (PDF và Word).
- Đã tải 52 tệp (55 MB) của 25 nghị quyết, lưu ở `data/raw/nq66/` (2026-12-08); SHA-256 ở mục 5. Công cụ: `eval/nq66/`.
- **Hai nghị quyết không trích chữ được tin cậy: 66.23 và 66.24.** Bản Công báo là ảnh có một lớp chữ **không đủ**: lớp chữ của 66.23
  Điều 3 khoản 2 đọc ra «Trường hợp Luật sửa đổi, bổ sung một số điều của Luật Ngân hàng nhằm tháo gỡ vướng mắc …./.» (câu điều kiện
  cụt), cả bản PDF lẫn bản Word đều thế. Xem ảnh trang 7–8 bản ký số thì khoản 2 đầy đủ, nêu rõ các văn bản mà khi có hiệu lực trước
  01/3/2027 thì điều khoản tương ứng chấm dứt. Đây là một **ứng viên giả** bị loại nhờ xem ảnh, và là bằng chứng rằng «hai bản chính
  thức trùng nhau» không đủ khi cả hai cùng sinh từ một lớp chữ hỏng. Hai nghị quyết này bị loại khỏi mọi kiểm tra tự động dưới đây.

## 2. Kiểm tra gì

Nghị quyết 206/2025/QH15 cho Chính phủ ban hành các nghị quyết này với điều kiện có chữ, kiểm được trên chữ:

- **K1** (Điều 4 khoản 2 điểm d): nghị quyết «phải xác định rõ thời điểm hết hiệu lực thi hành nhưng phải trước ngày 01 tháng 3 năm 2027».
- **K2** (Điều 7 khoản 2): khi luật, nghị quyết của Quốc hội liên quan được sửa đổi, bổ sung hay ban hành mới có hiệu lực, «các quy định
  tương ứng trong nghị quyết của Chính phủ … chấm dứt hiệu lực».
- **K3** (Điều 1 khoản 2): không điều chỉnh nội dung về quyền con người, quyền và nghĩa vụ cơ bản của công dân phải do luật định, hạn chế
  quyền, tội phạm và hình phạt, tố tụng tư pháp, nguyên tắc cơ bản về tổ chức bộ máy. **Không kiểm được bằng máy**: mục 4 là phiếu chấm
  mẫu cho người.

K1, K2 kiểm bằng cách trích điều «Hiệu lực thi hành» của từng nghị quyết. Mỗi câu ứng viên dưới đây có trong **cả** bản PDF lẫn bản Word
của Công báo (đã so, bỏ khoảng trắng), và lớp chữ của các tệp này đầy đủ (khác 66.23, 66.24).

## 3. Ứng viên (23 nghị quyết kiểm được)

| # | Nghị quyết | Chữ (nguyên văn, trích) | Đơn vị | So với | Vì sao là ứng viên |
|---|---|---|---|---|---|
| U1 | 66.26/2026 | «Nghị quyết này có hiệu lực thi hành kể từ ngày ký ban hành và hết hiệu lực kể từ ngày Nghị quyết số 206/2025/QH15 … chấm dứt hiệu lực.» | Điều 5 khoản 1 | K1 | không ghi ngày hết hiệu lực; gắn vào ngày hết hiệu lực của Nghị quyết 206. Hiện cùng kết quả (28/02/2027), khác nhau nếu Nghị quyết 206 được gia hạn |
| U2 | 66.25/2026 | «… đến hết ngày 28 tháng 02 năm 2027. Trường hợp Nghị quyết số 206/2025/QH15 … được gia hạn kéo dài thời gian thì thực hiện theo thời hạn được gia hạn của Nghị quyết số 206/2025/QH15.» | Điều 6 khoản 1 | K1 | có thể kéo dài quá 01/3/2027; K1 đòi «trước ngày 01 tháng 3 năm 2027» (trừ khi chính K1 được sửa cùng lúc gia hạn) |
| U3 | 66.8/2025 | «b) Trường hợp có quy định mới tại Luật, Nghị quyết của Quốc hội … được ban hành sau thời điểm Nghị quyết này có hiệu lực **và có nội dung thuận lợi hơn**, bảo đảm quyền, lợi ích hợp pháp … ở mức cao hơn … thì thực hiện theo quy định mới» | Điều 4 khoản 2 điểm b | K2 | K2 cho quy định tương ứng chấm dứt khi có luật mới; ở đây luật mới chỉ thắng khi «thuận lợi hơn». Luật mới không thuận lợi hơn: hai văn bản cho hai kết quả (dạng X4) |
| U4 | 66.6/2025 | «… trong trường hợp **Luật Dầu khí** được sửa đổi, bổ sung và có hiệu lực thi hành trước ngày 28 tháng 02 năm 2027 thì áp dụng đến thời điểm có hiệu lực thi hành của Luật Dầu khí được sửa đổi, bổ sung.» | Điều 5 | K2 | chỉ nêu Luật Dầu khí; K2 nói mọi luật, nghị quyết liên quan. Cũng bỏ ngỏ trường hợp luật có hiệu lực đúng ngày 28/02/2027 |
| U5 | 66.15/2026 | «… có hiệu lực thi hành sau ngày Nghị quyết này được thông qua và **trước ngày 28 tháng 02 năm 2027** thì các quy định tương ứng … chấm dứt hiệu lực.» | Điều 3 khoản 2 | K2 | các nghị quyết khác viết «trước ngày 01 tháng 3 năm 2027»; luật có hiệu lực đúng ngày 28/02/2027 rơi vào khoảng hở (nhỏ) |
| U6 | 66.3/2025; 66.22/2026 | 66.3: «… kể từ ngày ký ban hành **đến ngày** 28 tháng 02 năm 2027.»; 66.22: «… từ ngày 15 tháng 8 năm 2026 **đến ngày** 28 tháng 02 năm 2027.» | Điều 5 khoản 1; Điều 10 khoản 1 | K1 | các nghị quyết khác viết «đến hết ngày»; «đến ngày» có thể đọc là không gồm ngày 28/02/2027 (nhập nhằng, mức thấp) |
| U7 | 66.12/2026 | «Trong thời gian Nghị quyết này có hiệu lực, nội dung quy định tại Điều 20, điểm đ khoản 1 Điều 23 Luật Dân quân tự vệ số 48/2019/QH14 … khác với quy định tại Nghị quyết này thì thực hiện theo Nghị quyết này.» | Điều 8 khoản 2 | K3 | nghị quyết về tổ chức Ban Chỉ huy quân sự cấp xã; K3 loại trừ «nguyên tắc cơ bản về tổ chức bộ máy». Cần người đọc hai điều đó của Luật Dân quân tự vệ |
| — | 66.13/2026; 66.2/2025 | «… cho đến khi có văn bản thay thế Luật An toàn thực phẩm … nhưng không quá ngày 28 tháng 02 năm 2027»; «… cho đến khi Luật Quy hoạch (sửa đổi) có hiệu lực nhưng không quá ngày 28 tháng 02 năm 2027» | Điều 14 khoản 1; Điều 6 khoản 1 | K1, K2 | **không phải ứng viên**: ví dụ đối chứng (đúng K1, nêu rõ chấm dứt sớm) |

Các nghị quyết còn lại (66.1, 66.4, 66.5, 66.7, 66.9, 66.10, 66.11, 66.14, 66.16, 66.17, 66.18, 66.19, 66.20) có điều hiệu lực ghi ngày
kết thúc không muộn hơn 28/02/2027 (66.5: 31/12/2025) và có câu chấm dứt khi luật mới có hiệu lực theo cách gần với K2. AI **chưa** đọc kỹ
từng câu chấm dứt; «không có ứng viên» ở đây nghĩa là trích tự động không thấy, không phải đã kiểm.

## 4. K3: phiếu chấm mẫu cho người

Trích tự động các câu «Không thực hiện / Không áp dụng … quy định tại [điểm, khoản] Điều N Luật X số …» trong 23 nghị quyết: 121 câu,
105 bộ (nghị quyết, luật, đơn vị) khác nhau, **chỉ từ 66.18 và 66.19** (các nghị quyết khác viết theo kiểu khác, mẫu câu chưa bắt
được: độ phủ của bộ trích **thấp và chưa đo**). Lấy ngẫu nhiên 30 bộ (hạt giống `20261201`): `docs/review/phieu-nq66-mau.md`. Người chấm
ghi hai thứ cho mỗi dòng: (a) bộ trích có trích đúng luật và đơn vị không (đo độ chính xác của bộ trích; đã thấy dòng 4 gán nhầm luật
sửa đổi 118/2025 thay cho Luật 42/2024); (b) nội dung bị «không thực hiện» có thuộc một lĩnh vực loại trừ của K3 không.

## 5. Tệp đã tải (SHA-256)

| Nghị quyết | Trang Công báo | Tệp | SHA-256 | Byte | Ký tự trích được |
|---|---|---|---|---|---|
| 66.1/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-661-2025-nq-cp-45652.htm | `2025_1015___1016_66.1-2025-NQ-CP.doc` | `37928f6e1d1607e47af7e9778f52a56272c1fd26070b79d4ed0160b1651bed83` | 466432 | — |
| 66.1/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-661-2025-nq-cp-45652.htm | `2025_1015___1016_66.1-2025-NQ-CP.pdf` | `995d92618ef80d742b7265214284f147060e52790ca5391a0df4445dce2bcd64` | 289514 | 6327 |
| 66.2/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-662-2025-nq-cp-46064.htm | `2025_1301___1302_66.2-2025-NQ-CP.doc` | `8ad915278193ae611d53da88aacbeac8d7cf769c8a93e0bc7375cefe94c116fb` | 602112 | — |
| 66.2/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-662-2025-nq-cp-46064.htm | `2025_1301___1302_66.2-2025-NQ-CP.pdf` | `13f6e728dc72a47add8d88150361895c71b1d2de782dc0acd6f1847c761a7021` | 265716 | 16891 |
| 66.3/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-663-2025-nq-cp-46261.htm | `2025_1411___1412_663-2025-NQ-CP.doc` | `f81f0d2460755917500351bf8348f0504e8267156aa85a328dfaf2d363d7d643` | 571392 | — |
| 66.3/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-663-2025-nq-cp-46261.htm | `2025_1411___1412_663-2025-NQ-CP.pdf` | `2eb57a592358bd1ed8d892b2992e9395f494c60f2a17f3030ca5273cdac969a0` | 308597 | 9922 |
| 66.4/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-664-2025-nq-cp-46292.htm | `2025_1429___1430_66.4-2025-NQ-CP.doc` | `8be0ccfd41dc2b8c6195884e115172adf21040dd5f3165b63727ca0d249dadb5` | 166400 | — |
| 66.4/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-664-2025-nq-cp-46292.htm | `2025_1429___1430_66.4-2025-NQ-CP.pdf` | `177006117606bfc7fbd3848fd34ac986a9102ad0f686359dc0ba8ac2a4f1d13f` | 403248 | 27409 |
| 66.5/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-665-2025-nq-cp-46443.htm | `2025_1531___1532_66.5-2025-NQ-CP.doc` | `0bfaac7cf23fde20ac4152c40348ccdb6099530c6d1edf805454dbb9604a302d` | 460800 | — |
| 66.5/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-665-2025-nq-cp-46443.htm | `2025_1531___1532_66.5-2025-NQ-CP.pdf` | `bd4db12ac4659132ad2469fb9022158e410f7730224680f0395de82fdb7c9054` | 275188 | 2681 |
| 66.6/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-666-2025-nq-cp-46492.htm | `2025_1551___1552_66.6-2025-NQ-CP.doc` | `cd9bb516ea073ecc49c1d575817ef32d62fa292631da228c4da45f0adaeedc22` | 497152 | — |
| 66.6/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-666-2025-nq-cp-46492.htm | `2025_1551___1552_66.6-2025-NQ-CP.pdf` | `dec4e97a72847dfa2026f99be6a7a12a80bdfbf257f84e8f125d390d3c16c049` | 347043 | 6743 |
| 66.7/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-667-2025-nq-cp-46620.htm | `2025_1627___1628_66.7-2025-NQ-CP.doc` | `c4c430329be5c384b416a1da1a9be3c0d5449da53012ff6405221126d3f560c0` | 1427456 | — |
| 66.7/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-667-2025-nq-cp-46620.htm | `2025_1627___1628_66.7-2025-NQ-CP.pdf` | `1598cf53dbfc7b8781bc076e68cfe219eae9342c9773f5729ef653c4acd179f7` | 1199378 | 428993 |
| 66.7/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-667-2025-nq-cp-46620.htm | `2025_1629___1630_66.7-2025-NQ-CP.doc` | `a90daa97d898abd5385020e2a7d56671100f88d80d6334d3c56d7a9d57692a15` | 1310208 | — |
| 66.7/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-667-2025-nq-cp-46620.htm | `2025_1629___1630_66.7-2025-NQ-CP.pdf` | `6a07e2fbd782711f43e57237bace7c5733139d84c74ca08dd2af9755092509fa` | 1040155 | 354114 |
| 66.8/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-668-2025-nq-cp-46734.htm | `2025_1653___1654_66.8-2025-NQ-CP.doc` | `2ff50b4591f273e5e9669723fd7e542f7d13800fe2c180f8a207807ff02efc17` | 482304 | — |
| 66.8/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-668-2025-nq-cp-46734.htm | `2025_1653___1654_66.8-2025-NQ-CP.pdf` | `8dd50e26636357f2a54e11875d7b542c465766a544c2b825cd067d38e4ae8462` | 372336 | 9823 |
| 66.9/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-669-2025-nq-cp-46762.htm | `2025_1689___1690_66.9-2025-NQ-CP.doc` | `64ada3c1071d8bcedc55a55330ddfd4e54c78cb47dbf6f0d6db9bf96081cf1a9` | 514560 | — |
| 66.9/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-669-2025-nq-cp-46762.htm | `2025_1689___1690_66.9-2025-NQ-CP.pdf` | `e7205cd89ff9068ea5e1574c050a4af86ca659ae18fee7ff6fe1b7e9f4e71c23` | 244165 | 6316 |
| 66.10/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6610-2025-nq-cp-46842.htm | `2025_1737___1738_66.10-2025-NQ-CP.doc` | `93848d6a887fbd4a27058b51b172fff7b0f2f685929d88d2f13aaab6591a43f3` | 479232 | — |
| 66.10/2025/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6610-2025-nq-cp-46842.htm | `2025_1737___1738_66.10-2025-NQ-CP.pdf` | `75a42554a41b13b7ef7c0e4f73521b79d2c627fbee46b2c5be7ad49cd62b9c3b` | 520224 | 16980 |
| 66.11/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6611-2026-nq-cp-468596.htm | `2026_26_66.11_2026_NQ-CP.docx` | `5866549b31d6fee2615886a8cbd666d5a4139d4deb99a1898a9292bb2049a724` | 32203 | — |
| 66.11/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6611-2026-nq-cp-468596.htm | `2026_26_66.11_2026_NQ-CP.pdf` | `5ae5c44a447bebc604d6784b17f47d0b37e7aa5db33ff8026e898b291383b7ec` | 300530 | 4958 |
| 66.12/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6612-2026-nq-cp-468869.htm | `2026_96_66.12_2026_NQ-CP.docx` | `70a020390ffbaab4870f2f778419bb8b02e86dd0bb3b94eaa611d40db34aaf83` | 51025 | — |
| 66.12/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6612-2026-nq-cp-468869.htm | `2026_96_66.12_2026_NQ-CP.pdf` | `656e512e8ffb7044fc5032b79734a62b870b6a6eae8354fba6cdf9f756a0d473` | 377281 | 26835 |
| 66.13/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6613-2026-nq-cp-468887.htm | `2026_98_66.13_2026_NQ-CP.docx` | `904cbf82e2f82aac8d046b39bdcbbaf67e58939d0ac0fc2cd01027e9f26bdff1` | 85465 | — |
| 66.13/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6613-2026-nq-cp-468887.htm | `2026_98_66.13_2026_NQ-CP.pdf` | `05ace8701065b30f8adc371cfdc8315d3ed32157db569c7b35ded272434f7c7a` | 733538 | 76840 |
| 66.14/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6614-2026-nq-cp-468945.htm | `2026_122_66.14_2026_NQ-CP.docx` | `d786ae00989112d33a6b2094456b06781b3f752d017b9eae2d51a3d63f4be493` | 43914 | — |
| 66.14/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6614-2026-nq-cp-468945.htm | `2026_122_66.14_2026_NQ-CP.pdf` | `fedee1d8f0f3f8a8652f05c9f836bee5a10f84075f53d8fe04f60e53a2c5567a` | 297879 | 6709 |
| 66.15/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6615-2026-nq-cp-468980.htm | `2026_135_66.15_2026_NQ-CP.docx` | `a5ce8caaec1cd6cd54e93e91951cbb2d156ef0fa50474927f1282617447cdf9f` | 58041 | — |
| 66.15/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6615-2026-nq-cp-468980.htm | `2026_135_66.15_2026_NQ-CP.pdf` | `2c9a9a9f262ac09fcfbb88e4345b421b1fff150843731e76c20a8b5f0ae1dcb3` | 646183 | 6719 |
| 66.16/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6616-2026-nq-cp-469362.htm | `2026_246_66.16_2026_NQ-CP.docx` | `d93eb24660474da96a6536153c01acae6d6e1dbe24034adc09ed0b4e3e49f7c4` | 395085 | — |
| 66.16/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6616-2026-nq-cp-469362.htm | `2026_246_66.16_2026_NQ-CP.pdf` | `13b949506a46a02fc41f6a4b6a46c8fbe35245d803e343dd4e5f8ee4a4368f86` | 6276815 | 633323 |
| 66.17/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6617-2026-nq-cp-469565.htm | `2026_293_66.17_2026_NQ-CP.docx` | `4ac09476a55adc4056e24fd70325a228d5dcea72376c363e9150128cc64f5f26` | 145486 | — |
| 66.17/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6617-2026-nq-cp-469565.htm | `2026_293_66.17_2026_NQ-CP.pdf` | `2e15e4b08973f0c399aec118447522e0fa59935ea5e30b768f99ce7167cf51dd` | 624293 | 15919 |
| 66.18/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6618-2026-nq-cp-469585.htm | `2026_301_66.18_2026_NQ-CP.docx` | `c65df9bd52c10589ea51cc50ea7a36b8ba64d14470343e5d2e309c806b3f130f` | 887706 | — |
| 66.18/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6618-2026-nq-cp-469585.htm | `2026_301_66.18_2026_NQ-CP.pdf` | `b2dfeff40762273f3d02f41d98ccacc358335fadfe0bd3f4eb27ef793be8a96e` | 7895047 | 877309 |
| 66.19/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6619-2026-nq-cp-469586.htm | `2026_298_66.19_2026_NQ-CP.docx` | `62716fc939ae5f5789591301618c31a21b658033db0a57d814ab0f9737902073` | 237293 | — |
| 66.19/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6619-2026-nq-cp-469586.htm | `2026_298_66.19_2026_NQ-CP.pdf` | `131b48dc6f840e438de17e2459c6f775b9dec88b6ad34aa4f4e082a76645dfd3` | 3040917 | 206471 |
| 66.20/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6620-2026-nq-cp-469797.htm | `2026_359_66.20_2026_NQ-CP.docx` | `44ba40ebe2925cc4a9bcf87e7f01a43906b18e1e14152c34077d0bcae7e7728f` | 57445 | — |
| 66.20/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6620-2026-nq-cp-469797.htm | `2026_359_66.20_2026_NQ-CP.pdf` | `f59da4fa9a31b60a0c9967b6819fe1799e61f95b153b8e28c77f8faa652bb14e` | 700337 | 12279 |
| 66.22/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6622-2026-nq-cp-470085.htm | `2026_430_66.22_2026_NQ-CP.docx` | `10cb2d7beb5c4f38e9aab7d2766ed6ebae45f75181983465fc8d501103505fd7` | 94364 | — |
| 66.22/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6622-2026-nq-cp-470085.htm | `2026_430_66.22_2026_NQ-CP.pdf` | `fd62b4f1273e3d21af996f1f76a6130e8a7cea3bc84fe99698fd03ec2978cd1d` | 956603 | 54729 |
| 66.23/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6623-2026-nq-cp-470173.htm | `2026_463_66.23_2026_NQ-CP.docx` | `f35598f261cf4b67985f3c8400debbd76b7fe908b9e71cf779f8421e93f025b5` | 7456975 | — |
| 66.23/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6623-2026-nq-cp-470173.htm | `2026_463_66.23_2026_NQ-CP.pdf` | `ad861eaa3903fa628b90148d0ff59c0116f477e708a148d111d681df067e403b` | 4004404 | 1249 |
| 66.24/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6624-2026-nq-cp-470174.htm | `2026_463_66.24_2026_NQ-CP.docx` | `b2a52e9a57e5fa0dbbe00212f233b3c2fa70343c8edfaa99b133e4620a0acd44` | 4960018 | — |
| 66.24/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6624-2026-nq-cp-470174.htm | `2026_463_66.24_2026_NQ-CP.pdf` | `111c2fe070c02e8d044666b3acbec9fc63988db40b1cf573fa527fbb15a8154d` | 2888823 | 1093 |
| 66.25/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6625-2026-nq-cp-470394.htm | `2026_513_66.25_2026_NQ-CP.docx` | `e28a36625fac07a527a4cd636e932f155447d29073f4341e78e26af2010d2e44` | 66091 | — |
| 66.25/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6625-2026-nq-cp-470394.htm | `2026_513_66.25_2026_NQ-CP.pdf` | `dcac175347fb31bdfc0944598355242532ed8809c14469229328ac209e06d488` | 829996 | 45325 |
| 66.26/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6626-2026-nq-cp-470395.htm | `2026_513_66.26_2026_NQ-CP.docx` | `aab9432f5b0a496f3e1ff2ee9e8e7531e7aedcf257d369ab117db62daa5c09db` | 57839 | — |
| 66.26/2026/NQ-CP | https://congbao.chinhphu.vn/van-ban/nghi-quyet-so-6626-2026-nq-cp-470395.htm | `2026_513_66.26_2026_NQ-CP.pdf` | `6fe68ff500a2a66c819415b5d80e711f10e6a98162f57b2a4070685157a92c60` | 647140 | 12103 |
