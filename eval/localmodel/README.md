# W2: model mở chạy trên máy dịch 15 điều đã duyệt của Luật 44 (ADR-0039)

Ghi **trước lần chạy đầu** (2026-12-09).

## Câu hỏi

Một model mở chạy được trên máy này (RTX 4050 Laptop 6 GB, RAM 16 GB), **chưa fine-tune**, dịch điều luật thành norm tốt tới đâu so với
bản dịch mà người duyệt đã chấp nhận? Kết quả quyết định model mở có đáng làm cách dịch mặc định của hệ thống web không, và làm mốc
để so khi fine-tune sau này.

## Cách đo

- 15 điều đã vào `LexProof/Laws/` (5, 10, 12–21, 32–34). Câu lệnh giống hệt câu lệnh repo đưa cho LLM (chế độ bảng thuật ngữ, như các
  bản đã duyệt). Một câu trả lời mỗi điều, nhiệt độ 0, không chạy lại để chọn câu đẹp.
- Đáp án so sánh: bản dịch người duyệt đã chấp nhận (`eval/translate/*.json` có tên trong đầu module `Laws`). Đó là bản của Claude
  được Phong chấp nhận, **không** phải chân lý: «khác» có thể là model mở đọc khác nhưng vẫn đúng.
- Đo cho từng điều: JSON đọc được không; số phát hiện của `translate.check` (0 mới được dùng); số norm; số norm **giống** bản đã chấp
  nhận theo `compare` chặt và nới (cùng tính chất, hành vi, nguồn, điều kiện, ngoại lệ); thời gian.
- Tổng hợp: tỉ lệ điều qua `check`; tổng norm giống / tổng norm của bản đã chấp nhận (độ phủ) và / tổng norm model sinh (độ chính xác
  so với bản đã chấp nhận).

## Không kết luận được

- Không nói model đúng luật hay sai luật; chỉ nói giống hay khác bản đã duyệt.
- Câu lệnh có bảng thuật ngữ, mà bảng đã chứa các thuật ngữ lấy từ chính các điều này: model mở được lợi thế mà lần dịch đầu không có.
  So với Claude cũng phải chạy Claude với cùng câu lệnh hiện tại.
- Một lần chạy mỗi điều.

## Kết quả

`results.tsv` (mỗi lần chạy thêm dòng), câu trả lời thô ở `out/<model>/`.

### Lần 1: Qwen3.5-9B (`qwen3.5:9b`, Q4_K_M), không bật suy nghĩ, 2026-12-09

Chạy trên RTX 4050 Laptop 6 GB (một phần chạy CPU). Ghi chú: Điều 13 chạy riêng trước để đo thời gian (lần đầu hỏng vì đường dẫn
trong bộ đo, câu trả lời được sinh lại một lần duy nhất sau khi sửa); 14 điều còn lại chạy một lượt.

| Chỉ số | Giá trị |
|---|---|
| JSON đọc được | 15/15 |
| Qua `translate.check` | **4/15** (Điều 10, 16, 33, 34) |
| Norm giống bản đã duyệt (chặt = nới) | **2/77** (cả hai ở Điều 33); trên 4 điều qua `check`: 2/19 norm đã duyệt, 2/21 norm model sinh |
| Thời gian | 89–431 giây mỗi điều; tổng khoảng 57 phút |

Lỗi `check` hay gặp nhất (đếm theo loại): act không phải snake_case không dấu (17), dùng atom không có trong bảng hay đề xuất (10+),
đề xuất mục mới mà miền giá trị sai (7), đề xuất lại id đã có trong bảng (5), dẫn chiếu đơn vị không có (3), trích dẫn không nguyên văn.

Hai lỗi nghĩa đáng ghi (bản qua `check` vẫn sai):

- Điều 16: model mã hóa **nghĩa vụ phải bán** qua thương mại điện tử khi đủ điều kiện, đúng cách đọc mà bản đã duyệt ghi rõ là sai nghĩa
  (điều kiện để được bán, không phải nghĩa vụ bán).
- Điều 34: gần đúng nhưng đặt tên hành vi mới thay vì dùng id của bảng thuật ngữ (một id còn gõ sai), nên `compare` coi là khác.

Đọc: chưa fine-tune và không suy nghĩ, model này **chưa dùng được** làm cách dịch mặc định: 11/15 điều bị máy từ chối, và trong 4 điều
qua được thì có điều sai nghĩa. Chưa đo: chế độ suy nghĩ; Claude với cùng câu lệnh hiện tại (để có mốc so).

### Lần 2 (ghi trước khi chạy, 2026-12-09): như lần 1, thêm ràng buộc đầu ra bằng lược đồ JSON

Chỉ đổi **một** thứ so với lần 1: `--schema` (`pipeline/outschema.py`): hành vi, atom phải là snake_case không dấu; nguồn và khoản
để ngoài phải là đơn vị có thật của điều đang dịch; số hiệu, loại văn bản, số điều, bảng thuật ngữ cố định. Lược đồ được test là
nhận mọi bản đã duyệt (`pipeline/tests/test_outschema.py`). Câu lệnh, model, nhiệt độ, chế độ suy nghĩ (tắt) giữ nguyên.

Dự đoán: số điều qua `check` tăng (lỗi hình thức chiếm phần lớn lỗi lần 1); số norm giống bản đã duyệt tăng ít, vì lược đồ không sửa
lỗi nghĩa và không ép dùng id của bảng thuật ngữ (một tên snake_case mới vẫn hợp lệ theo lược đồ).

**Kết quả lần 2:**

| Chỉ số | Lần 1 | Lần 2 (lược đồ) |
|---|---|---|
| JSON đọc được | 15/15 | **12/15** |
| Qua `check` | 4/15 | **3/15** (Điều 10, 16, 19) |
| Norm giống bản đã duyệt | 2/77 | **10/77** (Điều 10: 5/6, Điều 19: 5/6) |
| Thời gian | 58 phút | 88 phút |

Dự đoán sai một nửa: số điều qua `check` **không** tăng. Nguyên nhân là lỗi của lược đồ (do AI viết repo), không phải của model:
ba câu trả lời (Điều 5, 14, 18) bị cắt giữa chừng vì model lặp sinh norm mới (Điều 14 tới norm «14.48» cho một khoản) tới hết ngữ
cảnh. Lược đồ v1 không giới hạn số norm, và cho «nhánh (…)» trong `references`, mà `check` không nhận. Lỗi còn lại chủ yếu là lỗi
lược đồ không chặn được: atom không có trong bảng hay đề xuất, atom bool có «value», trùng id norm, trích dẫn không nguyên văn.
Điều 16 vẫn mã hóa «bắt buộc bán» (sai nghĩa như lần 1).

### Lần 3 (ghi trước khi chạy, 2026-12-09): lược đồ v2

Đổi so với lần 2: `references` chỉ nhận đơn vị luật (không «nhánh», «tiêu đề»); giới hạn số norm và số mục để ngoài (3 × số đơn vị
của điều + 3), số dẫn chiếu mỗi norm (8), số giả định (30). Test: lược đồ v2 vẫn nhận mọi bản đã duyệt. Dự đoán: JSON đọc được
15/15; qua `check` nhiều hơn lần 2 nhưng vẫn dưới một nửa, vì lỗi atom không tồn tại cần bước 2 (vòng sửa theo `check`).

**Kết quả lần 3** (chạy làm hai đợt vì phiên làm việc bị ngắt: 11 điều rồi 4 điều; không điều nào chạy lại):

| Chỉ số | Lần 1 | Lần 2 (lược đồ v1) | Lần 3 (lược đồ v2) |
|---|---|---|---|
| JSON đọc được | 15/15 | 12/15 | **14/15** |
| Qua `check` | 4/15 | 3/15 | **3/15** (10, 16, 19) |
| Norm giống bản đã duyệt | 2/77 | 10/77 | **10/77** |
| Thời gian | 58 phút | 88 phút | 67 phút |

Dự đoán đúng một nửa: JSON đọc được tăng (vòng lặp ở Điều 14, 18 hết) nhưng chưa đủ 15/15, và số điều qua `check` không tăng.

- Điều 5 vẫn bị cắt: model sinh tới 45 norm (bản đã duyệt có 19), chạm giới hạn của lược đồ v2 (quá rộng cho điều dài), rồi hết
  ngữ cảnh 16 384 token. Lỗi cấu hình của bộ đo, không sửa giữa lần chạy.
- Lỗi lược đồ còn sót: mẫu «nhánh» cho mọi số khoản, điểm, nên model viết «Điều 14 khoản 1 điểm b nhánh (ii)», đơn vị không có (7 lần).
- Lỗi còn lại lược đồ không chặn được: atom không có trong bảng hay đề xuất, atom bool có «value», trùng id norm, đoạn dẫn chưa tính,
  trích dẫn không nguyên văn. Đây là việc của bước 2 (đưa phát hiện của `check` lại cho model).

Kết luận bước 1: lược đồ giúp **những điều qua được** khớp bản đã duyệt hơn (Điều 10, 19: 5/6 norm), nhưng một mình nó không tăng số
điều qua `check`. Việc tiếp: lược đồ v3 (mẫu «nhánh» chỉ trên đơn vị có thật, giới hạn số norm chặt hơn, ngữ cảnh lớn hơn cho điều
dài), rồi bước 2.

### Lần 4 (ghi trước khi chạy, 2026-12-09): lược đồ v3 + vòng sửa theo `check` (bước 1 hoàn chỉnh + bước 2)

Đổi so với lần 3: (a) lược đồ v3: «nhánh» chỉ trên khoản, điểm có thật; giới hạn số norm và mục để ngoài 2 × số đơn vị + 2;
(b) ngữ cảnh 32 768 token (lần 1–3: 16 384); (c) vòng sửa: nếu JSON không đọc được hay `check` có phát hiện, đưa lại cho model câu
trả lời trước và đúng danh sách phát hiện, tối đa 3 vòng (`localmodel.translate_with_repair`). Vòng sửa không tự sửa câu trả lời; chỉ
cho model xem bộ kiểm nói gì. Kết quả tính trên câu trả lời cuối; số phát hiện từng vòng ghi ở `out/.../rounds.tsv`.

Hai thay đổi (lược đồ v3, vòng sửa) chạy cùng một lần nên không tách được phần đóng góp của từng cái; phần của lược đồ v3 xem được
một phần qua số phát hiện ở vòng 0.

Dự đoán: JSON đọc được 15/15; qua `check` từ 8/15 trở lên; số norm giống bản đã duyệt tăng nhưng dưới 40/77, vì vòng sửa sửa lỗi
hình thức chứ không sửa cách đọc (Điều 16 nhiều khả năng vẫn «bắt buộc bán»). Thời gian 1,5–3 giờ.


**Kết quả lần 4** (2026-12-10, một đợt, không ngắt):

| Chỉ số | Lần 1 | Lần 2 (lược đồ v1) | Lần 3 (lược đồ v2) | Lần 4 (lược đồ v3 + sửa) |
|---|---|---|---|---|
| JSON đọc được | 15/15 | 12/15 | 14/15 | **15/15** |
| Qua `check` | 4/15 | 3/15 | 3/15 | **8/15** (10, 14, 16, 17, 18, 19, 33, 34) |
| Norm giống bản đã duyệt (chặt = nới) | 2/77 | 10/77 | 10/77 | **13/77** |
| Thời gian | 58 phút | 88 phút | 67 phút | **196 phút** |

Số phát hiện của `check` qua từng vòng (`out/qwen3.5_9b-think-off-schema-v3-repair3/rounds.tsv`):

| Điều | Vòng 0 | 1 | 2 | 3 | Thời gian (s) |
|---|---|---|---|---|---|
| 5 | 15 | 13 | 1 | 1 | 2451 |
| 10 | 0 | | | | 211 |
| 12 | 4 | 4 | 4 | 4 | 1904 |
| 13 | 5 | 5 | 5 | 5 | 548 |
| 14 | 0 | | | | 104 |
| 15 | 8 | 6 | 6 | 6 | 1335 |
| 16 | 0 | | | | 164 |
| 17 | 3 | 0 | | | 344 |
| 18 | 0 | | | | 171 |
| 19 | 0 | | | | 155 |
| 20 | 11 | 6 | 2 | 2 | 1065 |
| 21 | 4 | 4 | 4 | 4 | 824 |
| 32 | 9 | 9 | 9 | 9 | 1664 |
| 33 | 1 | 0 | | | 390 |
| 34 | 3 | 0 | | | 459 |

Dự đoán đúng ba trên bốn: JSON 15/15, qua `check` 8/15 (đúng ngưỡng), norm giống 13/77 (dưới 40). Sai về thời gian: 3 giờ 16 phút,
quá mức trên 3 giờ, vì mỗi vòng sửa của điều dài mất 6–10 phút trên máy này.

- Phần của lược đồ v3 (vòng 0): 5/15 điều qua ngay (lần 3: 3/15). Phần của vòng sửa: thêm 3 điều (17, 33, 34), mỗi điều chỉ cần
  một vòng. Tổng phát hiện giảm từ 63 (vòng 0) còn 31 (cuối).
- Vòng sửa dừng tiến bộ sau 1–2 vòng: ở Điều 5, 12, 13, 21, 32 câu trả lời vòng 3 giống hệt vòng 2 (cùng byte). Vòng thứ 3 không
  sửa thêm gì trong lần chạy này; giới hạn 2 vòng sẽ cho cùng kết quả với ít thời gian hơn.
- Lỗi còn lại ở 7 điều chưa qua (31 phát hiện): atom không có trong bảng thuật ngữ hay đề xuất (nhiều nhất, gồm cả `{"sit": "true"}`
  thay cho `"true"`), trích dẫn không nguyên văn (model rút gọn bằng «…» hay viết lại), atom bool thiếu «value», nhãn không có trong
  miền. Model thấy phát hiện nhưng không tự sửa được loại lỗi này.
- Điều 16 vẫn mã hóa «bắt buộc bán» (4 norm `obligation ban_ruou_bia`), như dự đoán: vòng sửa không sửa cách đọc. Điều 14, 16, 17,
  18 qua `check` nhưng 0 norm giống bản đã duyệt: qua `check` không có nghĩa là đúng.

Kết luận bước 2: vòng sửa có ích nhưng nhỏ (+3 điều) và chậm. Model 9B chạy trên máy này chưa dùng được làm cách dịch mặc định; bản
dịch của nó chỉ là bản nháp cho người duyệt. Việc tiếp là bước 3 (ví dụ mẫu và quy tắc từ quyết định của người duyệt), và giới hạn 2
vòng sửa.

### Lần 5 (ghi trước khi chạy, 2026-12-10): bước 3, ví dụ mẫu và quy tắc «lỗi hay gặp»

Đổi so với lần 4: (a) thêm vào cuối câu lệnh khối quy tắc `localmodel.STEP3_RULES` (A–F); (b) thêm 2 bản dịch đã duyệt của **điều
khác** làm ví dụ (`localmodel.examples_block`, bỏ chính điều đang dịch: thứ tự ưu tiên Điều 18, 34, 14, 20); (c) vòng sửa tối đa 2
(lần 4: 3). Đổi (c) không làm lệch so sánh: ở lần 4, kết quả sau vòng 2 trùng kết quả cuối ở cả 15 điều (`rounds.tsv`).
Lược đồ v3, ngữ cảnh 32 768, nhiệt độ 0, không suy nghĩ: giữ nguyên.

Câu lệnh: `python eval/localmodel/bench.py qwen3.5:9b --think off --schema --label v3 --repair 2 --fewshot 2 --rules`

**Giới hạn phải nói trước:** quy tắc A–D, F viết từ phát hiện của `check` ở lần 4 trên chính 15 điều này; quy tắc E viết từ cách
đọc của các bản dịch đã duyệt của chính 15 điều này (Điều 16, 18); ví dụ là điều khác nhưng cùng luật. Vì vậy kết quả lần 5 là
**lạc quan** (đo trong mẫu). Phép đo thật của bước 3 là trên văn bản thứ hai (B2), với tỉ lệ norm người duyệt chấp nhận. Phiếu duyệt
đã có của Luật 44 không có norm nào bị bác kèm lý do, nên «quy tắc từ quyết định của người duyệt» chưa có nguồn; quy tắc E là cách
đọc người duyệt đã chấp nhận, không phải lý do bác.

Dự đoán: JSON 15/15; qua `check` từ 10/15 trở lên; norm giống bản đã duyệt 20–35/77; Điều 16 thành lệnh cấm (quy tắc E) và có norm
giống bản đã duyệt; thời gian 2–3 giờ (câu lệnh dài hơn khoảng 7 000 ký tự, nhưng ít vòng hơn).

**Kết quả lần 5** (2026-12-10, một đợt):

| Chỉ số | Lần 1 | Lần 2 | Lần 3 | Lần 4 | Lần 5 (ví dụ + quy tắc) |
|---|---|---|---|---|---|
| JSON đọc được | 15/15 | 12/15 | 14/15 | 15/15 | **14/15** |
| Qua `check` | 4/15 | 3/15 | 3/15 | 8/15 | **9/15** (5, 14, 16, 17, 18, 19, 20, 33, 34) |
| Norm giống bản đã duyệt | 2/77 | 10/77 | 10/77 | 13/77 | **24/77** |
| Thời gian | 58 phút | 88 phút | 67 phút | 196 phút | **219 phút** |

Phát hiện của `check` qua từng vòng (`rounds.tsv`): Điều 5: 1 → 0; 10: 1 → 1 → 1; 12: 3 → 6 → 3; 13: 6 → 3 → 1; 14: 2 → 1 → 0;
15: 4 → 4 → 3; 17: 1 → 0; 20: 9 → 5 → 0; 32: 4 → 1 → 1; 16, 18, 19, 33, 34: 0 ngay vòng đầu. Điều 21: không có câu trả lời
(hết giới hạn 3 600 giây của một lần gọi ở vòng 0; không chạy lại).

Dự đoán đúng một trên năm: norm giống 24/77 (trong khoảng 20–35). Sai: JSON 14/15 (Điều 21 hết giờ), qua `check` 9/15 (dự đoán từ
10), Điều 16 **vẫn** là 4 norm `obligation ban_ruou_bia` dù có quy tắc E, thời gian 3 giờ 39 phút (dự đoán 2–3 giờ).

- Phần tăng lớn nhất là Điều 5 (điều dài nhất): qua `check` sau một vòng, 12/19 norm giống bản đã duyệt (lần 4: chưa qua).
- Lỗi còn lại đổi dạng: ở Điều 12 và 15 model dùng đúng id của bảng nhưng viết `{"sit": …}` cho atom là **tham số** (phải là
  `{"param": …}`), nên `check` báo «atom tình huống không tồn tại». Quy tắc C chưa nói tới tham số. Điều 13 vẫn chép nhãn
  «[đoạn dẫn, …]» vào «quote» dù có quy tắc D.
- Như đã nói trước, đây là đo trong mẫu, nên lạc quan; phép đo thật là văn bản thứ hai.

Kết luận bước 3: ví dụ mẫu giúp rõ về độ giống (13 → 24/77) nhưng ít về số điều qua `check` (8 → 9) và không sửa được cách đọc
sai của Điều 16. Model 9B trên máy này vẫn chưa đạt ngưỡng đề xuất cho cách dịch mặc định (≥ 12/15 qua `check`, ≥ 40/77 giống).

### Lần 6 trở đi (ghi trước khi chạy, 2026-12-10): model qua OpenRouter (API trả phí)

Mục đích: biết giới hạn ở lần 1–5 là do **model 9B** hay do **cách làm** (câu lệnh, lược đồ, vòng sửa). Gọi qua
`localmodel.generate_openrouter` (model ghi «openrouter:<id>»): nhiệt độ 0; lược đồ v3 gửi dạng structured output, thử chế độ
strict trước, nhà cung cấp từ chối thì một lần không strict (ghi ở `usage.tsv`, cột schema); chỉ nhà cung cấp không lưu, không
huấn luyện trên dữ liệu (`data_collection: deny`) và hỗ trợ định dạng yêu cầu (`require_parameters`). Key chỉ đọc từ biến môi
trường `OPENROUTER_API_KEY`. Chi phí do OpenRouter báo, ghi theo từng lần gọi ở `usage.tsv`; `--max-usd` (mặc định 2) dừng
trước điều kế tiếp khi vượt.

Cấu hình chung cho mọi model: như lần 5, đổi duy nhất **quy tắc v2** (quy tắc C nói thêm atom tham số dùng `param`):

`python eval/localmodel/bench.py openrouter:<id> --think off --schema --label v3 --repair 2 --fewshot 2 --rules 2`

Thứ tự chạy (rẻ → đắt), dừng khi một model đạt ngưỡng cách dịch mặc định (≥ 12/15 qua `check` **và** ≥ 40/77 norm giống):

1. `qwen/qwen3.5-9b` (đối chứng: cùng model với máy này). Dự đoán: qua `check` và độ giống trong khoảng ±2 điều, ±5 norm so
   với lần 5; lệch hơn thì cách gọi API hay lượng tử hóa làm lệch phép đo, và các lần sau phải so với đối chứng này chứ không
   với lần 5. Phần do quy tắc v2 không tách được khỏi phần do API: chấp nhận, vì mục đích là đối chứng cho các lần sau.
2. `openai/gpt-oss-120b`, `deepseek/deepseek-v4.1-flash`, `qwen/qwen3.8-27b`. Dự đoán: ít nhất một model đạt ≥ 12/15 qua
   `check`; độ giống 30–50/77.
3. Chỉ khi bước 2 chưa đạt ngưỡng: một model lớn (`anthropic/claude-sonnet-5.5` hoặc `openai/gpt-5.6-terra`).

**Thiên lệch đã biết:** 15 bản dịch đáp án đều do Claude soạn rồi người duyệt chấp nhận. Model Claude dễ «giống» đáp án vì
cùng văn phong. Không chọn model chỉ theo độ giống; nếu model Claude dẫn đầu thì kết quả đó được ghi kèm thiên lệch này, và
phép đo quyết định là tỉ lệ norm người duyệt chấp nhận trên văn bản thứ hai (91/2025/QH15).

Ước tính chi phí (giá OpenRouter ngày 2026-12-10, khoảng 0,8 triệu token vào, 0,2 triệu ra mỗi lần): bước 1 dưới 0,1 USD;
bước 2 khoảng 0,05–0,4 USD mỗi model; bước 3 khoảng 2–4 USD.

### Lần 7 (ghi trước khi chạy, 2026-12-10): lược đồ v4 «đóng» trên máy

Đổi so với lần 5 (cùng model Qwen3.5-9B trên máy, không suy nghĩ, 2 vòng sửa, 2 ví dụ):

- **Lược đồ v4** (`outschema.schema(..., closed=True)`): act chỉ là act của bảng thuật ngữ; atom tình huống chỉ là id của
  bảng, bool thì không có «value», enum thì «value» là đúng một nhãn của nó; tham số chỉ là id tham số của bảng (không viết
  được tham số bằng `sit`); không được đề xuất thuật ngữ mới (khoản cần thuật ngữ mới phải vào `not_encoded`); «quote» là
  nguyên văn chữ của đơn vị nguồn (một lựa chọn cho mỗi đơn vị). Đây đúng là các loại phát hiện `check` còn lại ở lần 4, 5.
  Test: mọi bản dịch đã duyệt, khi thay «quote» bằng chữ đơn vị và bỏ đề xuất (nay đã nằm trong bảng), vẫn hợp lược đồ và
  vẫn qua `check`. Ví dụ mẫu trong câu lệnh cũng được đổi như vậy.
- **Quy tắc v3** = v2 cộng G (không đề xuất thuật ngữ mới; cần thì để ngoài, nói rõ thuật ngữ gì) và H (quote là chữ đơn vị).
- **Giới hạn độ dài câu trả lời** 16 384 token (`NUM_PREDICT`): lần 5, Điều 21 chạy hết 1 giờ mà không trả lời.

Câu lệnh: `python eval/localmodel/bench.py qwen3.5:9b --think off --schema --closed --label v4 --repair 2 --fewshot 2 --rules 3`

Dự đoán: JSON đọc được 15/15; qua `check` từ 12/15 trở lên (các loại lỗi còn lại không viết được nữa; còn có thể sai: đoạn dẫn
chưa tính, trùng id, khoản vừa có norm vừa để ngoài); norm giống bản đã duyệt 20–35/77, có thể **thấp hơn** lần 5 nếu model
để ngoài nhiều khoản vì không được đề xuất thuật ngữ; Điều 16 vẫn sai nghĩa (lược đồ không sửa cách đọc); 2,5–3,5 giờ.
Lược đồ đóng chỉ dùng được khi bảng thuật ngữ đã đủ; với văn bản mới, bảng phải được duyệt trước (như 91/2025/QH15).

**Kết quả lần 7** (2026-12-11, một đợt):

| Chỉ số | Lần 4 | Lần 5 | **Lần 7** (lược đồ v4 đóng) |
|---|---|---|---|
| JSON đọc được | 15/15 | 14/15 | **15/15** |
| Qua `check` | 8/15 | 9/15 | **15/15** (14 điều ngay vòng đầu; Điều 13 sau một vòng) |
| Norm giống bản đã duyệt | 13/77 | 24/77 | **26/77** (Điều 5: 10/19; 32: 7/8; 10: 5/6; 33: 2/6) |
| Khoản để ngoài (`not_encoded`) | | | 9 |
| Thời gian | 196 phút | 219 phút | **103 phút** |

Dự đoán đúng: JSON 15/15, qua `check` ≥ 12/15, norm giống trong 20–35, Điều 16 vẫn sai nghĩa, không để ngoài quá nhiều (9 mục).
Sai: thời gian (103 phút, nhanh hơn dự đoán 2,5–3,5 giờ: không còn vòng sửa dài, câu trả lời có giới hạn độ dài).

**Qua `check` không có nghĩa là đúng.** Lược đồ đóng xóa hết lỗi hình thức, nên phần còn lại lộ rõ là lỗi **cách đọc**:
- Tính chất (cấm / bắt buộc / được phép) sai nhiều: Điều 12, 14, 15, 16, 17, 18 phần lớn hay toàn bộ là `obligation`, trong
  khi bản đã duyệt là `prohibition` (Điều 15: 4 cấm + 4 được phép). Đây là cùng lỗi «phải đáp ứng điều kiện X để làm Y» thành
  «bắt buộc làm Y» như Điều 16 ở mọi lần; quy tắc E không đủ.
- Điều 19: 6 norm đúng tính chất và hành vi nhưng mỗi norm lấy điều kiện là «HOẶC» của mọi loại địa điểm, thay vì đúng loại
  địa điểm của khoản mình: 0/6 giống (lần 5: 5/6).

Kết luận: với lược đồ v4, Qwen3.5-9B trên máy cho bản nháp **đúng hình thức** ở mọi điều, nhanh gấp đôi, nhưng **sai nghĩa** ở
khoảng một nửa số điều. Chưa đạt ngưỡng cách dịch mặc định (độ giống 26/77 < 40/77). Việc của người duyệt vẫn là đọc nghĩa
(phiếu có câu đọc lại, B4). Bước tiếp theo hợp lý là đo một model lớn hơn với cùng lược đồ v4 (OpenRouter, đã viết sẵn).

### Lần 8 (ghi trước khi chạy, 2026-12-11): mục «requirement» (lược đồ v5) và quy tắc v4

Vấn đề (lần 7, đo lại bằng `modality.py`): tính chất của model khớp bản đã duyệt ở **48/69** đơn vị, nhưng chỉ **5/20** ở sáu
điều 12, 14–18. Lỗi không nằm ở chữ: luật viết «X phải đáp ứng / phải bảo đảm / phải có Y» hay «điều kiện cấp phép X gồm Y»,
quy ước của bản đã duyệt đổi câu đó thành CẤM X khi thiếu Y (Điều 15 thêm CHO PHÉP X khi đủ Y), còn model đọc theo mặt chữ
thành `obligation`. Quy tắc E (lần 5, 7) nói đúng quy ước này bằng lời nhưng không có tác dụng. Một phép kiểm bằng từ khóa
(«cấm», «phải» trong chữ đơn vị) trên bản lần 7 đánh dấu 10/86 norm, phần lớn là báo nhầm: tính chất ở đây đến từ cách đọc
cả điều, không từ một từ. Hướng giải theo `docs/research.md#related-work` mục K (arXiv:2506.11068, 2601.09446): đừng bắt model tự làm
phép đổi logic; cho model viết đúng điều luật nói, rồi một bước cố định làm phép đổi.

Đổi so với lần 7 (cùng model, không suy nghĩ, 2 vòng sửa, 2 ví dụ, lược đồ đóng):

- **Lược đồ v5** (`outschema.schema(..., closed=True, requirement=True)`): ngoài norm thường, mỗi đơn vị còn cho một mục
  `{"modality": "requirement", "act": X, "context": C, "requirement": Y, "also_permits": bool, ...}`.
- **`outschema.compile_requirements`** (Python, cố định, không tin): mục đó thành `prohibition X khi C và không Y`, và nếu
  `also_permits` thì thêm `permission X khi C và Y` (id «.p»); ngoại lệ chỉ đi theo norm cấm. Kết quả vẫn qua `check` và người
  duyệt như mọi bản nháp. Test: bản đã duyệt của Điều 18, 16 khoản 1, 15 khoản 1 viết dưới dạng mục «requirement» dịch ra đúng
  từng norm đã duyệt; mọi bản đã duyệt dạng v4 vẫn hợp lược đồ v5.
- **Quy tắc v4** = v3, thay E (dùng mục «requirement» cho điều kiện của một hoạt động; «obligation» chỉ cho việc phải làm tự nó)
  và thêm I («không được», «cấm» là `prohibition`). Ví dụ Điều 18 trong câu lệnh được viết lại dưới dạng mục «requirement».
- Bộ đo ghi thêm `articleN.compiled.json` (bản sau khi dịch mục «requirement»); `check` và so sánh chạy trên bản này.

Câu lệnh: `python eval/localmodel/bench.py qwen3.5:9b --think off --schema --closed --requirement --label v5 --repair 2 --fewshot 2 --rules 4`
(cả 15 điều, để thấy cả phần đích lẫn phần không được làm xấu đi). Đo tính chất: `python eval/localmodel/modality.py <thư mục>`.

Dự đoán:
- Tính chất ở sáu điều đích: từ 5/20 lên **≥ 14/20**. Điều 14 («không được tài trợ») và Điều 12 khoản 2–3 («không thể hiện»,
  «không thực hiện») có thể vẫn sai nếu model không theo quy tắc I.
- Tính chất ở chín điều còn lại: **không giảm quá 2 đơn vị** so với lần 7 (43/49). Rủi ro: model dùng «requirement» cho cả
  nghĩa vụ thật (Điều 32–34: niêm yết, thu hồi, trách nhiệm), biến chúng thành cấm.
- Qua `check` ≥ 13/15; norm giống bản đã duyệt **28–40/77** (lần 7: 26/77): đúng tính chất chưa có nghĩa là đúng điều kiện.
- Thời gian 1,5–2,5 giờ (lược đồ lớn gấp đôi: Điều 15 khoảng 140 KB).

Nếu tính chất ở sáu điều đích không lên tới 14/20, kết luận là đổi dạng đầu ra không đủ với model 9B, và hướng tiếp là tách
hẳn bước chọn tính chất thành một câu hỏi riêng (arXiv:2601.09446) hoặc đo model lớn hơn.

**Kết quả lần 8** (2026-12-11, một đợt, 80 phút):

| Chỉ số | Lần 7 | **Lần 8** (v5 + quy tắc v4) | Dự đoán |
|---|---|---|---|
| JSON đọc được / qua `check` | 15/15 / 15/15 | **15/15 / 15/15** (Điều 13 sau một vòng) | ≥ 13/15 qua `check`: đúng |
| Tính chất đúng, sáu điều đích (12, 14–18) | 5/20 | **7/20** | ≥ 14/20: **sai** |
| Tính chất đúng, chín điều còn lại | 43/49 | **44/49** | không giảm quá 2: đúng |
| Tính chất đúng, tổng | 48/69 | **51/69** | |
| Norm giống bản đã duyệt | 26/77 | **26/77** | 28–40: **sai** |
| Thời gian | 103 phút | **80 phút** | 1,5–2,5 giờ: sai (nhanh hơn) |

Model dùng mục «requirement» **chỉ ở hai điều có tiêu đề «Điều kiện …»**: Điều 15 (10 mục, `also_permits` đúng) và Điều 16
(4 mục, nay 4/4 đúng tính chất). Ở các câu «phải bảo đảm / phải có» không nằm dưới tiêu đề như vậy (Điều 12 khoản 4, 5; 17;
18) model vẫn viết `obligation`; Điều 14 («không được tài trợ») vẫn là `obligation` với điều kiện "false", tức quy tắc I không
có tác dụng. Điều 12 khoản 2–3 («không thể hiện», «không thực hiện») xấu đi: 3/9 (lần 7: 5/9).

Lệch của cách đo (nói rõ, **không** thay số đã ghi trước): ở Điều 15 model đặt nguồn ở từng điểm (a, b, …), bản đã duyệt đặt
ở khoản, nên cách đo theo đơn vị tính 0/4 dù tính chất ở mỗi khoản đều đúng (cấm và được phép). Đo lại sau khi gộp điểm về
khoản (cách đo này đặt ra **sau** khi thấy kết quả, chỉ để tham khảo): sáu điều đích 10/15, tổng 51/56.

Kết luận: đổi dạng đầu ra giúp đúng ở chỗ chữ luật tự gọi tên «điều kiện» (Điều 15, 16), nhưng model 9B không tự nhận ra
một câu «phải …» là điều kiện của một hoạt động. Đúng như phương án đã ghi trước: bước tiếp là tách hẳn việc chọn tính chất
thành một câu hỏi riêng cho từng đơn vị (cấm / nghĩa vụ / điều kiện / cho phép), rồi khóa tính chất đó trong lược đồ khi viết
norm; hoặc đo model lớn hơn.

### Lần 9 (ghi trước khi chạy, 2026-12-11): tách bước chọn tính chất

Phương án dự phòng đã ghi ở lần 8. Hai bước, cùng model (Qwen3.5-9B trên máy, không suy nghĩ, nhiệt độ 0):

- **Bước 1** (`pipeline/modstep.py`, đo bằng `eval/localmodel/modstep_eval.py`): một câu hỏi riêng cho mỗi điều, chỉ hỏi loại
  quy định của từng đơn vị (đoạn dẫn, khoản, điểm): «cấm», «nghĩa vụ», «điều kiện», «điều kiện cấp phép», «cho phép», «không
  mã hóa». Mỗi đơn vị trả «ly_do» (một câu) rồi «loai». Lược đồ chỉ cho đúng các nhãn đó. Hướng dẫn định nghĩa từng nhãn bằng
  ví dụ **tự đặt, không lấy từ Luật 44** (test kiểm câu ví dụ không có trong văn bản). Giới hạn phải nói trước: hướng dẫn do AI
  viết sau khi đã thấy lỗi của lần 7, 8 trên chính 15 điều này, như quy tắc A–F; và một nhãn cho một đơn vị không nói được hai
  nhánh khác loại của cùng một khoản (Điều 32 khoản 5: nhánh (i) nghĩa vụ, nhánh (ii) cho phép), nên điểm tối đa là 68/69.
- **Bước 2** (`bench.py --locked`): như lần 8 (lược đồ v5, quy tắc v4, 2 vòng sửa, 2 ví dụ), nhưng lược đồ khóa mỗi đơn vị vào
  đúng loại bước 1 đã chọn: «cấm» / «nghĩa vụ» / «cho phép» chỉ cho norm thường với đúng tính chất đó; «điều kiện» / «điều
  kiện cấp phép» chỉ cho mục «requirement» với `also_permits` false / true; «không mã hóa» không cho norm nào. Nhãn bước 1 đọc
  từ tệp, nên bước 2 dùng đúng nhãn đã đo.

Cách đo bước 1: một đơn vị đã duyệt khớp khi các tính chất mà nhãn đại diện («điều kiện» = cấm; «điều kiện cấp phép» = cấm +
cho phép) bằng đúng tập tính chất của các norm đã duyệt ở đơn vị đó (nhánh tính theo đơn vị của nó). Mốc so: lần 7 48/69,
lần 8 51/69 (sáu điều đích 5/20, 7/20).

Câu lệnh:
`python eval/localmodel/modstep_eval.py qwen3.5:9b` rồi
`python eval/localmodel/bench.py qwen3.5:9b --think off --schema --closed --requirement --locked eval/localmodel/out/qwen3.5_9b-modstep --label v5 --repair 2 --fewshot 2 --rules 4`
và `python eval/localmodel/modality.py <thư mục bước 2>`.

Dự đoán:
- Bước 1: **≥ 55/69** đơn vị đúng, sáu điều đích **≥ 13/20**; dưới 10 phút cho 15 điều. Chỗ dễ sai nhất: Điều 33 (trách nhiệm
  của người đứng đầu: nghĩa vụ hay không mã hóa) và Điều 12 khoản 4, 5 (điều kiện hay nghĩa vụ).
- Bước 2: tính chất (`modality.py`) **không thấp hơn bước 1 quá 3 đơn vị** (lược đồ khóa, chỉ còn lệch do nguồn đặt ở điểm thay
  vì khoản như Điều 15 lần 8); qua `check` ≥ 13/15 (khóa có thể ép một khoản «không mã hóa» mà bản duyệt có norm, khi đó
  model phải để ngoài); norm giống **26–38/77**; 1–2 giờ.
- Nếu bước 1 dưới 50/69 thì bước 2 không đáng chạy: model 9B không phân loại được, và hướng tiếp là model lớn hơn.

**Kết quả lần 9** (2026-12-11/12, một đợt mỗi bước, không ngắt; nhãn bước 1 ở `out/qwen3.5_9b-modstep/`):

| Chỉ số | Lần 8 | **Lần 9** | Dự đoán |
|---|---|---|---|
| Bước 1: nhãn đúng, tổng / sáu điều đích | | **65/69 / 17/20**, 9,5 phút | ≥ 55, ≥ 13, < 10 phút: đúng cả ba |
| Bước 2: JSON đọc được / qua `check` | 15/15 / 15/15 | **15/15 / 15/15** | ≥ 13/15 qua `check`: đúng |
| Bước 2: tính chất đúng, tổng | 51/69 | **50/69** (thấp hơn bước 1 15 đơn vị) | không thấp hơn bước 1 quá 3: **sai** |
| Bước 2: tính chất đúng, sáu điều đích | 7/20 | **7/20** | |
| Norm giống bản đã duyệt (chặt / nới) | 26/77 / 26/77 | **24/77 / 25/77** | 26–38: **sai** |
| Thời gian bước 2 | 80 phút | **103 phút** | 1–2 giờ: đúng |

Bước 1 sai 4 đơn vị: Điều 12 khoản 4, 16 khoản 3, 17 khoản 1 (cả ba gán «nghĩa vụ», bản duyệt là điều kiện) và Điều 32 khoản 5
nhánh (ii) (giới hạn một nhãn một đơn vị đã nói trước). Dự đoán chỗ dễ sai chỉ trúng Điều 12 khoản 4; Điều 33 đúng hết.

Vì sao bước 2 mất 15 đơn vị (phân tích **sau** khi thấy kết quả, không thay số đã ghi trước). Xếp 19 đơn vị sai:
- **3 sai tính chất**, cả 3 đúng là chỗ bước 1 gán sai (12.4, 17.1, 32.5(ii)). Ở mọi đơn vị model **có viết** norm, tính chất
  đúng như nhãn: khóa lược đồ làm đúng việc của nó.
- **8 bị đẩy vào `not_encoded`** dù nhãn là «cấm»: Điều 12 khoản 2–3 (7 đơn vị; lý do model ghi: «không có act cụ thể trong
  bảng thuật ngữ cho nội dung quảng cáo X», trong khi bản duyệt dùng `quang_cao_ruou_bia` với atom về nội dung) và Điều 16
  khoản 3. Lược đồ khóa **mục norm**, nhưng không khóa danh sách `not_encoded`, nên đó là lối thoát.
- **8 lệch cấp nguồn**: model đặt nguồn ở khoản khi bản duyệt tách nhánh (Điều 33 khoản 1, 3a; 34 khoản 1), hoặc ở điểm khi bản
  duyệt đặt ở khoản (Điều 15, như lần 8). Tính chất ở các đơn vị đó đều đúng. Gộp điểm về khoản như ở lần 8: 53/69, sáu điều
  đích 10/20 (lần 8 đo cùng cách: 55/69, 11/20).
- Không đơn vị nào bị bỏ mà không ghi lý do (lần 8: 2).

Hành vi quyết định giống bản duyệt (`semeq.py`, thước đo đặt sau lần 8): **20/48**, sáu điều đích 0/9.

Kết luận: tách bước chọn tính chất cho nhãn tốt (65/69), và khóa giữ đúng nhãn ở chỗ model viết norm; nhưng phép đo cuối
không lên vì model né sang `not_encoded` và đặt nguồn khác cấp. Việc tiếp theo (chưa chạy, phải ghi trước như mọi lần): khi
khóa, chỉ cho `not_encoded` nhận các đơn vị bước 1 gán «không mã hóa», và bắt mỗi đơn vị có nhãn khác phải có ít nhất một mục
với đúng nguồn đó. Còn lỗi cấp nguồn (khoản / điểm / nhánh) là lỗi của cách đo nhiều hơn của model; nên đo thêm theo hành vi
(`semeq`) thay vì theo đơn vị.

### Thước đo thêm sau lần 8: hành vi quyết định giống (`semeq.py`, không ghi trước)

`pipeline/semdiff.py` so hai bản dịch theo **việc chúng quyết định**: với mỗi hành vi, trong mọi tổ hợp giá trị của các atom hai
bên dùng, tập tính chất áp dụng có như nhau không (arXiv:2605.25186). Không xét ràng buộc giữa các atom, nên một khác biệt có
thể nằm ở tình huống không thể xảy ra; công cụ in ví dụ để người đọc. Đây là thước đo đặt ra **sau** lần 8, không thay các số
đã ghi trước; đo lại trên các lần cũ để có mốc:

| Lần | Hành vi quyết định giống bản đã duyệt | Sáu điều đích |
|---|---|---|
| 5 | 23/48 | 0/9 |
| 7 | 23/48 | 0/9 |
| 8 | 21/48 | 0/9 |
| 9 (bước 2) | 20/48 | 0/9 |

Ví dụ lần 8, Điều 16: tính chất đúng cả 4 khoản nhưng model bỏ bối cảnh «bán qua thương mại điện tử», nên cấm cả việc bán
thường khi thiếu điều kiện (15/32 tình huống khác). Đúng tính chất là cần nhưng chưa đủ: điều kiện mới quyết định.

### Lần 10 (ghi trước khi chạy, 2026-12-12): bất đồng giữa các lần trả lời có chỉ ra chỗ sai không

Câu hỏi: với một văn bản mới (chưa có bản duyệt), máy có tự biết chỗ nào bản nháp dễ sai để người duyệt đọc kỹ không? Theo
arXiv:2608.30258, 2608.05439, 2605.13817: cho model trả lời nhiều lần, chỗ các câu trả lời **quyết định khác nhau** là chỗ
đáng ngờ. LexProof so được hai câu trả lời **chính xác** trên mọi tình huống (`semdiff`), không cần LLM chấm.

Cách làm: bản gốc là bước 2 của lần 9 (nhiệt độ 0). Chạy lại đúng câu lệnh đó với `--temperature 0.7 --seed 1` (cùng nhãn bước
1). Với mỗi hành vi của bản đã duyệt: «bất đồng» khi hai câu trả lời quyết định khác nhau cho nó; «đúng» khi bản gốc quyết định
như bản đã duyệt (`eval/localmodel/disagree.py`). Bảng 2×2 theo hành vi. Một mẫu thứ hai (`--seed 2`) chỉ chạy nếu còn giờ
trước 03:30; nếu có thì báo riêng, không thay số của một mẫu.

Thử công cụ trước khi chạy (không phải phép đo, chỉ để biết công cụ chạy): dùng lần 8 làm «bản gốc» và lần 7 làm «mẫu» (hai câu
lệnh khác nhau, không phải hai mẫu): 18 hành vi bị đánh dấu thì 17 sai; bắt được 17/27 hành vi sai.

Dự đoán (một mẫu): trong các hành vi bị đánh dấu, **≥ 70%** là sai; bất đồng bắt được **≥ 40%** số hành vi sai; tỉ lệ đúng ở
nhóm đồng thuận cao hơn ở nhóm bất đồng. Giới hạn: khoảng 48 hành vi, một mẫu, cùng model; lỗi tương quan giữa các mẫu
(arXiv:2610.30059) làm bất đồng bỏ sót những chỗ model sai **một cách nhất quán**.

Câu lệnh: `python eval/localmodel/bench.py qwen3.5:9b --think off --schema --closed --requirement --locked eval/localmodel/out/qwen3.5_9b-modstep --label v5 --repair 2 --fewshot 2 --rules 4 --temperature 0.7 --seed 1`,
rồi `python eval/localmodel/disagree.py <thư mục lần 9 bước 2> <thư mục mẫu>`.

### Lần 11 (ghi trước khi chạy, 2026-12-12): bắt phủ từng khoản, đóng lối `not_encoded`

Sửa đúng hai chỗ lần 9 thua (xem phần phân tích sau kết quả lần 9), không đổi gì khác: cùng nhãn bước 1
(`out/qwen3.5_9b-modstep/`), cùng câu lệnh bước 2, thêm `--cover` (`outschema.schema(..., cover=True)`):
- mỗi khoản có ít nhất một đơn vị bước 1 gán loại quy định (không phải «không mã hóa») **phải** có ít nhất một mục, nguồn đặt ở
  khoản đó hoặc một điểm / nhánh của nó, tính chất vẫn khóa theo nhãn. Ollama bỏ qua `prefixItems` và `contains` (thử trực tiếp:
  lược đồ đòi `["A","B",…]` mà model trả `["Z","Z","Z"]`), nên câu trả lời đổi dạng: `norms_by_clause` là một đối tượng, mỗi khoản
  một danh sách bắt buộc (`minItems` 1); `compile_requirements` trải phẳng lại thành `norms` trước `check`;
- `not_encoded` chỉ nhận các đơn vị bước 1 gán «không mã hóa» (hoặc không có nhãn: tiêu đề, đoạn dẫn không nhãn).

Giới hạn nói trước: lần này tin nhãn bước 1 hoàn toàn, nên ba đơn vị bước 1 gán sai (12.4, 16.3, 17.1) vẫn sai, và một khoản bước 1
gán nhầm là quy định sẽ bị ép có norm (có thể thành norm thừa). Lệch cấp nguồn (nhánh / điểm / khoản) không được sửa ở đây.

Câu lệnh: `python eval/localmodel/bench.py qwen3.5:9b --think off --schema --closed --requirement --locked eval/localmodel/out/qwen3.5_9b-modstep --cover --label v5 --repair 2 --fewshot 2 --rules 4`,
rồi `modality.py`, `semeq.py` trên thư mục đó.

Dự đoán: tính chất **≥ 55/69**, sáu điều đích **≥ 13/20** (lần 9: 50/69, 7/20); qua `check` ≥ 13/15; norm giống ≥ 27/77 (lần 9:
24/77); hành vi quyết định giống ≥ 22/48 (lần 9: 20/48); 1,5–2,5 giờ. Nếu tính chất lên mà hành vi quyết định giống không lên thì
chỗ nghẽn đã chuyển hẳn sang điều kiện, và bước tiếp là đo trên model lớn hơn chứ không thêm ràng buộc lược đồ.

Sửa trước khi có số đo (2026-12-12): lần chạy đầu bị bỏ sau Điều 5, vì một lỗi của lược đồ chứ không phải kết quả. Khi thay
`norms` bằng `norms_by_clause`, mục mới bị dời xuống cuối danh sách thuộc tính, mà Ollama viết các khóa theo thứ tự đó; model
viết `not_encoded` trước và lập luận trong một «reason» tới hết 16 384 token (vòng 0), vòng sửa mới ra câu trả lời. Như vậy là đổi
hai thứ so với lần 9, trái với «không đổi gì khác». Đã sửa (mục mới ở đúng chỗ của `norms`, có test), xóa kết quả lần đầu và
chạy lại từ đầu. Ollama cũng đã tự lên 0.40.21 → 0.40.22 trước lần này (cùng tệp model `56671c2ab938`).

**Kết quả lần 10** (2026-12-12, một mẫu `--temperature 0.7 --seed 1`, không chạy mẫu thứ hai):

Sự cố: ở mẫu, Điều 5 mất 6393 giây rồi trả JSON hỏng (máy có lẽ đã ngủ giữa chừng: đồng hồ chạy qua giờ tắt máy hẹn trước mà máy
không tắt), nên mẫu **không có câu trả lời cho Điều 5**. `disagree.py` coi mọi hành vi của Điều 5 là «bất đồng». Ghi cả hai số;
số ghi trước là số đầu, số bỏ Điều 5 đặt ra **sau** khi thấy sự cố.

| | Theo cách ghi trước (15 điều) | Bỏ Điều 5 (14 điều, sau sự cố) | Dự đoán |
|---|---|---|---|
| Hành vi bị đánh dấu là sai | 22/35 (63%) | 16/20 (80%) | ≥ 70%: **sai** / đúng |
| Hành vi sai bị bắt | 22/28 (79%) | 16/21 (76%) | ≥ 40%: đúng / đúng |
| Tỉ lệ đúng: đồng thuận / bất đồng | 7/13 (54%) / 13/35 (37%) | 7/12 (58%) / 4/20 (20%) | đồng thuận cao hơn: đúng / đúng |

Bản mẫu tự nó kém bản nhiệt độ 0: tính chất 38/69 (đích 13/20), hành vi quyết định giống 11/48. Đọc: trên 14 điều có đủ hai câu
trả lời, chỗ hai lần trả lời quyết định khác nhau đúng là chỗ đáng đọc kỹ (4/5 chỗ bị đánh dấu là sai), và bỏ sót 5 hành vi sai mà
model sai giống nhau cả hai lần. Một mẫu, khoảng 48 hành vi, cùng bộ điều đã dùng để sửa: chỉ là tín hiệu, chưa phải kết luận.

**Kết quả lần 11** (2026-12-12, lần chạy lại sau khi sửa thứ tự thuộc tính, một đợt, 103 phút):

| Chỉ số | Lần 9 | **Lần 11** | Dự đoán |
|---|---|---|---|
| JSON đọc được / qua `check` | 15/15 / 15/15 | **15/15 / 15/15** (mọi điều qua ngay vòng 0) | ≥ 13/15: đúng |
| Tính chất đúng, tổng | 50/69 | **54/69** | ≥ 55: **sai** (thiếu 1) |
| Tính chất đúng, sáu điều đích | 7/20 | **15/20** | ≥ 13: đúng |
| Norm giống bản đã duyệt (chặt / nới) | 24/77 / 25/77 | **20/77 / 23/77** | ≥ 27: **sai** |
| Hành vi quyết định giống (`semeq`) | 20/48 | **17/48** (đích 0/9) | ≥ 22: **sai** |
| Thời gian | 103 phút | **103 phút** | 1,5–2,5 giờ: đúng |
| Đơn vị có norm mà bản duyệt không có | 20 | 25 | |

Lối thoát `not_encoded` đã đóng: Điều 12 từ 1/9 lên 6/9, Điều 15 từ 1/4 lên 4/4 (model không còn tách điểm). 15 đơn vị còn
sai: 3 sai tính chất, đúng ba chỗ bước 1 gán sai (12.4, 17.1, 32.5(ii)); còn lại gần như toàn là lệch cấp nhánh (model đặt ở khoản,
bản duyệt tách «nhánh (i)/(ii)»: Điều 12.3c, 32.5, 32.6, 33.1, 33.3a, 34.1), tính chất ở các khoản đó đúng.

Theo điều đã ghi trước: tính chất lên (50 → 54, đích 7 → 15) mà hành vi quyết định giống **không lên** (20 → 17), nên chỗ nghẽn
đã chuyển hẳn sang **điều kiện** (atom nào, ghép thế nào). Không thêm ràng buộc lược đồ nữa cho model 9B; bước tiếp là đo trên model
lớn hơn (OpenRouter, chờ key; hoặc GPU lớn trên Kaggle), giữ nguyên bước 1 + `--cover`.
