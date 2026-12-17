# Baseline: hỏi thẳng một LLM (RQ so sánh, `docs/research.md#research-plan`)

Ghi **trước khi chạy** (2026-12-08). Câu lệnh sinh bằng `python eval/baseline/build.py` từ đúng phiếu mù của người gán nhãn:

| Tệp | Số ca | SHA-256 |
|---|---|---|
| `prompt-law44.txt` | 70 | `093d2bc2a79336b983959b24f9bddabab5b2828ba81f86e3fc3fd9fe9736fa0d` |
| `prompt-level2.txt` | 14 | `2191ae14ca7a019caef7ca9be92169bf728c09b2c8d018156cfe2f08125a72c1` |

## Cách chạy (tay)

1. Mở một cuộc trò chuyện **mới**, ở nơi mô hình không đọc được kho dự án, tắt tìm kiếm web và bộ nhớ.
2. Đính kèm đúng các PDF của người gán nhãn: Luật 44 cho `prompt-law44.txt`; mọi PDF trong gói `baseline-LLM` cho `prompt-level2.txt`.
3. Dán nguyên câu lệnh. Không hỏi thêm, không sửa, không chạy lại để chọn câu trả lời đẹp hơn.
4. Lưu nguyên văn trả lời vào `eval/baseline/answers/<mô-hình>-<bộ>-<ngày>.json`, kèm một dòng: tên và phiên bản mô hình, ngày, có tìm web
   hay không. Mỗi mô hình chạy **ba lần** (ba cuộc trò chuyện mới) để đo độ dao động.

## Đo gì (cố định trước khi có nhãn)

Đáp án chuẩn là nhãn của người gán nhãn độc lập sau khi họ thảo luận bất đồng; nhãn AI trong các tệp `*-key.md` **không** phải đáp án.

- Tỉ lệ nhãn khớp đáp án chuẩn; riêng nhóm ca hai người đã thống nhất ngay từ đầu.
- Cohen's kappa giữa mô hình và đáp án chuẩn, so với kappa giữa hai người.
- Tỉ lệ «không biết» / «tùy cách hiểu» và tỉ lệ trả lời chắc chắn (mức 3) mà sai.
- Căn cứ đúng đơn vị (điều, khoản, điểm) hay không.
- Dao động giữa ba lần chạy.

So với công cụ: công cụ chỉ trả lời được trong phạm vi đã mã hóa; ca ngoài phạm vi được tính riêng, không tính là đúng.

**Không so được:** đơn vị so sánh là trả lời tình huống, không phải bảo đảm «không bỏ sót xung đột» mà bộ kiểm có định lý.

## Chấm (thêm 2026-12-17, trước khi có câu trả lời nào)

`python eval/baseline/score.py eval/baseline/answers/<mô-hình>-law44-<ngày>-run1.json ...run2 ...run3`

In cho mỗi lần chạy: lỗi định dạng (thiếu ca, trùng mã, nhãn lạ); trên các ca trong phạm vi, số ca **giống bản mã hóa**
(`Law44`, cột «Mã hóa» của `eval/law44-cases/key.md`) và số ca khác mà mô hình chắc chắn (mức 3); số ca ngoài phạm vi
(tính riêng); số ca căn cứ đúng điều của khóa; và qua các lần chạy, số ca cùng nhãn mọi lần. Bộ `level2` chỉ được kiểm
định dạng. «Giống bản mã hóa» **không** phải độ chính xác: đáp án chuẩn vẫn là nhãn của người gán nhãn độc lập.
