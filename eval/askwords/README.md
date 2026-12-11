# Đo việc đọc câu hỏi bằng lời (ADR-0040)

Ghi **trước khi chạy** (2026-12-11).

**Đo gì.** Với mỗi câu hỏi của `questions.json` (20 câu về Luật 44), `askwords.extract` (model đọc câu hỏi thành hành vi và sự
kiện) được so với đáp án: hành vi đúng không; trong các sự kiện câu hỏi **nói rõ**, bao nhiêu đúng, sai giá trị, hay bị bỏ
trống; bao nhiêu sự kiện model điền thêm mà câu hỏi không nói rõ («thêm»; có thể là suy luận hợp lý, có thể là đoán); bao nhiêu
bị bộ lọc căn cứ bỏ. Không đo câu trả lời cuối: câu trả lời luôn do Lean tính trên các sự kiện người dùng xác nhận.

**Giới hạn phải nói trước.** Câu hỏi và đáp án do AI viết repo soạn, cùng người đã viết câu lệnh cho model: đây là phép đo hồi quy,
không phải phép đo độc lập. Một bộ câu hỏi do người dùng thật viết là việc sau. Câu hỏi chỉ về Luật 44 (đã duyệt).

**Dự đoán (Qwen3.5-9B trên máy):** hành vi đúng ≥ 16/20 (lỗi dễ gặp: chọn `ban_ruou_bia` thay cho hành vi hẹp hơn như máy bán
tự động, tài trợ); sự kiện nói rõ đúng ≥ 75%, sai ≤ 2; «thêm» khoảng 1 mỗi câu (kiểu suy «tối thứ Bảy» thành ngoài giờ làm việc);
khoảng 30 phút.

Chạy: `python eval/askwords/run.py`

## Kết quả lần 1 (2026-12-11, Qwen3.5-9B trên máy, `results-qwen3.5_9b-2026-12-11.tsv`)

| Chỉ số | Dự đoán | Kết quả |
|---|---|---|
| Hành vi đúng | ≥ 16/20 | **14/20** |
| Sự kiện câu hỏi nói rõ: đúng | ≥ 75% | **15/25 (60%)** |
| Sai giá trị | ≤ 2 | **1** |
| Bị bỏ trống | | 9 (7 trong số đó vì chọn sai hành vi, nên không có ô cho sự kiện đó) |
| «Thêm» (điền sự kiện câu hỏi không nói rõ) | khoảng 1 mỗi câu | 16 trên 20 câu, dồn vào 2 câu (Q07: 5, Q11: 6) |
| Bị bộ lọc căn cứ bỏ | | 50 |
| Thời gian | khoảng 30 phút | 19 phút |

Dự đoán sai ở hai chỉ số chính. Sáu lỗi chọn hành vi:
- Q07 (lái xe khi có nồng độ cồn) → `uong_ruou_bia` thay vì `dieu_khien_phuong_tien_giao_thong`;
- Q08 (nhân viên uống bia trong giờ làm) → nghĩa vụ của tổ chức thay vì `uong_ruou_bia`;
- Q14 (kinh doanh rượu giả) → `ban_ruou_bia` thay vì `kinh_doanh_ruou_bia`;
- Q15 (giữ bia nhập lậu) → `nhap_lau_ruou_bia` thay vì `tang_tru_ruou_bia`;
- Q03 (tôi mua rượu) → `uong_ruou_bia`; đáp án `ban_ruou_bia` vì luật điều chỉnh việc bán, nhưng câu hỏi nói từ phía người mua;
- Q10 (khuyến mại tặng rượu 40 độ) → `dung_ruou_bia_lam_qua_khuyen_mai`. **Ghi chú sau khi chạy:** đáp án `khuyen_mai_ruou_bia`
  của người soạn có thể sai; hành vi model chọn khớp Điều 5 khoản 9 nhánh (ii) hơn. Không sửa số đếm đã ghi trước.

«Thêm» ở Q11: từ «báo giấy» model điền sai (không phải) cho 5 loại phương tiện quảng cáo khác, cùng một câu trích làm căn cứ. Bộ
lọc căn cứ không chặn được loại suy luận này vì câu trích có thật trong câu hỏi.

Kết luận: model đọc đúng sự kiện khi đã chọn đúng hành vi (sai giá trị chỉ 1), nhưng **chọn hành vi** là chỗ yếu (14/20). Hướng sửa
có lý do từ lỗi, chưa làm: cho người dùng xem 3 hành vi model cho là gần nhất thay vì một; chỉ giữ sự kiện «sai» khi câu trích nói
rõ phủ định. Câu hỏi do AI soạn nên đây vẫn là phép đo hồi quy; sửa xong phải đo trên một bộ câu hỏi mới.

## Lần 2 (ghi trước khi chạy, 2026-12-11): sửa theo lỗi lần 1, đo lại trên CÙNG bộ câu

Đổi: (a) model trả tối đa 3 hành vi, khớp nhất trước; trang web cho chọn hành vi khác bằng một nút (chỉ chạy lại bước sự kiện);
(b) sự kiện bool «sai» chỉ được giữ khi câu trích tự nói phủ định («không», «chưa», «ngoài»…).

**Giới hạn:** sửa dựa trên lỗi của chính bộ câu này rồi đo lại trên nó, nên kết quả **lạc quan**; cần một bộ câu mới để đo thật.

Dự đoán: hành vi khớp nhất đúng 14–16/20 (không đổi nhiều); hành vi đúng nằm trong 3 đề xuất ≥ 18/20; «thêm» ≤ 8; sai giá trị ≤ 2.

Chạy: `python eval/askwords/run.py --label v2`

**Kết quả lần 2** (2026-12-11, `results-qwen3.5_9b-2026-12-11-v2.tsv`):

| Chỉ số | Lần 1 | Dự đoán lần 2 | Lần 2 |
|---|---|---|---|
| Hành vi khớp nhất đúng | 14/20 | 14–16/20 | **12/20** |
| Hành vi đúng nằm trong 3 đề xuất | — | ≥ 18/20 | **20/20** |
| Sự kiện nói rõ: đúng | 15/25 | | 16/25 |
| Sai giá trị | 1 | ≤ 2 | 1 |
| «Thêm» | 16 | ≤ 8 | **5** |
| Bị bộ lọc bỏ | 50 | | 80 |
| Thời gian | 19 phút | | 20 phút |

Dự đoán đúng ba trên bốn. Sai: hành vi khớp nhất **giảm** 14 → 12 (khi phải nêu ba hành vi, model đổi thứ tự ở Q09, Q17, Q18,
đúng thêm ở Q08). Nhưng hành vi đúng luôn nằm trong ba đề xuất (20/20), và trang web cho chọn lại bằng một nút, nên với người dùng
có kiểm thì cách mới tốt hơn. Bộ lọc phủ định giảm «thêm» từ 16 xuống 5. Vẫn là đo trên cùng bộ câu đã dùng để sửa: lạc quan.

## Lần 3 (ghi trước khi chạy, 2026-12-11): nói lại câu hỏi bằng từ của luật trước khi chọn hành vi

Đổi (chỉ bước chọn hành vi; bước sự kiện như lần 2): model viết trước «dien_giai», một câu nói lại câu hỏi bằng từ ngữ của
luật (ai làm hành vi gì, với ai, ở đâu, bằng cách nào), rồi mới chọn tối đa 3 hành vi (`askwords.extract(..., rewrite=True)`,
arXiv:2410.12154). Câu nói lại không hiện như câu trả lời và không dùng làm căn cứ cho sự kiện. Câu lệnh không có ví dụ lấy từ
bộ câu hỏi (test kiểm). Trang web giữ cách lần 2 cho tới khi có số đo.

**Giới hạn:** cùng bộ 20 câu do AI soạn, đã dùng để sửa ở lần 2: kết quả lạc quan, chỉ là phép đo hồi quy.

Dự đoán: hành vi khớp nhất đúng **≥ 15/20** (lần 2: 12/20); hành vi đúng trong 3 đề xuất vẫn **20/20**; sự kiện đúng không
giảm quá 1 (16/25); thời gian ≤ 25 phút.

Chạy: `python eval/askwords/run.py --rewrite --label v3`

**Kết quả lần 3** (2026-12-12, một đợt, `results-qwen3.5_9b-2026-12-12-v3.tsv`):

| Chỉ số | Lần 2 | Dự đoán | **Lần 3** |
|---|---|---|---|
| Hành vi khớp nhất đúng | 12/20 | ≥ 15/20 | **15/20**: đúng |
| Hành vi đúng nằm trong 3 đề xuất | 20/20 | 20/20 | **19/20**: sai |
| Sự kiện nói rõ: đúng | 16/25 | không dưới 15/25 | **18/25**: đúng |
| Sai giá trị | 1 | | 1 |
| «Thêm» | 5 | | 3 |
| Bị bộ lọc bỏ | 80 | | 73 |
| Thời gian | 20 phút | ≤ 25 phút | **18 phút**: đúng |

Dự đoán đúng ba trên bốn. Sai hành vi khớp nhất ở Q07, Q09, Q10, Q14, Q17; một câu (trong năm câu đó) không còn hành vi đúng
trong ba đề xuất, nên với trang web (người dùng chọn lại trong ba đề xuất) lần 3 kém lần 2 ở đúng một câu. Vẫn là đo trên cùng
bộ câu do AI soạn đã dùng để sửa: lạc quan. Trang web chưa đổi sang cách lần 3; đổi hay không cần bộ câu hỏi mới để đo thật.
