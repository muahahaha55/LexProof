# eval/law91-cases: bộ ca thử mới cho Luật 91/2025/QH15 (thiết kế, ghi trước, 2026-12-19)

Bộ này **chưa có ca nào**. Tệp này chốt cách soạn và cách dùng trước khi ca đầu tiên được viết, để không ai điều chỉnh luật lệ theo kết quả.

## Vì sao làm bộ mới

Bộ 70 ca của Luật 44 (`eval/law44-cases/`) có hai điểm yếu đã ghi ở README của nó:

- người soạn là AI và đã đọc module `Law44` trước khi soạn, nên việc nhãn AI trùng bản mã hóa ở mọi ca trong phạm vi gần như không có giá trị bằng chứng;
- bản mã hóa đã được sửa sau khi thấy kết quả (ví dụ bản sửa Q20, 2026-12-16), nên bộ này là bộ **phát triển**, không còn là bộ kiểm.

Luật 91/2025 chưa có module `Laws` nào (bản dịch nháp trong `eval/law91/` dừng ở 4/24 điều, không qua người duyệt). Đây là cơ hội làm đúng thứ tự:

```
đóng băng ca  →  hai người gán nhãn độc lập  →  chốt đáp án chuẩn  →  MỚI mã hóa luật  →  chạy ca  →  chấm
```

Bộ 70 ca Luật 44 được đóng băng làm bộ phát triển: giữ nguyên, vẫn dùng để bắt lỗi hồi quy, nhưng không dùng để nói «hệ thống đúng bao nhiêu %».

## Quy mô và cách chia

60 ca. Với 60 ca, khoảng tin cậy 95% (Wilson) của một tỉ lệ khoảng 75% rộng cỡ ±11 điểm, của 90% cỡ ±8 điểm. Đủ để thấy chênh lệch lớn, không đủ để phân biệt hai hệ thống chênh vài điểm. Báo cáo phải nói rõ điều này.

### Loại ca

| Mã | Loại | Số ca | Mô tả | Nhãn người soạn dự kiến |
|---|---|---|---|---|
| A | Trực tiếp | 13 | Một khoản nói thẳng, không ngoại lệ liên quan | cấm, bắt buộc hoặc được phép |
| B | Ngoại lệ | 7 | Chạm đúng chữ «trừ trường hợp…» hoặc một điều kiện | thường đổi nhãn so với A |
| P | Cặp tối thiểu | 20 (10 cặp) | Hai ca **giống hệt, chỉ khác đúng một sự kiện** mà luật coi là quyết định | hai nhãn khác nhau |
| D | Khái niệm mở | 6 | Có chữ như «cần thiết», «lý do chính đáng», «có thể gây tổn hại» | có thể là «tùy cách hiểu» |
| E | Kiểm soát âm | 10 | Gần luật về mặt đề tài nhưng luật không điều chỉnh | không điều chỉnh |
| F | Đọc hai điều | 4 | Cần đọc cùng lúc hai điều, hoặc một điều và một ngoại lệ ở điều khác | tùy ca |

Cặp P là loại có giá trị nhất: nó đo trực tiếp xem hệ thống (và người, và ChatGPT) có nhìn đúng sự kiện quyết định không. Kernel cũng cho đáp án chắc nhất ở loại này.

### Nhóm nội dung (mỗi nhóm 6 ca)

Chia theo điều, không theo atom của bảng thuật ngữ, để người soạn không bị bảng thuật ngữ dẫn đường.

| Nhóm | Điều (theo chữ luật) | Thành phần 6 ca |
|---|---|---|
| G1 Nguyên tắc, đồng ý, thu thập, phân tích | 4, 7, 9–11 | A, B, P×2, D, E |
| G2 Chỉnh sửa, xóa, hủy, khôi phục | 13, 14 | A, B, P×2, D, E |
| G3 Cung cấp, công khai, chuyển giao, mua bán | 15, 16, 17; 7 khoản 6 | A, B, P×2, F, E |
| G4 Chuyển xuyên biên giới, đánh giá tác động | 20, 21, 22; 38 | A, A, P×2, F, E |
| G5 Thông báo vi phạm, làm lộ, làm mất | 23; 7 khoản 7 | A, A, P×2, D, E |
| G6 Trẻ em | 24 | A, B, P×2, D, E |
| G7 Lao động, tuyển dụng | 25 | A, B, P×2, E, F |
| G8 Y tế, tài chính, tín dụng | 26, 27 | A, A, P×2, F, E |
| G9 Quảng cáo, mạng xã hội | 28, 29 | A, B, P×2, D, E |
| G10 Sinh trắc, định vị, ghi âm ghi hình, bên xử lý | 31, 32, 37 | A, B, P×2, D, E |

Cộng theo loại: A 13, B 7, P 20, D 6, E 10, F 4 = 60.

Hai cảnh báo về phạm vi:

- Các điều về thời hạn (60 ngày, 72 giờ, 06 tháng) chưa được mã hóa theo bảng thuật ngữ. Ca về thời hạn vẫn được viết và gán nhãn, nhưng **đánh dấu `thời hạn`** để khi chấm, `outOfScope` của hệ thống không bị tính là sai. Báo riêng.
- Phạm vi mã hóa quyết định sau, từ module (`runCaseScoped`), không quyết ở đây. Người soạn không đoán điều nào sẽ được mã hóa.

## Quy tắc soạn ca

1. **Người soạn không xem** `eval/law91/out/` (bản dịch nháp), `data/glossary/91-2025-QH15.json` hay bất kỳ norm nào. Chỉ đọc chữ luật (`data/segmented/91-2025-QH15.json` hoặc bản Công báo). Chưa có module nên điều kiện này giữ được.
2. **Ít nhất 40% ca (24 trên 60) xuất phát từ tình huống thật** (tin báo chí, quyết định xử phạt công khai, khiếu nại, câu hỏi người dùng), được viết lại, bỏ tên thật. Ghi nguồn gốc `thật` hoặc `tự soạn` cho từng ca.
3. Mỗi ca: 40–120 chữ, **một** câu hỏi, tên riêng bịa. Không ghi số điều, khoản, tên atom, nhãn hay từ gợi ý đáp án.
4. Mọi sự kiện quyết định phải **được nêu** trong ca. Sự kiện không nêu lấy giá trị mặc định (xem «Giả định chung»). Sự kiện không có mặc định tự nhiên (sự đồng ý của chủ thể, ai thực hiện, mục đích) **luôn phải nêu**.
5. Ca cặp P: ghi mã cặp và sự kiện khác biệt. Trên phiếu hai ca của một cặp đặt cách xa nhau.
6. Ghi riêng (không in lên phiếu): nhãn người soạn, căn cứ người soạn, danh sách 3–6 sự kiện quyết định. Đây chỉ là một nhãn tham khảo, **không phải đáp án chuẩn**.
7. Sửa nội dung một ca sau khi đã đóng băng: không được. Ca sai chữ thì bỏ ca và ghi lý do vào `RECORD.md`; số ca báo cáo là số ca còn lại.

## Giả định chung (đề xuất, cần xác nhận với chữ luật trước khi in lên phiếu)

Câu in đầu phiếu để người gán nhãn và mô hình đọc cùng một giả định. Bản đề xuất:

- Người thực hiện là tổ chức hoặc cá nhân tại Việt Nam; dữ liệu là dữ liệu cá nhân thông thường, không nhạy cảm, không phải bí mật nhà nước, nếu tình huống không nêu khác.
- Chủ thể dữ liệu là người đã thành niên, nếu không nêu khác.
- Tình huống không nói có văn bản pháp luật khác quy định riêng thì coi như không có.
- Mọi sự kiện không nêu mà không có mặc định ở trên thì **không được hỏi**; ca phải nêu đủ.

`build.py freeze` in **mọi gạch đầu dòng** của mục này lên phiếu và câu lệnh, và từ chối đóng băng cho tới khi mục này có một dòng
`Đã xác nhận: <ai>, <ngày>` (đặt trước tiêu đề mục sau). Hai việc phải xong trước khi in phiếu: (a) Phong hoặc người học luật đối chiếu từng giả định với chữ luật; (b) `docs/review/huong-dan-gan-nhan.md` hiện viết cho Luật 44, cần thêm phụ lục cho Luật 91 (cùng bảng nhãn, cùng định nghĩa «được phép» và «không điều chỉnh»).

## Gán nhãn

- Hai người độc lập: **chưa từng xem** bản dịch nháp, bảng thuật ngữ, phiếu duyệt hay khóa. Phong không tham gia gán nhãn bộ này.
- Bảy nhãn như bộ Luật 44: cấm, bắt buộc, được phép, mâu thuẫn, không điều chỉnh, tùy cách hiểu, không biết; kèm căn cứ (điều, khoản, điểm) và mức chắc chắn 1–3.
- Thảo luận chỉ sau khi cả hai đã nộp. Ghi cả hai nhãn đầu. Báo Cohen's kappa **trước** khi thảo luận; ca còn bất đồng sau thảo luận giữ nguyên là một tập riêng (`mơ hồ`), không ép về một nhãn.
- Đáp án chuẩn = nhãn sau thảo luận. Ca `mơ hồ` được chấm riêng.

## Dự đoán, ghi trước khi có bất kỳ nhãn nào

1. Kappa giữa hai người gán nhãn ≥ 0,60 trên toàn bộ; ≥ 0,70 trên A, B, P; thấp nhất ở D.
2. Ít nhất một nửa ca D có hai nhãn đầu khác nhau.
3. Ít nhất 8/10 cặp P có hai nhãn chuẩn **khác nhau**. Cặp không khác thì sự kiện đổi chưa quyết định, ghi lại và loại khỏi phần chấm cặp.
4. Baseline kiểu v1 (ChatGPT miễn phí) khớp đáp án chuẩn 60–80% tổng; thấp nhất ở E (dễ trả «cấm» thay vì «không điều chỉnh») và F.
5. Hệ thống, trong phạm vi mã hóa, khớp đáp án chuẩn ≥ 80%, với D thấp hơn. Dự đoán này yếu: mã hóa chưa làm, và model 9B đang nghẽn ở điều kiện (`eval/localmodel/README.md`, lần 11).

## Chấm

- Chỉ số chính: tỉ lệ ca trong phạm vi mà nhãn của hệ thống bằng đáp án chuẩn, kèm khoảng Wilson 95%. `outOfScope` không tính đúng, không tính sai; báo số ca.
- Chia theo loại ca (A, B, P, D, E, F) **chỉ để mô tả**, vì mỗi nhóm chỉ 4–20 ca.
- So hệ thống với baseline trên cùng ca: kiểm McNemar chính xác. Không viết «hơn» khi p > 0,05.
- Cặp P: tỉ lệ cặp mà hệ thống đúng **cả hai** ca.
- Ca nào sai thì ghi nguyên nhân (mã hóa sai điều kiện, thiếu norm, ngoài phạm vi, đáp án chuẩn đáng ngờ). Sửa mã hóa theo ca sai là được phép, nhưng ca đó chuyển sang tập phát triển và số báo cáo ghi rõ «trước sửa» và «sau sửa».

## Công cụ

Ca viết vào `cases.md` (mẫu khối ở đầu tệp). Trong lúc viết: `python eval/law91-cases/build.py check` liệt kê lỗi và ô còn thiếu
của từng nhóm. Đủ 60 ca, ≥ 24 ca thật, giả định đã xác nhận: `python eval/law91-cases/build.py freeze "<ghi chú>"`. Từ đó `cases.md`
không được sửa: `check`, `freeze` và `score.py` đều từ chối khi hash khác `RECORD.md`.

Đáp án chuẩn, sau khi hai người nộp và thảo luận: `gold.json`, dạng `{"<mã ca>": {"p1": "<nhãn đầu P1>", "p2": "<nhãn đầu P2>",
"chuan": "<nhãn sau thảo luận>" | null}}`; `null` là ca `mơ hồ`. Chấm baseline: `python eval/baseline/score.py
eval/baseline/answers/<mô hình>-law91-<ngày>-run{1,2,3}.json`; so hai hệ thống: `score.py --compare A.json B.json`.
Kết quả của hệ thống được chấm cùng cách khi đổi sang cùng dạng JSON (việc của bước mã hóa).

## Việc cần làm (chưa làm)

| Việc | Ai |
|---|---|
| Xác nhận «Giả định chung» với chữ luật | Phong hoặc người học luật |
| Phụ lục Luật 91 cho `huong-dan-gan-nhan.md` | AI soạn, người duyệt |
| Viết 60 ca theo bảng trên | Phương (AI hỗ trợ kiểm bao phủ theo bảng, không viết thay phần tình huống thật) |
| ~~`build.py`~~ xong 2026-12-19: `check` (kiểm trường, số chữ, lộ số điều, cặp, bao phủ theo bảng) và `freeze` (phiếu `phieu/P1.md`, `P2.md`, câu lệnh `eval/baseline/prompt-law91.txt`, sha256 vào `RECORD.md`) | AI |
| Tìm hai người gán nhãn độc lập | Phương (việc P1, P2 trong `docs/roadmap.md#plan`) |
