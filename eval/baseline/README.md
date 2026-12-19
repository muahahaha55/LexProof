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

## Thủ tục v2 (ghi 2026-12-19, trước khi chạy bộ ca mới)

Áp dụng cho bộ `eval/law91-cases/` và mọi lần chạy baseline sau này. **Lần chạy v1 (2026-12-17) giữ nguyên**: câu lệnh, câu trả lời
và `results-chatgpt-2026-12-17.md` không đổi, và chỉ được đọc là «khớp bản mã hóa», không phải độ chính xác.

### Điều lần v1 cho thấy (đã đo, không phải dự đoán)

- Câu lệnh v1 không định nghĩa «được phép» và «không điều chỉnh», trong khi phiếu của người gán nhãn có định nghĩa. Vì vậy so mô hình
  với người là không công bằng. Kết quả sau đó phải gộp hai nhãn này (62/61/62 trên 64 ca) **sau khi đã thấy câu trả lời**.
- Tên mô hình không hiện trên giao diện nên không ghi được; câu trả lời dán vào bị lỗi định dạng và phải làm sạch.
- 4/70 ca đổi nhãn giữa ba lần chạy (Q02, Q06, Q30, Q65).
- 64 ca cho khoảng tin cậy rộng cỡ ±11 điểm; chênh nhau 2 ca (48 và 50) không có ý nghĩa.

### Quy tắc v2

1. **Cùng bảng nhãn cho người và máy.** `build.py` sinh câu lệnh và phiếu mù từ **một** nguồn định nghĩa nhãn, lấy nguyên văn từ
   hướng dẫn gán nhãn (đặc biệt «được phép» và «không điều chỉnh»). SHA-256 của câu lệnh ghi vào bảng đầu tệp **trước** khi chạy.
2. **Chỉ số chính có định nghĩa trước.** Chính: khớp đáp án chuẩn theo bảy nhãn, chặt. Phụ, **khai báo ngay bây giờ**:
   (a) gộp «được phép» với «không điều chỉnh» (hai nhãn người cũng hay nhầm); (b) chỉ các ca hai người gán nhãn thống nhất ngay từ đầu;
   (c) nhãn đa số của ba lần chạy. Báo cả ba, nhưng kết luận dựa vào số chính.
3. **Thống kê.** Khoảng Wilson 95% cho mọi tỉ lệ. So hai hệ thống trên cùng ca bằng McNemar chính xác; không viết «hơn» khi p > 0,05.
   Chia theo loại ca (A, B, P, D, E, F) để mô tả, không để kiểm định.
4. **Ghi mô hình.** Chụp màn hình bộ chọn mô hình và lưu vào `answers/`; ghi tên và phiên bản đúng như hiển thị, chế độ suy nghĩ,
   ngày giờ, gói (miễn phí hay trả phí), có hay không tìm web, bộ nhớ, cuộc trò chuyện tạm. Nếu giao diện không hiện tên mô hình, ghi
   «không rõ» và kết luận chỉ nói về «dịch vụ này vào ngày đó», không nói về một mô hình.
5. **Giữ bản thô.** Lưu nguyên văn câu trả lời dán vào ở `answers/raw/` **trước** khi làm sạch. Chỉ được làm sạch ký tự đánh dấu
   (`\`, `&#x20;`, khối mã bao ngoài); **không sửa nhãn, căn cứ hay ghi chú**. Mỗi thay đổi ghi vào `answers/RUNS.md`.
6. **Không chạy lại để chọn.** Ba lần mỗi mô hình, mỗi lần một cuộc trò chuyện mới. Lần thiếu ca hoặc hỏng JSON được chạy lại **một**
   lần, giữ cả hai, và tính lần đầu; ca thiếu tính là sai.
7. **Mô hình.** Dịch vụ ChatGPT miễn phí (đã có v1). Mô hình thứ hai (Gemini) là tùy chọn. Nếu có khóa API: một mô hình có tên cố
   định, nhiệt độ 0, để tách «dao động của dịch vụ» khỏi «dao động của mô hình». Không gửi lên đâu nhãn, khóa hay phiếu duyệt.
8. **Thứ tự bắt buộc.** (1) đóng băng ca và ghi hash; (2) người gán nhãn trả lời; (3) chạy baseline; (4) mã hóa luật và chạy ca;
   (5) mở khóa chấm. Không sửa ca sau bước 1.
9. **Dao động.** Báo Fleiss kappa của ba lần chạy và số ca đổi nhãn, như v1.
10. **Giới hạn phải ghi vào mọi báo cáo.** Luật 91/2025 có hiệu lực 01/01/2026, mô hình có thể đã thấy văn bản khi huấn luyện; việc đính
    kèm PDF giảm nhưng không loại bỏ khả năng này. Baseline trả lời tình huống, công cụ có thêm định lý «không bỏ sót xung đột»: hai thứ không
    so được ở điểm này.

### Mã cho v2 (xong 2026-12-19)

- `labels.py`: đọc bảng nhãn từ `docs/review/huong-dan-gan-nhan.md`; phiếu mù và câu lệnh in cùng chữ (chỉ thay tên luật). Bảng đổi
  dạng hoặc thiếu nhãn thì dừng.
- `eval/law91-cases/build.py freeze` sinh `prompt-law91.txt` từ bộ ca đã đóng băng. `build.py` của thư mục này và `prompt-law44.txt`
  giữ nguyên để không đổi hash của v1.
- `stats.py`: khoảng Wilson, McNemar chính xác, Cohen và Fleiss kappa, nhãn đa số.
- `score.py`: thêm bộ `law91` (chỉ số chính, phụ (a) (b) (c), theo loại ca, cặp P, ca thời hạn, mơ hồ chấm riêng) và `--compare`.
  Đầu ra cho bộ Law 44 không đổi.
- `answers/raw/`: chỗ lưu bản thô.
- Kiểm thử: `pipeline/tests/test_law91cases.py`.
