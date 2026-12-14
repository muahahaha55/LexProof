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

## Kết quả (2026-12-14, `run.log`, `results.tsv`)

Lean chạy trên cả bốn bản gộp; cả bốn đều «tìm thấy xung đột», 15/15 điều được nhận ở mỗi lần.

| Lần | Đơn vị sai / 48 | C bắt | C đúng trong số đánh dấu | Sai nằm trong M | N | R bắt | C ∪ N ∪ R |
|---|---|---|---|---|---|---|---|
| 7 | 25 | 5 (20%) | 5/6 | 20 (80%) | 0 | 1 | 5 (20%) |
| 8 | 27 | 9 (33%) | 9/10 | 18 (67%) | 0 | 1 | 9 (33%) |
| 9 | 28 | 9 (32%) | 9/10 | 19 (68%) | 0 | 5 (đánh dấu 10) | 13 (46%) |
| 11 | 31 | 7 (23%) | 7/7 | 22 (71%) | 0 | 0 | 7 (23%) |
| Cộng (không độc lập) | 111 / 192 | 30 (27%) | 30/33 (91%) | 79 (71%) | 0 | 7 (đánh dấu 12) | 34 (31%) |

D (chỉ lần 9, 14 điều có mẫu lần 10): bắt 16/21, đúng 16/20, như đã báo ở `eval/localmodel/README.md`.

| Dự đoán | Kết quả |
|---|---|
| 1. C bắt ≤ 15%; đúng ≥ 50% trong số đánh dấu | **Sai** phần đầu: C bắt 27%. Đúng phần sau: 91% |
| 2. ≥ 70% đơn vị sai nằm trong M | **Đúng**, sát ngưỡng: 71% (67–80% theo lần) |
| 3. N đánh dấu ≤ 3 đơn vị mỗi lần, ≥ 50% đúng | Đúng phần đầu (0 mỗi lần); phần sau không đo được |
| 4. C ∪ N ∪ R bắt < 40% | **Đúng**: 31% |

Điều kiện bỏ ý tưởng không xảy ra (C bắt 27%, M giải thích 71%).

**Phân tích sau khi chạy (không đăng ký trước).**

- **Ngoài vùng mù, C bắt gần hết.** Đơn vị sai nằm ngoài M: 32 (cộng bốn lần); C bắt 30. Mọi đơn vị C đánh dấu đều ngoài M,
  đúng như định lý. Vậy giới hạn của C trên Luật 44 gần như trùng với vùng mù, và vùng mù tính được **không cần đáp án**: trên bản nháp,
  79–88% hành vi nằm trong M, ở đó «Lean không thấy xung đột» không nói gì về điều kiện.
- **Một hành vi ngoài M gần như luôn sai** trên văn bản này: 32/35 đơn vị ngoài M là sai. Lý do là của văn bản: bản đã duyệt chỉ có 4
  hành vi có cả cấm và được phép (`docs/report`, Luật 44). Không suy ra được cho văn bản nhiều quyền, nghĩa vụ.
- **N trên Luật 44: không có gì để bắt.** Trong 15 điều chỉ có một đơn vị «Không…» đầu câu (Điều 32 khoản 3), và cả bốn lần model
  đều dịch đúng chiều. Trên các bản đã duyệt N không cảnh báo lần nào.
- **N trên mười luật thử** (biết trước khi ghi dự đoán, ghi lại để đủ): 9 đơn vị đổi chiều; model giữ sai chiều ở 5, N cảnh báo
  đúng 5/5, không cảnh báo nhầm. Trong 5 lỗi đó, C chỉ bắt 2 (13/2022 Điều 10, 26/2023 Điều 7); 3 lỗi của 19/2023 Điều 10 nằm trong
  vùng mù, nên kết luận «nhất quán» của luật đó che chúng. Một trường hợp N bỏ qua: 36/2024 Điều 9 khoản 25 («Không khai báo, khai báo
  gian dối…»), vì giải thích của hành vi có chữ «không» ở chỗ khác.
- **Gần nhất đã thấy:** Singh và cs. 2026 ([arXiv:2609.11085](https://arxiv.org/abs/2609.11085)) chứng minh phép kiểm chỉ nhìn
  kết luận của bộ giải bị giới hạn ở mức ngẫu nhiên với lỗi giữ nguyên kết luận. Phần định lý của ý tưởng A vì thế không mới; phần còn
  lại là phép đo trên quy định pháp luật, và việc vùng mù tính được trước, theo từng hành vi.
