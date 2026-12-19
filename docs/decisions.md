# LexProof — Quyết định kiến trúc (ADR)

Mọi ADR nằm trong tệp này, mỗi ADR một mục có neo `#adr-NNNN`. ADR mới: thêm một mục ở cuối và một dòng trong mục lục; không tạo tệp mới.

<a id="muc-luc"></a>

## Quyết định kiến trúc (ADR)

Khuôn **MADR**. Mỗi quyết định một mục, số tăng dần, không sửa nội dung cũ —
muốn đổi thì thêm ADR mới và đánh dấu cái cũ là superseded.

Mỗi ADR có hai trạng thái khác nhau, đừng lẫn:

- **Status** — trạng thái của *quyết định*: `Accepted`, `Proposed`,
  `Superseded`.
- **Trạng thái cài đặt** — trạng thái của *code*: `Implemented`, `Planned`,
  `Open`.

Một quyết định có thể `Accepted` mà vẫn `Planned`: đã chốt làm, chưa viết code.

### Đã cài (Implemented)

| ADR | Quyết định |
|---|---|
| [0001](#adr-0001) | Cặp modality xung đột: obligation~prohibition và permission~prohibition; **không** obligation~permission |
| [0002](#adr-0002) | `Cond` là cây cú pháp; `eval` trả `Option Bool`, `none` = dị dạng |
| [0003](#adr-0003) | Khái niệm mở là tham số hữu hạn `P`, mỗi khái niệm một `Bool`, tính vào ngân sách |
| [0004](#adr-0004) | `act` là id mờ từ glossary, không có cấu trúc |
| [0005](#adr-0005) | Ngoại lệ đổi *khi nào* áp dụng; ưu tiên giải quyết hai norm *cùng* áp dụng; không lex specialis ngầm |
| [0006](#adr-0006) | Hoãn chủ thể và thời gian; `S` do người gọi cung cấp |
| [0007](#adr-0007) | Giữ `docId`, `docType`, `effective` trong `SourceId` cho Level 2 |
| [0008](#adr-0008) | Xung đột có điều kiện được báo riêng, kèm tên tham số |
| [0009](#adr-0009) | Miền hữu hạn, không Mathlib, tự viết lớp `Finite` |
| [0010](#adr-0010) | Axiom theo whitelist; chỉ `decide`; cấm `native_decide`, `bv_decide`, `sorryAx` |
| [0012](#adr-0012) | Chỉ Level 1; Level 2 về sau |
| [0013](#adr-0013) | `resolved` chỉ đúng khi **đúng một** norm override norm kia (XOR); override lẫn nhau là finding chu trình; `Audit.resolutions` ghi norm thắng |
| [0014](#adr-0014) | So cặp **không thứ tự**, mỗi cặp một lần, bỏ cặp khác `act`; ID trùng là finding |
| [0015](#adr-0015) | Ngữ nghĩa (a) cho hai nhãn, **có định lý đặc trưng**: `conflict_all_params`, `conditionalConflict_split` |
| [0017](#adr-0017) | Validator chạy trước bộ kiểm; `unknown` chỉ còn là chốt fail-closed. `analyze` là điểm vào duy nhất; search nằm trong `LexProof.Internal` |
| [0021](#adr-0021) | `Atoms.valid` loại các cặp `(π, s)` không thể xảy ra; mọi định lý nói rõ "trên phần valid"; `Scope` ghi số điểm bị loại trên tổng. **`valid` nằm trong trust base** |

### Đã cài một phần (Planned phần còn lại)

| ADR | Đã có | Còn thiếu |
|---|---|---|
| [0011](#adr-0011) | Tách `LexProof/` khỏi `pipeline/`; LLM sinh dữ liệu chứ không sinh mã | Cơ chế cưỡng chế phê duyệt; `Laws/` có một mô-đun **nháp chưa duyệt** (`AlcoholSale`), chỉ có docstring làm cờ |
| [0016](#adr-0016) | Danh mục tham chiếu đã là **tham số** của `validate`, và tham chiếu treo đã bị bắt | Danh mục chưa do segmenter sinh, chưa có bước duyệt, chưa ghi vào `Scope`; chưa phân biệt "treo" với "trỏ tới phần chưa mã hóa" |
| [0018](#adr-0018) | `Scope.validExcluded`/`validTotal` nói **bao nhiêu** điểm bị loại trên tổng; `Scope.docId` là `Option` và danh sách lẫn văn bản là finding | `Scope` chưa liệt kê **tên** tham số khái niệm mở, chưa nói *điểm nào* bị `valid` loại, chưa có trạng thái duyệt, chưa có danh sách điều khoản bỏ qua |
| [0022](#adr-0022) | Bảng atom + phép gán, finding của bảng, kiểm theo cặp không ràng buộc và `analyzeP` (tầng **bổ sung**, không sửa `Atoms`/`Finite`/`analyze`) | Chưa: ràng buộc trong bộ kiểm, `Scope` và D23 mới, bảng thật, thay hẳn `Atoms S P` (khẳng định rộng vẫn mở) |
| [0023](#adr-0023) | Báo cáo chỉ do lệnh sinh; mỗi kết quả chính nêu định lý kernel hoặc «chưa có định lý kernel cho kết quả này» |
| [0027](#adr-0027) | Bảng thuật ngữ dùng chung cho act và atom (FR2), gộp theo id, chặn thuật ngữ chưa duyệt |
| [0028](#adr-0028) | Norm suy ra (cách đọc luật không viết thẳng), kiểm riêng một lần thứ hai, không đổi kết luận về chữ luật |
| [0029](#adr-0029) | Cạnh kéo theo giữa các hành vi (suy ra trong Lean, có chứng minh), duyệt theo nhu cầu; module gộp `Law44`; phiếu không mất hiệu lực khi bảng thuật ngữ chỉ thêm mục |
| [0030](#adr-0030) | Dấu hiệu lỗi soạn thảo (norm chết, norm thừa, ngoại lệ không kích hoạt) bằng chứng nhân do công cụ tìm, kernel kiểm; mở rộng phạm vi Level 1 ở mức Should |
| [0031](#adr-0031) | Thu gọn yêu cầu cho bản đồ án: FR4 Won't; FR5 đạt ở mức bộ in tất định; N5, N8, N9 xuống Should |
| [0032](#adr-0032) | Mở Level 2 (thứ bậc, thời gian, dẫn chiếu chéo); thêm nghị định hướng dẫn Luật 44 và một luật khác lĩnh vực; kết quả Level 2 là ứng viên đến khi có định lý liên kết |
| [0033](#adr-0033) | Dịch theo lô qua API; ranh giới tin cậy và bước duyệt không đổi; ghi model, prompt, tham số để tái lập |
| [0034](#adr-0034) | Trọng tâm là kiểm chứng và đề xuất sửa: sửa bản mã hóa có chứng minh S1–S4 (mở lại FR4), đề xuất sửa văn bản có chứng minh (FR15); chatbot chỉ là giao diện, sau Level 2 |
| [0035](#adr-0035) | Định nghĩa Level 2 (Accepted): câu hỏi tại thời điểm và tình huống, đầu vào có nguồn, quy tắc M1–M4, phát hiện X1–X7, ba định lý L2-a/b/c, điều kiện «Level 2 xong» |
| [0036](#adr-0036) | Thiết kế `Core` cho Level 2 (Accepted): lớp bọc `DocNorm` quanh `Norm` không đổi, khoảng hiệu lực theo đơn vị, quan hệ có nguồn (thêm `authorizesOverride`, ưu tiên có phạm vi), lát cắt thời gian, thứ tự M3 > M4a > M1 > M2, M4b → X4; bước S1–S4 |
| [0037](#adr-0037) | Tạm ngừng một phần của đơn vị (Accepted): quan hệ `suspendsPart`, cách đọc là phép thay atom có duyệt; thiếu cách đọc ⇒ không biết |
| [0038](#adr-0038) | Thiết kế sửa bản mã hóa (b) và đề xuất sửa văn bản (c), Level 1 (Proposed): so sánh phiên bản có chứng minh, kiểm tăng dần, S1–S4 thành một hàm kiểm có định lý, toán tử C1–C8 không xếp hạng |
| [0039](#adr-0039) | Hệ thống web chạy trên máy (Accepted): tải văn bản lên, tách, dịch (dán tay hoặc model mở qua Ollama), kiểm, Lean bản nháp, duyệt trên web; fine-tune để sau |
| [0040](#adr-0040) | Hỏi bằng lời qua Qwen3.5-9B trên web (Accepted): model chỉ đổi câu hỏi thành sự kiện trong bảng đã duyệt, người dùng xác nhận, câu trả lời tất định do kernel tính; trang đọc kết quả; thay phần «chatbot sau Level 2» của ADR-0034 |
| [0042](#adr-0042) | Tài khoản, vai trò và nhật ký thao tác cho web (Accepted): mật khẩu băm scrypt, phiên bằng cookie HttpOnly lưu sha256, ba vai hỏi / duyệt / quản trị, người duyệt lấy từ tài khoản, mỗi người chỉ thấy câu hỏi của mình và câu hỏi tự xóa sau 90 ngày; bắt buộc khi mở ra ngoài 127.0.0.1 |
| [0041](#adr-0041) | Web vận hành được (Accepted): SQLite của Python lưu việc nền và lịch sử câu hỏi, hàng đợi có giới hạn, việc dở thành «bị ngắt», log ra tệp, `/healthz`, cấu hình qua tham số và biến môi trường; mặc định vẫn chỉ 127.0.0.1, mở ra mạng cần `--allow-remote` và chưa có đăng nhập |
| [0026](#adr-0026) | Đưa bản dịch đã duyệt vào `Laws` qua phiếu ghim sha256; module có định lý kernel; build hỏng thì hoàn tác |
| [0025](#adr-0025) | Một lệnh cho đường nháp: gộp bản dịch đã kiểm, chạy Lean, báo cáo nháp vào `eval/run/` |
| [0024](#adr-0024) | Bước dịch dán tay: LLM trả JSON, `check` từ chối bịa trích dẫn và khoản bị bỏ, bản nháp Lean nằm ngoài `Laws` |

### Chưa quyết định (Open / Proposed)

| ADR | Câu hỏi |
|---|---|
| [0019](#adr-0019) | Dịch ngược bằng LLM hay renderer tất định? Khuynh hướng: **tất định**, vì LLM có lỗi tương quan với bước dịch xuôi |
| [0020](#adr-0020) | Cho phép phép tìm kiếm chạy đã biên dịch, nhưng mọi kết luận "đã kiểm chứng" phải có chứng chỉ kernel kiểm. Điểm cốt lõi: **chỉ khẳng định tồn tại có chứng chỉ nhỏ**; khẳng định nhất quán thì không, nên không được lợi gì |

### Thứ tự phụ thuộc giữa các việc còn lại

```mermaid
flowchart LR
    LAWS[["module Laws đầu tiên"]]
    A0016[0016 danh mục từ segmenter] --> LAWS
    A0019[0019 dịch ngược] --> REV[["quy trình duyệt"]]
    REV --> A0018[0018 Scope đầy đủ]
    REV --> A0011[0011 cưỡng chế phê duyệt]
    A0011 --> LAWS
    A0020[0020 chứng chỉ kernel] --> SCALE[["văn bản vượt trần quy mô (≈ 17–26 nghìn điểm mỗi module, N8)"]]
    CERT[["FR11 Cert tự động"]] --> LAWS

    style LAWS fill:#1168bd,stroke:#0b4884,color:#fff
    style CERT fill:#d33,stroke:#911,color:#fff
```

Việc chặn gần nhất không còn là chứng minh mà là **quy trình**: `Laws` cần cơ
chế phê duyệt (0011) và `Cert` tự động (FR11). ADR-0020 chỉ cấp thiết khi một
văn bản thật vượt trần quy mô.

<a id="adr-0001"></a>

## ADR-0001: Cặp modality nào được coi là xung đột

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0005](#adr-0005), FR6, FR7

### Bối cảnh

Logic deontic có nhiều cách xử lý quan hệ giữa ba modality. Cặp
obligation–prohibition là mâu thuẫn hiển nhiên. Hai cặp còn lại thì phải chọn:

- **permission–prohibition**: chỉ xung đột nếu coi "được phép" là *cho phép
  mạnh* (một sự bảo đảm), không phải chỉ là "không bị cấm".
- **obligation–permission**: "phải làm X" và "được làm X" cùng tồn tại thì
  không có gì sai; cái sau chỉ yếu hơn cái trước.

Nếu chọn sai, bộ kiểm sẽ báo nhiễu (false positive) hoặc bỏ sót.

### Quyết định

Coi là xung đột: **obligation ~ prohibition** và **permission ~ prohibition**.
**Không** coi obligation ~ permission là xung đột.

Quan hệ này **đối xứng** và **phản xạ-sai** (không modality nào xung đột với
chính nó).

### Hệ quả

**Tốt**
- Văn bản cho phép tường minh một việc rồi chỗ khác lại cấm chính việc đó sẽ bị
  phát hiện — đây là một dạng lỗi lập pháp thật.
- Tính phản xạ-sai làm cho việc so cặp `(n, n)` trong `cands` trở nên vô hại,
  nên bản cài đặt hiện tại không cần lọc cặp tự-ghép.

**Xấu**
- Phụ thuộc vào giả định "cho phép mạnh". Nếu một văn bản dùng "được phép" chỉ
  theo nghĩa "không bị cấm", sẽ có báo nhiễu, và phải sửa bằng ngoại lệ hoặc ưu
  tiên tường minh.
- Hai nghĩa vụ *trái nhau về nội dung* (phải làm X trước ngày 1, phải làm X sau
  ngày 10) **không** bị bắt, vì cả hai đều là obligation. Việc đó cần mô hình
  nội dung hành vi, mà [ADR-0004](#adr-0004) chủ động
  không làm.
- Tính phản xạ-sai đang *gánh* một việc mà nó không nên gánh: nếu sau này mở
  rộng để bắt hai obligation trái nhau, cặp `(n, n)` sẽ báo nhầm ngay. Xem
  [ADR-0014](#adr-0014).

### Kiểm chứng

Review (quyết định có tính pháp lý, người duyệt xác nhận) + Proof (bảng là một
hàm toàn phần, kiểm được bằng `decide`).

### Trong code

`Incompatible : Modality → Modality → Bool` trong `LexProof/Core/Norm.lean`.
Được dùng trong `Conflict` và `conflictsAt` ở `LexProof/Verify/Conflict.lean`.

<a id="adr-0002"></a>

## ADR-0002: `Cond` là cây cú pháp, `eval` trả `Option Bool`

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0011](#adr-0011), [ADR-0017](#adr-0017), FR3, FR5, N3

### Bối cảnh

Điều kiện áp dụng của một norm có thể biểu diễn hai cách:

1. **Hàm mờ** `P → S → Bool`. Viết nhanh, nhưng không in ra được, không so sánh
   được, không kiểm tra được, và nếu LLM sinh ra thì nó là **mã Lean tự do** —
   tức là một lỗ hổng ở biên tin cậy.
2. **Cây cú pháp** có `eval` riêng. Dài hơn, nhưng là dữ liệu.

Thêm một câu hỏi thứ hai: `eval` làm gì khi gặp điều kiện dị dạng (atom trỏ ra
ngoài bảng)? Trả `false` là *im lặng làm norm không áp dụng*, và như vậy có thể
**che mất** một xung đột thật — vi phạm nguyên tắc fail closed.

### Quyết định

`Cond` là một `inductive` đóng: `tt`, `ff`, `sit i`, `param i`, `not`, `and`,
`or`, có `deriving Repr, DecidableEq`. Atom trỏ vào bảng `Atoms` bằng **chỉ số**,
nên `Cond` không phụ thuộc kiểu tình huống.

`Cond.eval` trả **`Option Bool`**: `none` nghĩa là dị dạng, và `and`/`or` lan
truyền `none`. Giá trị `none` đi tiếp lên thành `Result.unknown`, không bao giờ
bị quy về `false`.

### Hệ quả

**Tốt**
- LLM sinh **dữ liệu**, không sinh mã. Bản dịch in được cho người duyệt đọc
  (FR5) và so sánh được bằng `DecidableEq`.
- Vì `Cond` độc lập với `S`/`P`, **`Norm` trở thành dữ liệu thuần** và cũng
  `deriving DecidableEq` được. Đây là hệ quả ngoài dự tính nhưng rất có lợi:
  `Norm` không mang tham số kiểu, nên `Laws` nhẹ đi nhiều.
- `Cond.paramIdxs` đọc được ngay từ cây cú pháp, nhờ đó
  [ADR-0008](#adr-0008) nêu tên được tham số liên quan.
- Dị dạng thành `unknown` chứ không thành "không áp dụng" (N3).

**Xấu**
- Phải tự viết `eval`, `paramIdxs`, `evalAny`, và tự chứng minh mọi tính chất —
  không mượn được gì từ hàm Lean sẵn có.
- Liên kết bằng **chỉ số** rất dễ sai và không được kiểu kiểm tra: `.sit 99`
  hợp kiểu nhưng vô nghĩa. Lỗi chỉ lộ ra lúc `eval`, dưới dạng `unknown`, và
  hiện còn **báo sai tên norm** (xem `docs/design.md#design-core` mục 3.5). Đó là lý do
  [ADR-0017](#adr-0017) tồn tại.
- `Option Bool` làm mọi hàm phía trên phức tạp hơn một bậc.

### Kiểm chứng

Proof (`isConflictAt_eq_true_iff` chứng minh `applies` dùng đúng `eval`) +
Review (người duyệt đọc `Cond` in ra).

### Trong code

`Cond`, `Atoms`, `Cond.eval`, `Cond.evalAny`, `Cond.paramIdxs` trong
`LexProof/Core/Norm.lean`. `Norm.applies` lan truyền `none`.

<a id="adr-0003"></a>

## ADR-0003: Khái niệm mở là tham số hữu hạn `P`

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0008](#adr-0008), [ADR-0009](#adr-0009), FR6, N8

### Bối cảnh

Văn bản pháp luật đầy khái niệm mở: "hợp lý", "nghiêm trọng", "kịp thời", "gây
hậu quả lớn". Một hệ thống hình thức **không được** tự quyết định những khái
niệm này — đó là việc của người có thẩm quyền, và tự quyết là cách nhanh nhất
để công cụ trở nên nguy hiểm.

Nhưng nếu để chúng hoàn toàn trừu tượng thì không tìm xung đột tự động được nữa.

### Quyết định

Mỗi khái niệm mở là **một bit trong một kiểu tham số hữu hạn `P`** (một `Bool`
cho mỗi khái niệm). `Cond` tham chiếu chúng qua `param i`. Hệ thống **lượng hóa
trên mọi gán trị của `P`** thay vì chọn một giá trị, và các bit của `P` **tính
vào ngân sách liệt kê**: chi phí là `|S| × |P| × số cặp`.

### Hệ quả

**Tốt**
- Hệ thống không bao giờ quyết định một khái niệm mở; nó chỉ nói kết luận phụ
  thuộc vào khái niệm nào (FR6).
- Cho phép phân biệt xung đột *vô điều kiện* với xung đột *chỉ xảy ra với một
  số cách hiểu* — chính là [ADR-0008](#adr-0008).
- Tên khái niệm nằm trong `Atoms.param`, nên báo cáo nêu được bằng tiếng Việt.

**Xấu**
- Mỗi khái niệm mở **nhân đôi** không gian tìm kiếm. Mười khái niệm là 2^10,
  đã ăn gần hết trần 2^14 trước khi tính tới tình huống và số cặp (N8).
- Chỉ hai giá trị cho mỗi khái niệm. Những khái niệm có mức độ ("nghiêm trọng"
  nhẹ/vừa/nặng) phải hoặc nén về một bit, hoặc tốn nhiều bit.
- `Core` **không cưỡng chế** "mỗi khái niệm một Bool": `P` chỉ cần có instance
  `Finite`. Ràng buộc này là quy ước, người viết `Laws` phải tự giữ.

### Kiểm chứng

Review (người duyệt xác nhận mỗi khái niệm mở đã thành tham số, không bị nhúng
thành hằng) + Test (đếm `Finite.card P` so với ngân sách).

### Trong code

Tham số kiểu `P` xuyên suốt `Atoms`, `Cond.eval`, `Norm.applies`, `Conflict`,
`check`. `Atoms.param : List (String × (P → Bool))` giữ tên. Ví dụ:
`LexProof/Verify/Smoke.lean` dùng `structure Params where serious : Bool`
(`Finite.card Params = 2`).

<a id="adr-0004"></a>

## ADR-0004: `act` là id mờ lấy từ glossary

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0001](#adr-0001), [ADR-0006](#adr-0006), FR2

### Bối cảnh

Hai norm chỉ xung đột khi nói về **cùng một hành vi**. Vậy "hành vi" được định
danh thế nào?

1. **Có cấu trúc**: động từ + đối tượng + chủ thể + thời hạn. Cho phép suy luận
   như "nộp thuế trước ngày 10" là một trường hợp đặc biệt của "nộp thuế".
2. **Id mờ**: một chuỗi, hai norm cùng act khi và chỉ khi chuỗi bằng nhau.

Cách 1 kéo theo cả một lý thuyết về hành vi, phân cấp, và hợp nhất (unification)
— nhiều hơn hẳn phạm vi Level 1.

### Quyết định

`abbrev Act := String`. Act là một **id mờ khai báo theo từng văn bản** trong
glossary. So sánh act là so sánh chuỗi. Không có cấu trúc, không có phân cấp.

### Hệ quả

**Tốt**
- Việc so act là tầm thường, `decide` xử lý được, không có suy luận ẩn.
- Đẩy toàn bộ phần khó — quyết định hai cách diễn đạt có phải cùng một hành vi
  hay không — ra **glossary**, nơi có người duyệt (FR2). Đó là đúng chỗ: đây là
  phán đoán pháp lý, không phải phép tính.

**Xấu**
- Quan hệ bao hàm giữa các hành vi **không** bắt được: "công bố thông tin" và
  "công bố thông tin trên cổng điện tử" là hai act khác nhau, nên một xung đột
  giữa chúng sẽ bị bỏ sót (false negative).
- Chất lượng kết quả phụ thuộc hoàn toàn vào việc chuẩn hóa act trong glossary.
  Hai bản dịch gọi cùng một hành vi bằng hai id khác nhau là bỏ sót im lặng —
  và **không có cơ chế nào trong Lean phát hiện được** việc đó.
- Chuỗi tự do nên lỗi chính tả không bị kiểu kiểm tra.

### Kiểm chứng

Review (người duyệt xác nhận act id trong glossary) + Test (ca chuyên gia có
cặp act gần giống nhau để đo tỉ lệ bỏ sót, FR12).

### Trong code

`abbrev Act := String` và `Norm.act` trong `LexProof/Core/Norm.lean`. So sánh
nằm ở `Conflict` (`n₁.act = n₂.act`) và `conflictsAt` (`n₁.act == n₂.act`).

<a id="adr-0005"></a>

## ADR-0005: Ngoại lệ đổi *khi nào* áp dụng; ưu tiên giải quyết hai norm *cùng* áp dụng

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0013](#adr-0013), FR6, FR8

### Bối cảnh

Văn bản luật dùng nhiều cách diễn đạt trông giống nhau nhưng khác hẳn về logic:

- "Điều này không áp dụng đối với doanh nghiệp nhỏ" → thu hẹp phạm vi áp dụng.
- "Trừ trường hợp quy định tại Điều 7" → nói rằng khi cả hai điều cùng áp dụng
  thì Điều 7 thắng.

Nếu trộn hai thứ này vào một trường, không còn phân biệt được "norm không áp
dụng" với "norm áp dụng nhưng bị norm khác lấn".

### Quyết định

Hai trường riêng biệt, hai vai trò riêng biệt:

- `Norm.exceptions : List Cond` — đổi **khi nào** norm áp dụng.
  `applies = condition && !(OR các exceptions)`.
- `Norm.priority : Option Priority` với `Priority.overrides : List NormId` —
  giải quyết trường hợp **hai norm đều áp dụng**.

Và: **không có lex specialis ngầm**. Không có ưu tiên tường minh thì coi là
*chưa* giải quyết, tức là vẫn báo xung đột (fail closed). Hệ thống không tự suy
ra rằng điều khoản cụ thể hơn thì thắng.

### Hệ quả

**Tốt**
- Phân biệt được rõ hai hiện tượng, nên phản ví dụ nói đúng bản chất vấn đề.
- Fail closed: một văn bản *quên* nói điều nào ưu tiên sẽ bị báo, chứ không
  được hệ thống "chữa" hộ. Đó chính là loại lỗi lập pháp cần tìm.
- `Option` làm cho "luật không nói gì" khác hẳn "luật nói không ai ưu tiên".

**Xấu**
- Người mã hóa phải phán đoán xem một câu "trừ trường hợp..." là ngoại lệ hay
  ưu tiên. Hai cách mã hóa cho kết quả kiểm tra khác nhau, nên **đây là một
  nguồn sai faithfulness** và phải nằm trong checklist duyệt.
- Việc không có lex specialis ngầm sẽ sinh ra nhiều báo nhiễu trên văn bản thật,
  vì luật Việt Nam thường dựa vào nguyên tắc này mà không viết ra.
- Bản cài đặt hiện tại của `resolved` còn **đối xứng** và không ghi ai thắng —
  xem [ADR-0013](#adr-0013) (Planned).

### Kiểm chứng

Review (checklist duyệt: ngoại lệ hay ưu tiên?) + Proof (`Conflict` đòi
`resolved = false`, nên không có đường nào bỏ qua bước này).

### Trong code

`Norm.exceptions`, `Norm.priority`, `Priority`, `Norm.applies`, `Norm.resolved`
trong `LexProof/Core/Norm.lean`. `Conflict` đòi `Norm.resolved n₁ n₂ = false`
trong `LexProof/Verify/Conflict.lean`. Smoke test dùng ngoại lệ (`normBFixed`);
nhánh ưu tiên **chưa có test**.

<a id="adr-0006"></a>

## ADR-0006: Hoãn chủ thể và thời gian

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented (dưới dạng *không* có trong lược đồ)
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0004](#adr-0004), [ADR-0012](#adr-0012), N8

### Bối cảnh

Một norm đầy đủ còn có chủ thể ("doanh nghiệp phải...") và chiều thời gian
("trong vòng 30 ngày", "kể từ ngày có hiệu lực"). Cả hai đều ảnh hưởng tới việc
hai norm có thật sự chạm nhau hay không.

Nhưng chủ thể cần phân cấp (doanh nghiệp nhỏ là một loại doanh nghiệp), và thời
gian cần hoặc miền thời gian hữu hạn hoặc số học khoảng — cả hai đều đắt, và
đều làm nổ ngân sách liệt kê (N8).

### Quyết định

**Không** đưa chủ thể và thời gian thành khái niệm hạng nhất trong `Core` ở giai
đoạn này. Kiểu tình huống `S` do **người gọi cung cấp** dưới dạng một structure
hữu hạn; nếu một văn bản cần phân biệt chủ thể hay mốc thời gian, nó tự mã hóa
thành các trường của `S` (ví dụ `isSmallEnterprise : Bool`, `afterDeadline : Bool`).

### Hệ quả

**Tốt**
- `Core` nhỏ và không đoán trước. `Norm` không mang tham số kiểu nào.
- Mỗi văn bản chỉ trả giá cho những phân biệt nó thực sự cần, nên `|S|` nhỏ.
- Vẫn mã hóa được chủ thể/thời gian ở mức thô, chỉ là không có suy luận riêng
  cho chúng.

**Xấu**
- Không có suy luận về phân cấp chủ thể: "doanh nghiệp" và "doanh nghiệp nhỏ"
  là hai trường Bool rời nhau, nên quan hệ bao hàm phải tự viết thành `Cond`,
  và dễ viết sai.
- Không có số học thời gian: "trong 30 ngày" và "trong 45 ngày" chỉ so sánh được
  nếu người mã hóa tự tạo trường tương ứng.
- Hai văn bản khác nhau sẽ mã hóa cùng một khái niệm theo cách khác nhau, nên
  khó dùng lại — đây là cái giá phải trả, chấp nhận ở Level 1.

### Kiểm chứng

Review (xem lại khi làm module `Laws` thật: `S` có đủ diễn đạt điều khoản không).

### Trong code

Không có khai báo nào — đây là quyết định *không* thêm gì. Dấu vết: `Conflict`,
`check` nhận `S` trừu tượng với `[Finite S]`; `LexProof/Verify/Smoke.lean` khai
`structure Sit where overdue : Bool ; disputed : Bool` làm ví dụ.

<a id="adr-0007"></a>

## ADR-0007: Giữ `docId`, `docType`, `effective` trong `SourceId` cho Level 2

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0012](#adr-0012), FR13, N6

### Bối cảnh

Level 2 (nhất quán **giữa** các văn bản, theo thứ bậc hiệu lực pháp lý) không
làm bây giờ. Nhưng nếu lược đồ `SourceId` chỉ có id điều khoản, thì khi làm Level
2 sẽ phải sửa lược đồ, và sửa lược đồ nghĩa là **mọi module `Laws` đã duyệt đều
phải duyệt lại** — chi phí cao nhất trong cả dự án, vì nó là chi phí *con người*.

### Quyết định

`SourceId` mang bốn trường ngay từ đầu:

```lean
structure SourceId where
  docId     : String
  docType   : DocType      -- law | decree | circular | decision | other
  effective : Date
  article   : String
```

Ba trường đầu **không được dùng** ở Level 1. Chúng được giữ chỉ để Level 2 và
FR13 (phiên bản theo ngày hiệu lực) không cần thay lược đồ.

### Hệ quả

**Tốt**
- Thêm Level 2 về sau không buộc duyệt lại dữ liệu đã duyệt.
- `DocType` đã có sẵn thứ hạng cần cho thứ bậc hiệu lực pháp lý.
- `effective : Date` phục vụ luôn FR13.

**Xấu**
- Trường không dùng là trường không được kiểm: người mã hóa có thể điền sai
  `docType` hay `effective` mà **không có gì phát hiện**, vì không có logic nào
  đọc chúng ở Level 1. Sai sót sẽ chỉ lộ ra khi làm Level 2.
- `Date` là ba số `Nat` không kiểm hợp lệ: `⟨2026, 99, 99⟩` hợp kiểu.
- Người mã hóa phải điền ba trường chưa có tác dụng gì — dễ làm cho qua.

### Kiểm chứng

Review (checklist duyệt có kiểm ba trường này, dù Level 1 chưa dùng).

### Trong code

`SourceId`, `DocType`, `Date` trong `LexProof/Core/Norm.lean`. Chỉ `article`
được dùng ở Level 1: trong `Counterexample.sources` và `Scope.articles`
(`LexProof/Verify/Conflict.lean`).

<a id="adr-0008"></a>

## ADR-0008: Báo xung đột có điều kiện kèm tên tham số liên quan

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented (phần tính) / Planned (phần chứng minh)
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0003](#adr-0003), [ADR-0015](#adr-0015), FR7, FR9

### Bối cảnh

Vì khái niệm mở là tham số ([ADR-0003](#adr-0003)),
một xung đột có thể xảy ra với **mọi** cách hiểu, hoặc chỉ với **một số** cách
hiểu. Hai trường hợp này có ý nghĩa pháp lý rất khác nhau:

- Xung đột với mọi cách hiểu: văn bản có lỗi, bất kể ai đọc.
- Xung đột chỉ khi "nghiêm trọng" được hiểu theo một nghĩa: đây không phải lỗi
  của văn bản mà là một **điểm cần giải thích**, và người có thẩm quyền phải
  quyết định.

Gộp cả hai vào một nhãn "conflict" là nói quá, và vi phạm nguyên tắc hệ thống
không bao giờ tự quyết khái niệm mở.

### Quyết định

Hai nhãn riêng:

- `Result.conflict c` — xung đột tại tình huống đó với **mọi** gán trị của `P`.
- `Result.conditionalConflict c params` — ngược lại, kèm **tên** các tham số
  khái niệm mở mà hai norm nhắc tới, lấy từ `Atoms.param`.

Cách phân loại trong code: giữ nguyên tình huống `s₀` của nhân chứng, rồi kiểm
`(Finite.enum P).all (fun π => isConflictAt … π s₀)`.

### Hệ quả

**Tốt**
- Báo cáo nói đúng mức độ chắc chắn, và nêu rõ *khái niệm nào* quyết định kết
  quả, nên người duyệt biết phải phán đoán điều gì.
- Danh sách tên có được miễn phí nhờ `Cond` là cây cú pháp
  ([ADR-0002](#adr-0002)) — `Cond.paramIdxs` đọc
  thẳng từ cú pháp.

**Xấu**
- `paramNames` trả về **mọi** tham số hai norm nhắc tới, **không phải** tập
  tham số thực sự làm thay đổi kết quả. Nó là một xấp xỉ quá rộng; một tham số
  xuất hiện trong điều kiện nhưng không ảnh hưởng gì vẫn bị nêu tên.
- Định nghĩa "có điều kiện" hiện **cố định tình huống** `s₀`. Một ngữ nghĩa khác
  là "với mọi `π` đều có xung đột, nhưng ở tình huống khác nhau". Hai ngữ nghĩa
  cho nhãn khác nhau trên cùng một dữ liệu — xem [ADR-0015](#adr-0015).
- **Chưa có định lý** nào nối nhãn với ngữ nghĩa của nó. `mkResult` dùng
  `enum.all` nhưng không bổ đề nào chuyển nó sang `∀ π`. Nhãn hiện chỉ *được
  tính*, chưa *được chứng minh*.
- Nhánh `conditionalConflict` **chưa có test nào**.

### Kiểm chứng

Proof (theo [ADR-0015](#adr-0015), còn thiếu) +
Review (người duyệt đọc danh sách tham số).

### Trong code

`Result.conditionalConflict`, `mkResult`, `paramNames` trong
`LexProof/Verify/Conflict.lean`; `Cond.paramIdxs`, `Norm.paramIdxs` trong
`LexProof/Core/Norm.lean`.

<a id="adr-0009"></a>

## ADR-0009: Miền hữu hạn, không Mathlib, tự viết lớp `Finite`

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0003](#adr-0003), [ADR-0010](#adr-0010), N8, N9

### Bối cảnh

Để tìm xung đột **tự động**, miền tình huống phải hữu hạn và quét được. Lean core
cho `Decidable` trên nhiều thứ, nhưng **không** tổng hợp được
`Decidable (∀ a : α, p a)` cho một enum thường — đã kiểm: với
`inductive Party | buyer | seller | third`, `by decide` trên `∀ p : Party, …`
báo `failed to synthesize Decidable`.

Mathlib có `Fintype` giải quyết việc này. Nhưng thêm Mathlib là thêm một phụ
thuộc rất lớn vào cơ sở tin cậy và vào thời gian build, cho một đồ án mà toàn bộ
nhu cầu toán học là "liệt kê một danh sách".

### Quyết định

Không dùng Mathlib. Tự khai một lớp tối thiểu trong `LexProof/Core/Finite.lean`:

```lean
class Finite (α : Type) where
  enum     : List α
  complete : ∀ a : α, a ∈ enum
```

Cùng với `Finite.card` và bổ đề cầu `Finite.forall_of_all` (từ `enum.all p = true`
sang `∀ a, p a = true`). Instance có sẵn: `Unit`, `Bool`, `α × β`.

Lean core cung cấp đúng những gì cần cho hướng ngược lại: `List.all_eq_true`,
`List.mem_flatMap`, `List.mem_map`, `List.find?_some`,
`List.mem_of_find?_eq_some`, `List.find?_eq_none`.

### Hệ quả

**Tốt**
- Cơ sở tin cậy nhỏ: chỉ kernel + Lean core. Build nhanh, không có gì để ghim
  phiên bản ngoài `lean-toolchain`.
- `complete` là **chứng minh**, không phải lời hứa: nhờ nó mà `consistentOn` phủ
  được *mọi* tình huống chứ không chỉ những cái tình cờ có trong danh sách. Đây
  là mắt nối then chốt trong `mem_cands`.
- Quét cạn chạy được bằng `decide` thuần, nên giữ được whitelist axiom
  ([ADR-0010](#adr-0010)).

**Xấu**
- Phải tự chứng minh mọi thứ. Mỗi kiểu tình huống mới cần **viết tay** một
  instance `Finite` (xem `Smoke.lean`), vì không có deriving handler. Liên quan N9.
- Chỉ có ba instance; chưa có `Fin n`, chưa có kiểu tổng.
- Miền hữu hạn là một giới hạn thật: không mô hình được số tiền, khoảng thời
  gian, hay số lượng không chặn — xem [ADR-0006](#adr-0006).
- Chi phí nổ theo cấp số nhân: trần đo được là 2^14 cho thời gian chấp nhận
  được, 2^18 thì thất bại (N8).
- `Finite.forall_of_all` **hiện chưa được dùng ở đâu** — `Verify/Conflict.lean`
  đi đường `List.find?_eq_none`. Nó sẽ cần cho [ADR-0015](#adr-0015).

### Kiểm chứng

Proof (`complete` của mỗi instance được kernel kiểm) + Test (`lake build` không
có phụ thuộc ngoài).

### Trong code

`LexProof/Core/Finite.lean` toàn bộ. `lake-manifest.json` có `"packages": []`.

<a id="adr-0010"></a>

## ADR-0010: Chính sách axiom — whitelist, chỉ `decide`, cấm `native_decide` và `bv_decide`

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented (chính sách) / Planned (audit tự động)
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0009](#adr-0009), FR11, N1, N8

### Bối cảnh

Soundness (G1) là mục tiêu số một: kết luận phải được kernel Lean chấp nhận.
Nhưng một chứng minh "qua được" vẫn có thể rỗng nếu nó dựa vào axiom thêm vào,
hoặc vào một `sorry` mà không ai thấy.

Có ba chiến thuật quét cạn đáng cân nhắc, và tôi đã **đo thực tế** trên toolchain
`v4.35.0` bằng `#print axioms`:

| Chiến thuật | Axiom sinh ra |
|---|---|
| `decide` | **không axiom nào** |
| `native_decide` | `<tên định lý>._native.native_decide.ax_1_1` |
| `bv_decide` trên goal tầm thường (chỉ cần normalize) | chỉ 3 axiom được phép — **bẫy** |
| `bv_decide` trên goal thực sự gọi SAT solver | `<tên định lý>._native.bv_decide.ax_1_5` |

Và một quan sát nữa: khi `decide` **thất bại** vì hết heartbeat (đo được ở 2^18:
`(deterministic) timeout at whnf, maximum number of heartbeats (200000)`), Lean
chèn `sorryAx` vào định lý. Thất bại đó **im lặng** nếu chỉ nhìn kết quả build
chứ không nhìn lỗi.

### Quyết định

1. Whitelist axiom: **`{propext, Classical.choice, Quot.sound}`**. Mọi thứ khác
   là lỗi, kể cả `sorryAx`.
2. Chỉ dùng `decide` hoặc chứng minh term/tactic thuần. **Cấm** `native_decide`
   và `bv_decide` trong bất cứ thứ gì chống lưng một kết luận.
3. Audit bằng cách **whitelist**, không phải blacklist theo tên.

Điểm 3 là hệ quả trực tiếp của số đo: tên axiom do `native_decide` sinh ra
**không** phải `Lean.ofReduceBool` mà là một axiom **sinh riêng theo từng định
lý**. Một bộ audit tìm theo tên `Lean.ofReduceBool` sẽ **không bắt được gì**.

### Hệ quả

**Tốt**
- Cơ sở tin cậy là kernel + ba axiom chuẩn của Lean, không hơn.
- Đã đạt, đo được: mọi định lý hiện có chỉ dùng `propext` và `Quot.sound` —
  thậm chí còn chưa cần `Classical.choice`.
- Chính sách whitelist miễn nhiễm với việc Lean đổi tên hoặc đổi cách sinh axiom
  ở bản sau.

**Xấu**
- Mất `bv_decide`, tức mất khả năng dùng SAT solver, nên trần quy mô thấp hơn
  hẳn (N8). Đổi lại bằng việc giữ miền nhỏ và nhóm norm theo `act`.
- `decide` chạy trong kernel nên chậm: 2^16 mất ~50s, 2^18 thất bại.
- **`bv_decide` sạch một lần không chứng minh được gì** — phải kiểm trên đúng
  goal thật, vì goal tầm thường được đóng bằng normalize và không gọi solver.
- Audit đang làm **thủ công**; `LexProof/Cert/` rỗng (FR11). Rủi ro này nghiêm
  trọng hơn vì CI hiện còn chưa build các module đó (N12).
- Khả năng nâng trần bằng `decide +kernel`: **chưa kiểm**.

### Kiểm chứng

Test — `#print axioms` cho mọi định lý kết luận, chạy trong CI (FR11, chưa cài).
Hiện kiểm thủ công, cách chạy xem [conventions.md](conventions.md).

### Trong code

Không có khai báo nào cưỡng chế chính sách này — đó chính là lý do `Cert` cần
tồn tại. Hiện bằng chứng là kết quả `#print axioms` ghi trong
[docs/design.md#design-core](design.md#design-core) mục 5.

<a id="adr-0011"></a>

## ADR-0011: Biên tin cậy — pipeline không tin cậy, phải có người duyệt trước khi vào `Laws`

- **Status**: Accepted
- **Trạng thái cài đặt**: Planned (cơ chế) / Implemented (sự tách biệt về cấu trúc)
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0002](#adr-0002), FR3, FR5, G2

### Bối cảnh

Bản dịch từ văn bản tiếng Việt sang `Norm` do LLM làm. LLM sai theo kiểu khó
thấy nhất: bản dịch *trông* hợp lý, qua được mọi kiểm tra hình thức, nhưng
**không khớp với luật**. Kernel Lean không phát hiện được loại sai này — nó chỉ
kiểm chứng minh, không kiểm ý nghĩa.

Nói cách khác: soundness (G1) không mua được faithfulness (G2).

### Quyết định

Vẽ một biên tin cậy rõ ràng và chỉ có **một** cổng qua biên đó:

```
KHÔNG TIN CẬY                       │  TIN CẬY
Tier 1, Tier 2                      │  Tier 3 (kernel + LexProof/)
Python, LLM, segmenter, glossary    │  Core, Laws, Verify, Cert
────────────────────────────────────┼──────────────────────────
     Cổng duy nhất: NGƯỜI DUYỆT PHÊ DUYỆT
```

Đầu ra của LLM **không bao giờ** vào `LexProof/Laws/` mà không qua người duyệt.
Thêm nữa, đầu ra của LLM là **dữ liệu, không phải mã**
([ADR-0002](#adr-0002)), nên nó không thể mang theo
logic lạ kể cả khi lọt qua.

### Hệ quả

**Tốt**
- Một loại lỗi mà máy không thể bắt được giao cho đúng người có thể bắt được.
- Vì là dữ liệu, bản dịch in được và đối chiếu song song được (FR5).
- `Laws` trở thành ranh giới kiểm toán rõ ràng: mọi thứ trong đó, theo định
  nghĩa, đã có người duyệt.

**Xấu**
- Người duyệt trở thành **điểm nghẽn** và cũng là **điểm lỗi**: nếu người duyệt
  bỏ qua, không có lớp bảo vệ nào phía sau. Faithfulness bị chặn trên bởi chất
  lượng việc duyệt.
- Không mở rộng quy mô được: mỗi điều khoản cần thời gian của con người.
- **Hiện chưa có cơ chế cưỡng chế nào.** `LexProof/Laws/` rỗng, và không có gì
  trong Lean ngăn một ai đó thêm thẳng một `Norm` chưa duyệt vào đó. Hiện tại
  đây là **quy ước**, không phải ràng buộc kỹ thuật.
- Trust base còn **rộng hơn** cả kernel: năm định nghĩa `Conflict`,
  `Norm.applies`, `Norm.resolved`, `Incompatible`, `Cond.eval` do người viết và
  không có gì chứng minh chúng khớp với luật. Xem bảng trust base trong
  [docs/requirements.md#traceability](requirements.md#traceability).

### Kiểm chứng

Review — và đây là một kiểm chứng *quy trình*, không phải kỹ thuật. Cần: bản ghi
duyệt cho từng norm, và mỗi norm trong `Laws` truy được về một lần duyệt cụ thể.

### Trong code

Sự tách biệt về cấu trúc đã có: `LexProof/` (Lean) tách khỏi `pipeline/`
(Python, rỗng). `LexProof/Verify/Smoke.lean` ghi rõ trong docstring đầu file
rằng nó **không** phải module `Laws` và chưa ai duyệt về faithfulness — đúng
kiểu nhãn mà quyết định này đòi.

<a id="adr-0012"></a>

## ADR-0012: Phạm vi — Level 1 bây giờ, Level 2 về sau

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-20
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0007](#adr-0007), [ADR-0006](#adr-0006), FR13

### Bối cảnh

Có hai mức nhất quán:

- **Level 1**: trong *một* văn bản — cùng tình huống mà có nghĩa vụ/cấm/cho phép
  xung đột và không có ưu tiên rõ ràng; cộng tham chiếu treo.
- **Level 2**: *giữa* nhiều văn bản — cần thứ bậc hiệu lực pháp lý (luật > nghị
  định > thông tư), ngày hiệu lực, và quy tắc văn bản sau thay thế văn bản trước.

Level 2 hấp dẫn hơn về mặt nghiên cứu, nhưng nó **chứa** Level 1: nếu quan hệ
xung đột trong một văn bản còn chưa đúng thì so sánh giữa các văn bản vô nghĩa.

### Quyết định

Chỉ làm **Level 1**. Không cài Level 2. Nhưng giữ sẵn các trường lược đồ mà
Level 2 sẽ cần (`docId`, `docType`, `effective` —
[ADR-0007](#adr-0007)) để sau này không phải duyệt
lại dữ liệu đã duyệt.

Phạm vi lĩnh vực: văn bản pháp luật tiếng Việt nói chung, **không** phải quy chế
đào tạo của trường đại học.

### Hệ quả

**Tốt**
- Phạm vi đủ nhỏ để làm xong và làm *đúng* trong khuôn một đồ án.
- `check` chỉ cần nhận một `List Norm` và không cần biết gì về thứ bậc văn bản.
- Đường mở rộng rõ ràng: cùng `Conflict`, thêm một bước phân xử theo thứ bậc.

**Xấu**
- Loại xung đột thường gặp nhất trong thực tế — thông tư trái nghị định — **nằm
  ngoài phạm vi**. Cần nói rõ điều này trong mọi báo cáo để không gây hiểu nhầm
  về giá trị của công cụ.
- `Scope` hiện có `docId` nhưng không có cơ chế nào bảo đảm mọi norm trong một
  lần `check` thuộc cùng một văn bản. `scopeOf` chỉ lấy `docId` từ
  `ns.head?` — nếu danh sách lẫn norm từ hai văn bản, `Scope` sẽ **báo sai** và
  không ai phát hiện. Đây là một khoảng trống đã biết.

### Kiểm chứng

Review (mọi báo cáo nêu rõ chỉ Level 1) + Test (ca kiểm thử chỉ dùng một văn bản).

### Trong code

`check (A : Atoms S P) (ns : List Norm)` nhận đúng một danh sách norm, không có
khái niệm nhiều văn bản. `Scope.docId` lấy từ `ns.head?` trong `scopeOf`
(`LexProof/Verify/Conflict.lean`). `LexProof/Laws/` sẽ có một module mỗi văn bản.

<a id="adr-0013"></a>

## ADR-0013: Ưu tiên có hướng, override lẫn nhau là một finding, `Result` ghi ai thắng

- **Status**: Accepted
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0005](#adr-0005), FR8, FR9

### Bối cảnh

Bản cài đặt hiện tại:

```lean
def resolved (n₁ n₂ : Norm) : Bool :=
  (match n₁.priority with | some p => p.overrides.contains n₂.id | none => false) ||
  (match n₂.priority with | some p => p.overrides.contains n₁.id | none => false)
```

Đây là phép **HOẶC đối xứng**, và nó có ba vấn đề:

1. "A ưu tiên hơn B" và "A và B ưu tiên hơn nhau" cho **cùng** kết quả
   `resolved = true`. Trường hợp thứ hai là một văn bản tự mâu thuẫn về thứ tự
   ưu tiên — đúng ra phải là một phát hiện, lại đang bị coi là đã giải quyết xong.
2. Chu trình ưu tiên dài hơn (A > B, B > C, C > A) cũng không bị phát hiện.
3. Khi đã giải quyết, hệ thống **không ghi lại norm nào thắng**, nên báo cáo
   không nói được điều khoản nào thực sự áp dụng.

Vấn đề 1 nguy hiểm nhất: nó làm một lỗi lập pháp *biến mất* thay vì được báo —
ngược hẳn nguyên tắc fail closed.

### Quyết định

1. `resolved` chỉ đúng khi **đúng một** trong hai norm override norm kia
   (XOR thay vì OR).
2. Override lẫn nhau, và chu trình ưu tiên nói chung, là một **finding** riêng
   do validator phát hiện ([ADR-0017](#adr-0017)),
   không phải một `unknown` và cũng không phải một `conflict`.
3. `Result` ghi lại `NormId` của norm thắng khi một xung đột được ưu tiên giải
   quyết, để báo cáo nói được điều khoản nào áp dụng.

### Hệ quả

**Tốt**
- Văn bản tự mâu thuẫn về thứ tự ưu tiên bị báo thay vì bị bỏ qua.
- Báo cáo trả lời được câu hỏi người đọc thực sự quan tâm: "vậy cuối cùng phải
  làm theo điều nào?"
- Khớp với nguyên tắc fail closed của [ADR-0005](#adr-0005).

**Xấu**
- Sửa `resolved` **làm thay đổi ngữ nghĩa của `Conflict`**, nên
  `isConflictAt_eq_true_iff` và cả hai định lý chính phải chứng minh lại. Phải
  làm **trước** khi có module `Laws` thật, nếu không sẽ phải duyệt lại dữ liệu.
- Phát hiện chu trình cần duyệt đồ thị trên `Priority.overrides`, tức một thuật
  toán mới cần chứng minh tính đúng (hoặc ít nhất tính kết thúc).
- `Result` phình thêm một trường.

### Kiểm chứng

Proof (chứng minh lại định lý cầu và hai định lý chính) + Test (ca tiêm chu
trình ưu tiên và ca override lẫn nhau).

### Trong code

Hiện tại: `Norm.resolved` trong `LexProof/Core/Norm.lean` — **đối xứng**, chưa
sửa. Chưa có phát hiện chu trình. `Result` chưa có trường norm thắng.

<a id="adr-0014"></a>

## ADR-0014: So cặp theo chỉ số `i < j`; ID trùng là một finding

- **Status**: Accepted
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0001](#adr-0001), [ADR-0017](#adr-0017), FR8, N8

### Bối cảnh

`cands` hiện liệt kê **cặp có thứ tự**, kể cả cặp một norm với chính nó:

```lean
def cands (ns : List Norm) : List (Cand S P) :=
  ns.flatMap fun n₁ => ns.flatMap fun n₂ => …
```

Hai hệ quả:

1. **Cặp tự-ghép `(n, n)`** chỉ vô hại *vì* `Incompatible` phản xạ-sai. Tính
   đúng đắn đang dựa vào một tính chất của bảng modality, chứ không dựa vào
   không gian tìm kiếm. Nếu sau này hai obligation trái nhau cũng tính là xung
   đột, mọi norm sẽ xung đột với chính nó.
2. **Mỗi cặp bị kiểm hai lần** — `(a, b)` và `(b, a)`. Vì `Conflict` đối xứng
   (cả `Incompatible` và `resolved` đều đối xứng ở bản hiện tại), lần thứ hai
   không cho thêm thông tin, chỉ tốn gấp đôi thời gian.

Ngoài ra, nếu hai norm **trùng `NormId`**, phản ví dụ sẽ nêu một id không phân
biệt được hai norm, làm nó không phát lại được (FR9).

### Quyết định

1. So cặp theo **chỉ số, `i < j`**, trên danh sách norm. Bỏ cặp tự-ghép, mỗi cặp
   đúng một lần.
2. **ID trùng là một finding** do validator phát hiện
   ([ADR-0017](#adr-0017)), không phải `unknown`.

### Hệ quả

**Tốt**
- Chi phí giảm còn ~một nửa: từ `n²` xuống `n(n-1)/2` cặp. Trực tiếp giúp N8.
- Tính đúng đắn không còn ngầm dựa vào tính phản xạ-sai của `Incompatible`, nên
  mở rộng `Incompatible` về sau trở nên an toàn.
- Phản ví dụ luôn nêu hai norm phân biệt được.

**Xấu**
- `mem_cands` và `mem_of_mem_cands` phải chứng minh lại, và bản mới **khó hơn
  hẳn**: hiện `mem_cands` chỉ cần `h₁ : n₁ ∈ ns` và `h₂ : n₂ ∈ ns`; với `i < j`
  thì cần lập luận theo chỉ số, nên phát biểu của **định lý (b)** cũng phải đổi
  (không còn là `∀ n₁ ∈ ns, ∀ n₂ ∈ ns` một cách đơn giản).
- Nếu `Conflict` về sau **không** còn đối xứng (ví dụ sau
  [ADR-0013](#adr-0013), khi hướng ưu tiên quan
  trọng), thì chỉ xét `i < j` sẽ **bỏ sót**. Phải kiểm lại tính đối xứng trước
  khi áp dụng quyết định này — hai ADR này phải làm cùng nhau.

### Kiểm chứng

Proof (phát biểu lại và chứng minh lại định lý (b)) + Test (ca có ID trùng).

### Trong code

Hiện tại: `cands` trong `LexProof/Verify/Conflict.lean` dùng cặp có thứ tự gồm
cả `(n, n)`; `mem_cands`, `mem_of_mem_cands` viết theo dạng đó. Chưa có kiểm
tra ID trùng.

<a id="adr-0015"></a>

## ADR-0015: Định nghĩa chính xác hai nhãn, và bắt buộc có định lý đặc trưng trước `Laws`

- **Status**: Accepted
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0008](#adr-0008), [ADR-0003](#adr-0003), FR7, N1

### Bối cảnh

`mkResult` phân biệt hai nhãn bằng cách giữ nguyên tình huống `s₀` của nhân
chứng rồi kiểm `(Finite.enum P).all (fun π => isConflictAt … π s₀)`.

Hai vấn đề:

1. **Ngữ nghĩa chưa chốt.** "Xung đột vô điều kiện" có thể hiểu là (a) *có một
   tình huống* mà mọi gán trị tham số đều xung đột, hay (b) *với mọi gán trị
   tham số đều có* một tình huống xung đột (tình huống có thể khác nhau theo
   `π`). Code đang làm (a). Hai cách cho nhãn khác nhau trên cùng dữ liệu.
2. **Không có định lý nào nối nhãn với ngữ nghĩa.** Hai định lý hiện có
   (`conflict_of_witness`, `not_conflict_of_consistentOn`) đi qua `witness?` nên
   **không phân biệt** `conflict` với `conditionalConflict`. Nhãn hiện chỉ *được
   tính*, chưa *được chứng minh* — tức là một khẳng định không có kernel chống
   lưng, đúng loại thứ mà N1 cấm.

Đáng chú ý: `Finite.forall_of_all` đã có sẵn trong `Core/Finite.lean` chính là
bổ đề cần cho việc này, nhưng **hiện chưa ai dùng**.

### Quyết định

1. Chốt ngữ nghĩa **(a)**: `conflict` nghĩa là **một tình huống xung đột dưới
   mọi gán trị tham số**; mọi trường hợp còn lại là `conditionalConflict`.
2. **Bắt buộc** có một định lý đặc trưng cho *cả hai* nhãn **trước khi** viết
   module `Laws` đầu tiên. Dự kiến dạng:

   ```lean
   theorem conflict_iff_all_params (h : check A ns = .conflict c) :
       ∀ π : P, Conflict A n₁ n₂ π c.situation

   theorem conditionalConflict_iff_some_params
       (h : check A ns = .conditionalConflict c ps) :
       (∃ π, Conflict A n₁ n₂ π c.situation) ∧ (∃ π, ¬ Conflict A n₁ n₂ π c.situation)
   ```

   Phát biểu chính xác sẽ chốt khi chứng minh; `Finite.forall_of_all` là bước
   đầu của chiều thứ nhất.

### Hệ quả

**Tốt**
- Lấp đúng khoảng trống còn lại giữa code và chứng minh trong `Verify`.
- Báo cáo được phép dùng từ "xung đột vô điều kiện" với bảo đảm từ kernel.
- Khiến `Finite.forall_of_all` có người dùng, đúng mục đích nó được viết ra.

**Xấu**
- Ngữ nghĩa (a) **chặt hơn** (b): một xung đột xảy ra với mọi cách hiểu nhưng ở
  các tình huống khác nhau sẽ bị dán nhãn `conditionalConflict`, nghe nhẹ hơn
  thực tế. Chấp nhận, vì nói nhẹ đi an toàn hơn nói quá (G3).
- Chiều `conditionalConflict` cần **hai** nhân chứng ngược nhau, nên khó chứng
  minh hơn chiều kia, và có thể phải cho `mkResult` trả về luôn nhân chứng phủ
  định thay vì chỉ một cờ Bool.
- Là một cửa chặn: không có định lý này thì không được viết `Laws`.

### Kiểm chứng

Proof. Chưa có; đây là mục nợ chứng minh được theo dõi (R3 trong
[docs/design.md#architecture](design.md#architecture)).

### Trong code

Hiện tại: `mkResult` trong `LexProof/Verify/Conflict.lean` tính nhãn nhưng không
có định lý. `Finite.forall_of_all` trong `LexProof/Core/Finite.lean` chưa được
dùng. Nhánh `conditionalConflict` chưa có test.

<a id="adr-0016"></a>

## ADR-0016: Danh mục tham chiếu lấy từ segmenter, có người duyệt, ghi vào `Scope`

- **Status**: Accepted
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0011](#adr-0011), [ADR-0017](#adr-0017), FR1, FR8, N6

### Bối cảnh

Tham chiếu treo là một trong hai loại lỗi thuộc phạm vi Level 1. `Norm` đã có
trường `references : List String`, nhưng **chưa có checker nào đọc nó**.

Để kiểm một tham chiếu có treo hay không, cần biết **tập id điều khoản hợp lệ**
của văn bản. Tập đó từ đâu ra?

- Segmenter sinh ra nó khi tách văn bản (FR1) — nhưng segmenter **không tin cậy**.
- Tự suy từ các `Norm` đã mã hóa thì **sai**: một điều khoản có thể tồn tại
  trong văn bản mà chưa được mã hóa, nên tham chiếu tới nó không hề treo. Nếu
  suy theo cách này, mọi tham chiếu tới phần chưa mã hóa đều bị báo treo — một
  loạt báo nhiễu, và tệ hơn, nó **lẫn** hai khái niệm "không tồn tại" và "chưa
  mã hóa".

### Quyết định

Danh mục id điều khoản hợp lệ:

1. **do segmenter sinh** (FR1),
2. **có người duyệt**, như mọi dữ liệu khác qua biên tin cậy
   ([ADR-0011](#adr-0011)),
3. **được ghi vào `Scope`**, để báo cáo nói rõ nó đã đối chiếu với danh mục nào.

Phân biệt rành mạch ba trạng thái của một tham chiếu: **hợp lệ** / **treo**
(không có trong danh mục) / **trỏ tới phần chưa mã hóa** (có trong danh mục
nhưng chưa thành `Norm`). Trạng thái thứ ba **không** phải lỗi của văn bản, mà
là một giới hạn của phạm vi, và phải vào mục scope của báo cáo (FR10).

### Hệ quả

**Tốt**
- Tách được lỗi của *văn bản* khỏi giới hạn của *bản mã hóa* — đúng tinh thần G3.
- `Scope` trở thành bản ghi đầy đủ hơn về "đã đối chiếu những gì".
- Phục vụ luôn N6 (truy vết).

**Xấu**
- Thêm một tạo tác cần người duyệt, tức thêm việc cho điểm nghẽn con người.
- Danh mục phải đồng bộ với văn bản: văn bản sửa đổi thì danh mục cũ sai, và
  không có gì tự phát hiện việc lệch này.
- `Scope` phình thêm một danh sách, có thể dài.

### Kiểm chứng

Test (ca tiêm tham chiếu tới điều khoản không tồn tại, và ca tham chiếu tới điều
khoản chưa mã hóa — hai ca phải cho hai kết quả **khác nhau**) + Review (duyệt
danh mục).

### Trong code

Hiện tại: `Norm.references : List String` trong `LexProof/Core/Norm.lean` — có
trường, **không có checker**. `Scope` trong `LexProof/Verify/Conflict.lean` chưa
có danh mục tham chiếu.

<a id="adr-0017"></a>

## ADR-0017: Validator well-formedness chạy trước bộ kiểm; `unknown` dành cho lý do khác

- **Status**: Accepted
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0002](#adr-0002), [ADR-0013](#adr-0013), [ADR-0014](#adr-0014), [ADR-0016](#adr-0016), FR8, N3

### Bối cảnh

Hiện lỗi cấu trúc chỉ lộ ra **muộn**, lúc `eval`, dưới dạng `Result.unknown`.
Ba hành vi đã kiểm bằng `#eval` cho thấy việc này hỏng ở đâu:

| Đầu vào | Kết quả thực tế | Vấn đề |
|---|---|---|
| `check atoms [normA, badNorm]` với `badNorm.condition = .sit 99` | `unknown (malformedCondition "A")` | **Báo sai tên norm**: `"A"` là norm *lành*. Code lấy `k.left.id` còn norm dị dạng là `k.right` |
| `check atoms [normA, normB, badNorm]` | `conflict` của A~B, **không nhắc** `badNorm` | Xung đột được ưu tiên báo trước, nên việc còn một norm chưa đánh giá được **bị che** |
| `check atoms []` | `consistentOn` với scope rỗng | "Nhất quán" trên không có gì |

Vấn đề thứ nhất làm phản ví dụ không phát lại được. Vấn đề thứ hai là một lỗ
fail-closed thật: người đọc báo cáo **không biết** là có norm chưa được đánh giá.

Thêm vào đó, các loại lỗi cấu trúc khác — ID trùng
([ADR-0014](#adr-0014)), chu trình ưu tiên
([ADR-0013](#adr-0013)), tham chiếu treo
([ADR-0016](#adr-0016)) — hiện **không bị phát
hiện gì cả**.

### Quyết định

Một **validator chạy trước** bộ kiểm xung đột, trả về danh sách finding, phát
hiện ít nhất:

1. chỉ số atom không hợp lệ (`sit i` / `param i` ngoài bảng `Atoms`) — **nêu
   đúng norm nào**,
2. `NormId` trùng,
3. tham chiếu treo (đối chiếu danh mục của [ADR-0016](#adr-0016)),
4. chu trình ưu tiên / override lẫn nhau,
5. *(Should)* norm không bao giờ áp dụng được — `applies` là `some false` trên
   toàn miền.

Nếu có finding, **không chạy** bộ kiểm xung đột và không phát hành kết luận
nhất quán. `Result.unknown` khi đó được **dành cho lý do khác** (ví dụ vượt ngân
sách, N8), chứ không dùng cho lỗi cấu trúc nữa.

Danh sách norm rỗng cũng là một finding của validator, không phải `consistentOn`.

### Hệ quả

**Tốt**
- Lỗi được báo **đúng chỗ, đúng tên norm**, nên phản ví dụ phát lại được (FR9).
- Xung đột không còn che được lỗi cấu trúc: validator chạy trước nên không có
  thứ tự ưu tiên nào bỏ sót nó.
- `UnknownReason` trở nên có nghĩa hẹp và rõ.
- Mục 5 bắt được norm chết, thường là dấu hiệu bản dịch sai.

**Xấu**
- Thêm một tầng, và một kiểu kết quả nữa phải định nghĩa và chứng minh.
- Mục 5 **tốn bằng một lần quét toàn miền** cho mỗi norm, nên tính vào ngân
  sách N8 — có thể phải để tùy chọn.
- `Cond.eval` vẫn phải trả `Option Bool` dù validator đã chạy trước, vì kiểu
  không ghi lại được việc "đã được validate". Lựa chọn khác là dùng kiểu phụ
  thuộc cho `Cond` hợp lệ, nhưng như thế `Norm` mất tính dữ liệu thuần — không
  đáng đổi.
- `Result.unknown` đổi nghĩa, nên mọi chỗ sinh và đọc nó phải sửa.

### Kiểm chứng

Test — mỗi loại lỗi một ca trên văn bản đã cố tình tiêm lỗi (AC của FR8), và
một ca kiểm rằng validator **nêu đúng** norm dị dạng chứ không nêu norm lành.

### Trong code

Chưa có. Hiện tại: `Cond.eval` trả `none`, `Norm.applies` lan truyền, và `check`
biến nó thành `unknown (.malformedCondition k.left.id)` trong
`LexProof/Verify/Conflict.lean`. Không có kiểm tra ID trùng, chu trình ưu tiên
hay tham chiếu treo.

<a id="adr-0018"></a>

## ADR-0018: `Scope` liệt kê tên tham số khái niệm mở và trạng thái duyệt

- **Status**: Accepted
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0003](#adr-0003), [ADR-0011](#adr-0011), FR10, N2

### Bối cảnh

`Scope` hiện có:

```lean
structure Scope where
  docId : String ; normIds : List NormId ; articles : List String
  situations : Nat ; params : Nat
```

`params : Nat` chỉ nói **số lượng** gán trị tham số (`Finite.card P`), không nói
**tham số nào**. Người đọc báo cáo thấy "params := 2" mà không biết bit đó là
"nghiêm trọng" hay "hợp lý". Khi đó câu "nhất quán trên phần đã mã hóa" vẫn
chưa đủ trung thực: nó im lặng về việc kết luận đã lượng hóa trên những cách
hiểu nào.

Thiếu sót nặng hơn: `Scope` **không nói gì về việc duyệt**. Theo N2, không được
khẳng định nhất quán cho toàn văn bản khi còn norm chưa mã hóa hoặc **chưa
duyệt** — nhưng `Scope` hiện không có chỗ để ghi điều đó, nên hiện tại N2 chỉ
được bảo đảm *một phần* (có scope, nhưng scope chưa đủ nội dung).

### Quyết định

`Scope` bổ sung:

1. **tên** các tham số khái niệm mở đã lượng hóa (lấy từ `Atoms.param`), không
   chỉ số lượng;
2. **trạng thái duyệt** — norm nào đã duyệt, norm nào chưa — ngay khi quy trình
   duyệt tồn tại;
3. danh sách điều khoản **đã bỏ qua / chưa mã hóa** (gắn với FR4 và
   [ADR-0016](#adr-0016)).

Mục tiêu: `Scope` tự nó đủ nghĩa để một người duyệt không biết Lean đọc hiểu
được kết luận bao trùm tới đâu.

### Hệ quả

**Tốt**
- Báo cáo tự nó trả lời được "kết luận này đã tính tới những gì" (FR10).
- Đóng nốt phần còn thiếu của N2: hiện chỉ có scope về *cấu trúc*, chưa có scope
  về *mức độ tin cậy*.
- Danh sách tên có sẵn trong `Atoms.param`, lấy ra không tốn gì.

**Xấu**
- `Scope` phình to; báo cáo dài hơn, và trên văn bản lớn thì rất dài — có thể
  cần tóm lược khi hiển thị, trong khi vẫn giữ bản đầy đủ.
- Trạng thái duyệt **không phải dữ liệu Lean** mà là siêu dữ liệu quy trình. Đưa
  nó vào `Scope` nghĩa là `Verify` phải nhận thêm một đầu vào không tin cậy (bản
  ghi duyệt), và đầu vào đó không có gì bảo đảm trung thực. Phải chốt cách biểu
  diễn để không tạo cảm giác an toàn giả.
- `smoke_consistent` và mọi test so khớp `Scope` nguyên khối sẽ phải viết lại.

### Kiểm chứng

Review (người duyệt không biết Lean đọc `Scope` và nói lại đúng phạm vi kết
luận — cũng là AC của N10) + Test (`Scope` luôn có mục tham số).

### Trong code

Hiện tại: `Scope` và `scopeOf` trong `LexProof/Verify/Conflict.lean` chỉ có
`params : Nat`. `paramNames` đã có nhưng chỉ dùng cho
`Result.conditionalConflict`, chưa dùng cho `Scope`.

<a id="adr-0019"></a>

## ADR-0019: Dịch ngược bằng LLM hay bằng renderer tất định?

- **Status**: Proposed — **chưa quyết định**
- **Trạng thái cài đặt**: **Open**
- **Ngày**: 2026-10-21
- **Người quyết định**: Tác giả đồ án (cần chốt)
- **Liên quan**: [ADR-0002](#adr-0002), [ADR-0011](#adr-0011), FR5, N10, G2

### Bối cảnh

FR5 đòi diễn đạt lại mỗi `Norm` thành tiếng Việt để người duyệt đối chiếu song
song với văn bản gốc. Đây là **cơ chế duy nhất** để bắt lỗi faithfulness (G2),
nên chất lượng của nó quyết định chất lượng của cả biên tin cậy
([ADR-0011](#adr-0011)).

Hai phương án:

**A. Renderer tất định** — ánh xạ cố định từ `Cond`/`Norm` sang mẫu câu tiếng
Việt. Ví dụ `and (sit 0) (not (param 0))` → "khi quá hạn và không nghiêm trọng".

**B. LLM dịch ngược** — đưa `Norm` cho LLM diễn đạt thành câu tự nhiên.

Vấn đề cốt lõi của B: nếu **cùng một LLM** (hoặc cùng họ mô hình) làm cả dịch
xuôi và dịch ngược, nó có thể tái tạo lại *ý nó đã hiểu* thay vì *nội dung thật
sự có trong `Norm`*. Khi đó bản dịch ngược trông khớp với văn bản gốc trong khi
`Norm` thì không — một **lỗi tương quan** làm vô hiệu hóa đúng cái bước kiểm
tra mà nó được đặt vào để thực hiện.

### Phương án và đánh giá

| | A. Tất định | B. LLM |
|---|---|---|
| Trung thực với `Norm` | Đúng theo cấu trúc; không thêm không bớt | Có thể thêm bớt, không kiểm soát được |
| Lỗi tương quan với bước dịch xuôi | Không | **Có** — rủi ro chính |
| Dễ đọc | Cứng, lặp, câu dài dễ lủng củng | Tự nhiên, dễ đọc hơn (N10) |
| Nằm trong hay ngoài biên tin cậy | Có thể viết trong Lean, kiểm được | Ngoài biên, không tin cậy |
| Công sức | Phải viết và bảo trì bộ mẫu câu | Gần như không |
| Tất định / lặp lại được | Có (N7) | Không, trừ khi ghim seed và log |

### Khuynh hướng

**Ưu tiên A (tất định)**, vì B có lỗi tương quan ở đúng chỗ không được phép có.
Một phương án pha trộn đáng cân nhắc: A sinh bản dịch ngược **chuẩn tắc** để đối
chiếu, B chỉ dùng để *làm mượt* văn phong và luôn hiển thị **kèm** bản A, chứ
không thay thế.

### Điều cần quyết

1. Chọn A, B, hay bản pha trộn?
2. Nếu pha trộn: người duyệt phê duyệt dựa trên bản nào — bản A là bản có hiệu
   lực, hay bản đã làm mượt?
3. Nếu dùng LLM ở bất cứ vai nào: ghi log model và phiên bản prompt thế nào để
   thỏa N7?

### Hệ quả (chưa chốt)

Nếu chọn A, renderer **có thể viết trong Lean** — `Cond` là cây cú pháp
([ADR-0002](#adr-0002)) nên việc này khả thi, và khi
đó nó nằm *trong* phần tin cậy, kiểm chứng được. Đây là một lợi thế mà quyết
định ADR-0002 vô tình tạo ra.

Nếu chọn B, nó nằm ngoài biên tin cậy và phải được xem như một đầu ra LLM nữa,
có log, có phiên bản.

### Kiểm chứng

Review + Demo — đo trên ca chuyên gia: người duyệt dùng bản dịch ngược có phát
hiện được `Norm` đã bị cố tình mã hóa sai hay không. Đây là phép thử trực tiếp
cho rủi ro lỗi tương quan, và nên chạy cho **cả hai** phương án trước khi chốt.

### Trong code

Chưa có. `pipeline/` rỗng.

<a id="adr-0020"></a>

## ADR-0020: Tìm kiếm không tin cậy, kết luận có chứng chỉ kernel kiểm

- **Status**: Proposed — **chưa cài** (`Cert` vẫn rỗng, theo đúng D21)
- **Trạng thái cài đặt**: **Planned**
- **Ngày**: 2026-10-22
- **Người quyết định**: Tác giả đồ án (cần chốt)
- **Liên quan**: [ADR-0010](#adr-0010), [ADR-0009](#adr-0009), [ADR-0015](#adr-0015), FR11, N1, N8

### Bối cảnh

Hai ràng buộc đang kéo ngược nhau.

**Ràng buộc soundness** ([ADR-0010](#adr-0010)): chỉ
`decide`, tức kernel Lean phải tự tính toàn bộ phép quét. Đo được trên máy dev:
2^12 ≈ 1s, 2^14 ≈ 7s, 2^16 ≈ 50s, 2^18 **thất bại** (hết heartbeat ở `whnf`,
và định lý khi đó mang `sorryAx` — thất bại *im lặng* nếu chỉ xem build có xanh).

**Ràng buộc quy mô** (N8): chi phí là `|S| × |P| × số cặp`. Mỗi khái niệm mở
nhân đôi `|P|` ([ADR-0003](#adr-0003)). Một
văn bản thật sẽ vượt 2^14 rất nhanh.

Lối thoát hiển nhiên là chạy phép quét **đã biên dịch** — nhanh hơn kernel nhiều
bậc. Nhưng `native_decide` sinh một axiom **đặt tên theo từng định lý**
(`<tên>._native.native_decide.ax_1_1`), và `bv_decide` cũng vậy ngay khi goal
thật sự phải gọi SAT solver (`<tên>._native.bv_decide.ax_1_5`). Cả hai phá
whitelist. Dùng chúng là đổi soundness lấy tốc độ, mà soundness là G1 — mục tiêu
số một.

### Quyết định được đề xuất

Tách **tìm kiếm** khỏi **kết luận**.

1. Phép tìm kiếm **được phép** chạy đã biên dịch, ngoài kernel, và được coi là
   **không tin cậy** — cùng hạng với `pipeline/`
   ([ADR-0011](#adr-0011)).
2. Bất cứ điều gì báo cáo **là đã kiểm chứng** phải được chống lưng bởi một định
   lý mà **kernel đã tự tính** (`decide`, hoặc `decide +kernel`), và phải qua
   audit axiom theo whitelist.
3. Mọi thứ không có chứng chỉ như vậy phải được **dán nhãn rõ là chưa kiểm
   chứng**, không được trình bày lẫn với kết luận đã kiểm.

#### Điều cốt lõi: bất đối xứng giữa tồn tại và phổ quát

Đây là lý do quyết định này khả thi, và cũng là giới hạn của nó.

| Loại khẳng định | Chứng chỉ | Chi phí kernel |
|---|---|---|
| **Tồn tại** — "hai điều này xung đột tại `(π, s)`" | Chính `(π, s)` và hai `NormId` | **Một điểm**: `isConflictAt A n₁ n₂ π s = true` bằng `decide`. Hằng số, không phụ thuộc `\|S\|` |
| **Phổ quát** — "nhất quán trên toàn scope" | Không có chứng chỉ nhỏ nào | **Toàn miền**: kernel phải quét hết. Đúng bằng chi phí hiện tại |

Nói cách khác: tìm kiếm biên dịch giúp được **phát hiện xung đột**, và **không
giúp gì** cho khẳng định nhất quán. Đó không phải thiếu sót của bản thiết kế mà
là bản chất của hai loại mệnh đề.

#### Bản thực thi đã biên dịch ĐƯỢC phép khẳng định

- "Đây là một phản ví dụ ứng viên": hai `NormId`, một `π`, một `s`. Sau đó
  kernel kiểm lại **một điểm** đó và cấp chứng chỉ. Đây là đường đi chính và nó
  giữ nguyên soundness.
- "Phép quét này không tìm thấy xung đột nào" — như một **báo cáo tìm kiếm**,
  nêu rõ đã quét gì. Đây **không** phải `consistentOn`.
- "Validator thấy các khuyết điểm cấu trúc sau" — nhưng mỗi finding phải hoặc
  được kernel kiểm lại, hoặc dán nhãn chưa kiểm chứng. Lưu ý phát hiện chu trình
  ưu tiên hiện **chưa có chứng minh đúng đắn** nào, kể cả trong bản chạy bằng
  kernel.

#### Bản thực thi đã biên dịch KHÔNG được khẳng định

- **`consistentOn`, hay bất kỳ mệnh đề phổ quát nào.** Không có chứng chỉ nhỏ;
  cho phép điều này là đánh đổi G1 lấy tốc độ.
- **Nhãn `conflict` so với `conditionalConflict`.** Phân biệt hai nhãn là một
  mệnh đề phổ quát trên `P` ([ADR-0015](#adr-0015)),
  nên nó phải do kernel tính. Bản biên dịch chỉ được đề xuất nhãn.
- **Không xung đột trên phần `valid` loại bỏ** — việc này còn chưa được khẳng
  định ngay cả bây giờ, và không được phép lẫn vào.
- Bất cứ điều gì về **faithfulness** (G2). Không liên quan đến tốc độ; không
  bản thực thi nào khẳng định được.

### Hệ quả

**Tốt**
- Tốc độ ở đúng chỗ cần: tìm xung đột trên văn bản lớn.
- Whitelist axiom không đổi; `Cert` vẫn là một cổng whitelist đơn giản.
- Cơ sở tin cậy không rộng ra: bộ tìm kiếm nằm cùng hạng với `pipeline/`.
- Khớp với cách báo cáo đã có: `Result` vốn phân biệt phát hiện với khẳng định
  phạm vi.

**Xấu**
- **Khẳng định nhất quán không được lợi gì.** Trần 2^14 vẫn là trần cho
  `consistentOn`. Vì "nhất quán trên phần đã mã hóa" là đầu ra hay dùng nhất,
  lợi ích thực tế hẹp hơn vẻ ngoài.
- Hai đường code (biên dịch và kernel) có thể **lệch nhau**; lệch đó không phải
  lỗi soundness nhưng gây nhầm lẫn và cần test đối chiếu.
- Thêm một chế độ "chưa kiểm chứng" vào đầu ra, tức thêm chỗ cho người đọc hiểu
  sai. Nhãn phải rất rõ (N10).
- Lối thoát cho chiều phổ quát là một **định dạng chứng chỉ unsat** kiểu LRAT.
  Nhưng chính `bv_decide` đi đường đó, và trong 4.35 phần kiểm LRAT của nó lại
  chạy qua một native axiom — nên áp dụng ngây thơ sẽ **đưa axiom trở lại**.

### Những điều CHƯA kiểm

Nói rõ để không ai đọc ADR này như một kết quả đã đo:

1. **`decide +kernel` có nâng được trần hay không: chưa kiểm.** Chưa chạy thử
   lần nào.
2. **Tốc độ bộ tìm kiếm biên dịch so với `decide` trong kernel: chưa kiểm.** Số
   2^12…2^18 ở trên đo bằng `(List.range N).all` làm đại diện, **không** phải
   bằng `check` thật.
3. **Chi phí kiểm lại một điểm bằng kernel ở `|S|` thực tế: chưa kiểm.** Lập
   luận rằng nó là hằng số nghe hợp lý nhưng chưa đo.
4. **Một định dạng chứng chỉ cho chiều phổ quát mà không cần native axiom: chưa
   khảo sát.**
5. Toàn bộ ADR này **chưa có code**. `LexProof/Cert/` rỗng, đúng theo D21.

### Kiểm chứng

Proof (mọi kết luận đã kiểm chứng có `#print axioms` sạch) + Test (đối chiếu
đường biên dịch với đường kernel trên cùng đầu vào) + Review (nhãn "chưa kiểm
chứng" phải đọc hiểu được, N10).

### Trong code

Chưa có gì. Hiện mọi phép quét chạy trong kernel qua `decide`, nên câu hỏi này
còn là lý thuyết — và nó sẽ trở thành cấp thiết đúng lúc module `Laws` thật đầu
tiên vượt trần.

<a id="adr-0021"></a>

## ADR-0021: Ràng buộc toàn vẹn `Atoms.valid`

- **Status**: Accepted
- **Trạng thái cài đặt**: Implemented
- **Ngày**: 2026-10-22
- **Người quyết định**: Tác giả đồ án
- **Liên quan**: [ADR-0003](#adr-0003), [ADR-0006](#adr-0006), [ADR-0011](#adr-0011), [ADR-0018](#adr-0018), N2, N8

### Bối cảnh

Tình huống được mô hình bằng một structure các trường hữu hạn
([ADR-0006](#adr-0006)), nên không gian tình huống là
**tích Descartes** của các trường. Tích đó chứa những tổ hợp **không thể xảy
ra**: "chưa quá hạn" cùng với "đã quá 30 ngày kể từ hạn", hay "doanh nghiệp
nhỏ" cùng với "doanh nghiệp niêm yết".

Hai hậu quả, cả hai đều xấu:

1. **Báo nhiễu.** Bộ kiểm báo một xung đột tại một tình huống không tồn tại.
   Người duyệt mất thời gian, và tệ hơn, mất niềm tin vào công cụ.
2. **Lãng phí ngân sách.** Những điểm bất khả thi vẫn tốn thời gian kernel, mà
   ngân sách thì rất chật (N8).

Cách khắc phục sai lầm là nhúng điều kiện bất khả thi vào từng `Cond` của từng
norm — lặp lại, dễ sai, và làm lẫn "luật nói gì" với "thế giới ra sao".

### Quyết định

`Atoms` mang thêm một trường:

```lean
structure Atoms (S P : Type) where
  sit   : List (String × (S → Bool))
  param : List (String × (P → Bool))
  valid : P → S → Bool := fun _ _ => true
```

`valid π s` nói cặp đó **có thể xảy ra**. Bộ kiểm chỉ xét cặp `valid`. Mặc định
nhận tất cả, nên văn bản không cần ràng buộc thì không bị ảnh hưởng gì.

Mọi định lý được phát biểu **tường minh** trên phần `valid`:

- (a) phản ví dụ được báo kèm `A.valid c.params c.situation = true`;
- (b) `consistentOn` chỉ loại trừ xung đột tại các điểm có `valid = true`;
- (e) hai nhãn được phân biệt bằng cách lượng hóa trên các `π` **valid**.

Và `Scope` ghi **số điểm bị loại trên tổng số** (`validExcluded`,
`validTotal`), không chỉ một `Bool` — để người đọc thấy được kết luận hẹp hơn
các con số thô bao nhiêu.

### Hệ quả

**Tốt**
- Giảm báo nhiễu đúng chỗ, bằng một khai báo duy nhất cho cả văn bản thay vì
  lặp trong từng norm.
- Tách rành mạch "luật quy định gì" (`Cond`) khỏi "thế giới có thể thế nào"
  (`valid`).
- Giảm ngân sách thật: `validExcluded` điểm không bao giờ được quét.
- Vì mỗi định lý đều nói rõ "trên phần valid", không có khẳng định nào bị phóng
  đại một cách âm thầm.

**Xấu — và đây là điều phải nhớ**
- **`valid` mở rộng trust base.** Một `valid` quá mạnh **che xung đột thật**, và
  **không định lý nào phát hiện được**: mọi định lý đều có dạng "trên phần
  valid", nên chúng vẫn đúng và vẫn vô nghĩa. Đây là bề mặt tin cậy *mới*, và
  là bề mặt dễ bị lạm dụng nhất trong toàn hệ thống — vô tình hay cố ý, viết
  `valid := fun _ _ => false` làm mọi văn bản trở nên "nhất quán".
- `valid` phải được **duyệt như duyệt một norm**: nó là một khẳng định về thế
  giới, không phải một tối ưu hóa. Checklist duyệt trong
  [../conventions.md](conventions.md) phải có nó.
- `Scope.validExcluded` chỉ là một **con số**: nó nói *bao nhiêu* điểm bị loại,
  không nói *điểm nào*. Người đọc chưa thể kiểm `valid` từ báo cáo.
- `validIsTrivial`/`validExcludedOf` phải quét toàn miền để đếm, nên bản thân
  việc báo cáo cũng tốn một lần quét.

### Kiểm chứng

Proof (mọi định lý mang điều kiện `valid` tường minh; `scopeOf_spec` chứng minh
`validExcluded ≤ validTotal`) + Test (`Tests.restriction_is_counted`,
`Tests.valid_excludes_the_conflict`, `Tests.no_restriction_counted`) + **Review**
— và Review là phần quan trọng nhất ở đây, vì đó là bằng chứng duy nhất cho
việc `valid` không quá mạnh.

### Trong code

`Atoms.valid` trong `LexProof/Core/Norm.lean`. `validPoints`, `validExcludedOf`,
`Scope.validExcluded`, `Scope.validTotal`, `Scope.isRestricted`,
`Internal.cands` (lọc theo `valid`), `coApplyPoint?` trong
`LexProof/Verify/Conflict.lean`. Bảng trust base:
[../requirements.md#traceability](requirements.md#traceability) mục 3.

<a id="adr-0022"></a>

## ADR-0022: Tình huống là phép gán trị cho bảng atom (V0, chỉ thêm)

- **Status**: **Accepted cho tầng bổ sung** (bảng atom, phép gán, finding của bảng, kiểm theo cặp không ràng buộc, `analyzeP`); **Proposed / mở** cho khẳng định rộng hơn (thay hẳn `Atoms S P`, đưa ràng buộc vào bộ kiểm, `Scope` và D23 mới) — ngày chốt tầng bổ sung: 2026-10-30
- **Trạng thái cài đặt**: **Implemented** cho tầng bổ sung (`Core/AtomTable.lean`, `Verify/ProjectedCheck.lean`, `Verify/AnalyzeProjected.lean`); `check`/`analyze` **không đổi** và không gọi tầng này. **Planned/Open** cho phần còn lại
- **Ngày**: 2026-10-30
- **Người quyết định**: Tác giả đồ án (cần chốt)
- **Liên quan**: [ADR-0003](#adr-0003), [ADR-0006](#adr-0006), [ADR-0009](#adr-0009), [ADR-0019](#adr-0019), [ADR-0020](#adr-0020), [ADR-0021](#adr-0021), [../experiments.md#situation-model](experiments.md#situation-model), [../experiments.md#situation-model-experiment](experiments.md#situation-model-experiment), N8, N9

### Bối cảnh

Hiện tại mỗi văn bản tự khai một `structure S` và `structure P`, hai instance
`Finite` viết tay, và một bảng `Atoms` mà bộ đọc là hàm Lean tùy ý
([ADR-0006](#adr-0006), [ADR-0009](#adr-0009)).
Hệ quả đã phân tích ở [docs/experiments.md#situation-model](experiments.md#situation-model): kernel không
kiểm được "S là tích các trường độc lập", không đếm được miền lớn mà không
liệt kê, `valid` là hàm mờ ([ADR-0021](#adr-0021)), và
một module `Laws` phải sinh mã Lean (hai structure và instance) thay vì dữ liệu.

[docs/experiments.md#situation-model-experiment](experiments.md#situation-model-experiment) đo rủi ro lớn
nhất của hướng thay thế (bảng tra có đắt trong kernel không): trên hai cặp thật,
tỉ lệ chi phí B/A ≈ 1,07 và thời gian gần tuyến tính theo số điểm.

### Quyết định (đề xuất)

Thêm — **không sửa gì có sẵn** — một tầng dữ liệu:

- **Bảng atom** (`AtomTable`): danh sách atom, mỗi atom có tên, miền (`Bool` hoặc
  enum có tên giá trị) và chuỗi nguồn (khoản luật). Mỗi dải của một nhóm ngưỡng là
  một giá trị enum mang khoản nguồn riêng, cho người duyệt.
- **Phép gán** (`Valuation t`): một chỉ số giá trị cho mỗi atom, nằm trong miền.
  Kiểu tình huống của văn bản là `Valuation bảng`.
- **Cắm vào API hiện tại**: `Finite (Valuation t)` là một instance của lớp `Finite`
  có sẵn; `atomsOf` dựng một `Atoms (Valuation ts) (Valuation tp)` thường (bộ đọc
  "atom `i` có giá trị `v`"), `valid` giữ mặc định. `check`, `analyze`, `scopeOf` nhận
  nó không đổi.
- **Ràng buộc toàn vẹn là cây `Cond`** trên cùng các bộ đọc; V0 chỉ định nghĩa dữ
  liệu và cách đánh giá (`icsEval`), **không** đưa vào bộ kiểm.

Đã chứng minh trong V0: (P1) mỗi phép gán xuất hiện đúng một lần trong `enum`;
(P2) `Finite.card = tích kích thước miền` (và `card_eq_prod`, phát biểu trên bảng);
(P3) một phép gán một phần nằm trong miền, không gán hai giá trị cho một atom, mở
rộng được thành phép gán đầy đủ nếu mọi miền khác rỗng (**chưa** có ràng buộc).

### Hệ quả

**Tốt**
- Tích các trường trở thành **định lý** thay vì quy ước; bộ đọc là tra bảng sinh từ
  dữ liệu, không còn là hàm tùy ý.
- Số điểm đếm được bằng phép nhân, không cần liệt kê (nền cho `Scope` mới).
- Module `Laws` có thể là **bảng + ràng buộc + norm**, đúng hình dạng các bảng B1/B2
  của slice1-notes; không còn phải viết instance `Finite` tay (N9).

**Xấu / chưa giải quyết**
- **Không giải quyết**: nâng phản ví dụ đã chiếu thành điểm thật **khi có ràng buộc**
  (cần thỏa mãn được ràng buộc trên các atom chung); `Scope` (`validExcluded`,
  `validTotal`, `excludedPoints` vẫn quét `enum`); D23 (`coApplyPoint?` vẫn quét toàn
  miền); `Finite.card` vẫn là `enum.length`.
- Bộ đọc đọc ngoài miền trả `0` im lặng nếu bảng/đặc tả sai; V0 chỉ có kiểm
  `readersOk`, chưa nối vào `validate`.
- **Trust base đổi hình dạng hơn là nhỏ đi**: biên dải, nhãn và tính đủ của ràng
  buộc chỉ còn là chữ trên bảng; kernel không kiểm.
- Ngưỡng số phải chia dải tay; thêm ngưỡng mới ở điều khác nghĩa là chia lại dải.
- Số đo chi phí chỉ từ hai cặp cấm × cấm, một máy; xem
  [docs/experiments.md#situation-model-experiment](experiments.md#situation-model-experiment) §7.
- Bảng phải là **mã Lean sinh ra** (kernel thấy được); nếu là dữ liệu đọc lúc chạy
  thì bộ phân tích cú pháp vào trust base. Chưa chốt.

### Kiểm chứng

Proof (`Valuation.nodup_enum`, `Valuation.count_enum`, `Valuation.card_eq`,
`card_eq_prod`, `PartialAssign.extend`; `#print axioms` ⊆ whitelist) + Test (các
`example` bằng `decide` trên bảng ba atom) + Experiment (đo chi phí kernel).

### Trong code

`LexProof/Core/AtomTable.lean` và hai dòng `import` (`LexProof.lean`,
`Cert/Audit.lean`). Không file Lean nào khác bị sửa.

### Bằng chứng đã có sau khi đề xuất (2026-10-30) — trạng thái vẫn **Proposed**

- **Đã chứng minh** (không ràng buộc): bảng không finding ⇒ không gian khác rỗng (A2); kiểm theo cặp trên các atom
  cặp đó đọc là sound (B2) và mọi ứng viên thành xung đột thật khi miền khác rỗng (B3); số điểm duyệt = tích miền
  các atom đã đọc (B4). Xem [docs/design.md#design-core](design.md#design-core) §10–11, `Verify/ProjectedCheck.lean`.
- **Phát hiện A0**: bảng có enum rỗng làm `analyze` trả `consistentOn` rỗng mà validator im lặng; `tableFindings` chặn được
  nhưng **chưa nối** vào `validate`.
- **Đã đo (B5)**: trên cặp 12.3.c × 13.2, kiểm theo cặp giữ chi phí gần như hằng khi thêm atom không ai đọc, trong khi
  toàn miền nhân đôi; hai bên cho cùng kết quả (cả khi có xung đột thật).
- **Vẫn thiếu**: trường hợp có ràng buộc (thỏa mãn được trên các atom chung), `Scope` mới, D23, bộ bọc cho cả danh sách
  norm, nối vào `analyze`; số đo chỉ từ hai cặp cấm × cấm trên một máy.
- Các ADR [0003](#adr-0003), [0009](#adr-0009),
  [0020](#adr-0020) còn trích trần "2^14" / "2^14 ≈ 7 s" từ phép đo đại diện; theo
  quy ước ADR (không sửa nội dung cũ) chúng giữ nguyên, số đúng nằm ở N8.

### Cập nhật 2026-10-30 (lần 2) — quyết định Accepted cho tầng bổ sung

**Phạm vi được chấp nhận.** Chỉ phần *thêm vào*, không sửa định nghĩa hay định lý nào có sẵn: `AtomTable`/`Valuation`
(P1–P3), `tableFindings`/`readerFindings`, kiểm theo cặp không ràng buộc (B2, B3, B4) và cửa vào `analyzeP`
(W1–W4). Lý do: có chứng minh kernel, `#print axioms` ⊆ whitelist, audit tự động bao phủ, có ví dụ `decide`, và đã so
với `analyze` hiện có (kết quả trùng ở các ca nhỏ và ở cặp 12.3.c × 13.2).

**Bằng chứng, nói thẳng.**
- `analyzeP`: không phải `.invalid` ⇒ mọi kiểm tra im lặng, miền khác rỗng, bộ đọc trỏ atom có thật (W1);
  `.consistentOn` ⇒ không có `Conflict` giữa hai norm bất kỳ của danh sách ở `(π, s)` bất kỳ, kể cả cặp khác act và cặp
  `(n, n)` (W2); `.conflicts` ⇒ mỗi cặp được liệt kê là xung đột thật ở một điểm của miền đầy đủ (W3/W4 soundness);
  và **mọi** cặp cùng act thật sự xung đột đều được liệt kê (W4 completeness, tương đối với `Conflict` không ràng buộc).
- Đo B5 (hai cặp, một máy): kiểm theo cặp giữ chi phí gần như hằng khi thêm atom không ai đọc. **Atom thêm là nhân tạo**;
  lợi ích thật chưa đo được cho đến khi có một bảng thật.

**Khẳng định rộng hơn vẫn mở.**
- *Ràng buộc toàn vẹn* chưa vào bộ kiểm: B3 chỉ cho trường hợp `valid` mặc định, nên một xung đột được báo có thể nằm ở
  tình huống không thể xảy ra trong thực tế; nhu cầu còn lại là nâng phép gán thỏa các ràng buộc trên các atom chung.
- *`Scope`* của `analyze` vẫn báo tích đầy đủ và quét `enum`; `analyzeP` có `ProjScope` riêng nhưng chưa thay thế.
- *D23* (`coApplyPoint?`) và `resolutionOf?` chưa có bản theo bảng; `analyzeP` không xét ưu tiên ngoài `Norm.resolved`.
- Chưa có bảng thật của một văn bản; mọi số đo trên hai cặp cấm × cấm.
- Thay hẳn `Atoms S P` bằng bảng (V-full) **không** được chấp nhận ở đây.

<a id="adr-0023"></a>

## ADR-0023: Báo cáo do một lệnh sinh, kèm định lý kernel của từng kết quả chính

- **Status**: **Accepted** cho công cụ nháp
- **Trạng thái cài đặt**: **Implemented** (Python, không tin cậy): `pipeline/report.py`, `eval/report/Dump.lean`
- **Ngày**: 2026-10-31
- **Liên quan**: [ADR-0011](#adr-0011), FR9, FR10

### Bối cảnh

Một kết quả như «consistentOn» dễ bị đọc quá mức, nhất là khi mô-đun không có cặp modality nào có thể xung đột.

### Quyết định

Báo cáo tiếng Việt chỉ do `pipeline/report.py` sinh, không sửa tay. Nó luôn có biểu ngữ trạng thái, mục phạm vi và mục «KHÔNG nói gì». Với mỗi kết quả chính nó nêu tên định lý kernel (đọc từ mã nguồn) và việc máy diễn giải có khớp phát biểu không; không có định lý thì ghi «chưa có định lý kernel cho kết quả này». `reviewed` bị từ chối nếu phiếu ca thử chưa đủ hoặc mô-đun đã đổi so với mã băm trong phiếu.

### Hệ quả

- Công cụ không tin cậy: nó có thể trình bày sai; test (`pipeline/tests/test_report.py`) chỉ bắt các sai đã nghĩ tới.
- `reviewed` chỉ ghi nhận phiếu đủ chữ; không kiểm danh tính hay nội dung.
- Mã băm tệp phụ thuộc kết thúc dòng (Git LF, Windows CRLF); báo cáo ghi cả hai cách băm.
- Hàng nào của phiếu có «bản nháp AI» trong cột Ghi chú được coi là câu trả lời lấy theo bản nháp AI: biểu ngữ của báo cáo `reviewed` nêu số hàng đó (vd. 37/37) và nói đây không phải trả lời độc lập. Đây là cách ghi nhận qua cụm từ trong ghi chú; công cụ không kiểm được ghi chú có đúng sự thật hay không.

<a id="adr-0024"></a>

## ADR-0024: Bước dịch điều khoản dán tay, đầu ra là JSON kiểm tra được, không phải mã Lean

- **Status**: **Accepted** cho bước dịch nháp
- **Trạng thái cài đặt**: **Tested** (Python, không tin cậy): `pipeline/translate.py`, `pipeline/tests/test_translate.py`, `eval/translate/article19.gold.json`. Chưa chạy với một câu trả lời LLM thật.
- **Ngày**: 2026-11-14
- **Liên quan**: [ADR-0011](#adr-0011), FR3, FR4

### Bối cảnh

FR3 cần một bước dịch điều khoản thành dữ liệu `Norm`. Gọi API cần thêm phụ thuộc, khóa và chi phí; người phụ trách chọn chưa làm việc đó (2026-11-14).

### Quyết định

1. `translate.py prompt --article N` in câu lệnh (chữ của điều từ `data/segmented`, lược đồ, quy tắc). Người dùng dán vào LLM và lưu câu trả lời thành JSON.
2. LLM chỉ trả **dữ liệu** (atom, norm, `not_encoded`, `assumptions`), không trả mã Lean. Các tham chiếu điều khoản là chuỗi theo văn phạm của `Core/ClauseRef.lean`.
3. `translate.py check` từ chối (thoát mã 1) khi: tham chiếu không phân tích được hoặc đơn vị không tồn tại; `quote` không nằm nguyên văn trong đơn vị nguồn; atom hoặc nhãn không tồn tại; norm thuộc điều khác; **có khoản không được norm hay `not_encoded` nhắc tới**; `not_encoded` thiếu lý do. Đây là fail closed ở mức cấu trúc.
4. `translate.py lean` chỉ chạy sau khi `check` sạch và ghi bản nháp Lean **ngoài** thư viện (`eval/translate/...`), có dòng «DRAFT, NOT HUMAN-REVIEWED» và các `assumptions` trong phần đầu. Đưa vào `LexProof/Laws/` là quyết định của người, sau khi duyệt.
5. Kiểm tra cuối cùng là `pfindings` và `analyzeReport` của Lean trên bản nháp, không phải script Python.
6. `translate.py compare` so từng norm với một bản dịch tay (nhận diện atom theo nguồn và nhãn, không theo tên) để đo độ lệch. Khác tên act cũng được báo.

### Bổ sung 2026-11-18

- Norm có trường tùy chọn `references`; `check` đòi mỗi dẫn chiếu là đơn vị có thật (điều, khoản, điểm), không phải «nhánh» hay «tiêu đề». Danh mục dùng để Lean kiểm dẫn chiếu treo trong bản nháp và module sinh ra gồm mọi điều, khoản, điểm của văn bản đã tách.
- Ví dụ trong lược đồ của câu lệnh dùng số của điều đang dịch (trước đây luôn là 19).

### Hệ quả

- `check` sạch **không** nói bản dịch đúng luật. Nó chỉ bắt lỗi máy dễ bắt (bịa trích dẫn, bỏ khoản).
- Bản `article19.gold.json` do cùng người viết bản mã hóa tay chép lại từ `AlcoholSale.lean`; nó chứng tỏ đường ống chạy, không đo chất lượng LLM. Phép đo thật cần một câu trả lời LLM do người dán.
- Bước tự động gọi API và vòng sửa lỗi FR4 chưa làm.

<a id="adr-0025"></a>

## ADR-0025: Một lệnh cho đường nháp: gộp các bản dịch đã kiểm, chạy Lean, báo cáo nháp ngoài `reports/`

- **Status**: **Accepted** cho đường nháp (bước 1 của `docs/roadmap.md`)
- **Trạng thái cài đặt**: **Tested** (Python, không tin cậy): `pipeline/run.py`, `pipeline/tests/test_run.py`
- **Ngày**: 2026-11-18
- **Liên quan**: [ADR-0023](#adr-0023), [ADR-0024](#adr-0024), FR3, FR10

### Bối cảnh

Các mảnh (văn bản đã tách, bản dịch JSON, kiểm tra cấu trúc, bản nháp Lean, `analyzeReport`) chạy rời nhau; kiểm tra nhất quán *trong một văn bản* cần các điều được kiểm **cùng nhau**, không từng điều một.

### Quyết định

1. `pipeline/run.py FILE.json ...` nhận các bản dịch của **một** văn bản (mỗi tệp một điều) và dừng nếu văn bản đã tách không còn khớp tệp trích.
2. Mỗi tệp qua `translate.check`; tệp có phát hiện, đọc không được, sai lược đồ, trùng điều, hoặc khác `doc_type`/`effective` thì **bị từ chối và được liệt kê**, không gộp.
3. Các tệp được nhận gộp thành một bản nháp Lean; tên atom và id norm được gắn tên điều («Điều 5 · ...»). Hai điều không bao giờ dùng chung atom do trùng tên ngẫu nhiên; đổi lại, khái niệm thật sự dùng chung bị tách đôi (cần bảng thuật ngữ FR2).
4. Kết quả ba giá trị lấy từ đầu ra Lean (`pfindings`, dòng `KẾT QUẢ:`); mọi trường hợp không đọc được, Lean lỗi hoặc có finding đều là «không biết». Kết quả là **Evaluated**, không có định lý kernel cho bản nháp.
5. Báo cáo ghi vào `eval/run/` (không vào `reports/`, vốn chỉ dành cho `report.py`), luôn có: biểu ngữ BẢN NHÁP, phạm vi theo điều (đã dịch / bị từ chối / chưa dịch), `not_encoded`, các giả định của bản dịch, đầu ra Lean, mục «KHÔNG nói gì», và ghi chú rằng văn bản khác (Level 2) không được xét.

### Hệ quả

- Có một đường chạy từ bản dịch tới báo cáo; bước dán tay vẫn là của người.
- Chưa có đường từ bản nháp đã duyệt sang `LexProof/Laws/` (bước 2).
- Nếu muốn kết quả kernel cho bản nháp, cần sinh định lý `decide +kernel` như `AlcoholSale.consistent`; chưa làm vì kích thước bản nháp có thể làm kernel chậm.

<a id="adr-0026"></a>

## ADR-0026: Đưa bản dịch đã duyệt vào `LexProof/Laws/` bằng phiếu có ghim sha256, kèm định lý kernel

- **Status**: **Accepted** (bước 2 của `docs/roadmap.md`)
- **Trạng thái cài đặt**: **Tested** (Python, không tin cậy): `pipeline/promote.py`, `pipeline/tests/test_promote.py`. Chưa có module thật nào được đưa vào: cần một phiếu do người điền.
- **Ngày**: 2026-11-18
- **Liên quan**: [ADR-0011](#adr-0011), [ADR-0024](#adr-0024), [ADR-0025](#adr-0025)

### Bối cảnh

Ranh giới tin cậy (ADR-0011) đòi hỏi đầu ra LLM phải được người phê duyệt trước khi vào `Laws`. Trước đây việc này làm tay, không có bản ghi nào nối một module với lần duyệt.

### Quyết định

1. `promote.py sheet` lập phiếu duyệt Markdown cho một bản dịch: mỗi norm, mỗi giả định, mỗi khoản để ngoài là một hàng có ô đánh dấu; phiếu ghi sha256 của bản dịch.
2. `promote.py promote` từ chối nếu: bản dịch có phát hiện của `check`; sha256 trong phiếu khác bản dịch hiện tại; thiếu người duyệt hoặc ngày; hàng nào không có đúng một ô được đánh dấu; norm bị bác mà không có lý do; **bất kỳ giả định nào bị bác** hoặc **bất kỳ khoản để ngoài nào không được đồng ý** (khi đó bản dịch phải làm lại); không còn norm nào được chấp nhận; các phiếu gộp có người duyệt hoặc ngày khác nhau; module đã tồn tại.
3. Norm bị bác chuyển thành mục `notEncoded` kèm lý do của người duyệt, không bị bỏ lặng lẽ.
4. Module sinh ra có `status := .reviewed`, các định lý `refs_parse` (mọi tham chiếu phân tích được), `silent` (`pfindings = []`), và `consistent` + `no_conflict` hoặc `has_conflict`, tất cả `decide +kernel`. Kết quả được chạy thử trước để viết đúng định lý; kernel kiểm khi `lake build`.
5. Module được import vào `LexProof.lean` và `Cert/Audit.lean`; nếu `lake build` (gồm hai audit) thất bại thì cả ba tệp được trả về như cũ.

### Hệ quả

- «Đã duyệt» chỉ có nghĩa: một người đánh dấu mọi hàng của một phiếu gắn với đúng bản dịch đó. Công cụ không kiểm danh tính hay độ đúng.
- Thời gian kernel tăng theo số norm: 25 norm của Điều 5 và Điều 19 mất khoảng 90 giây.
- Các khái niệm dùng chung giữa các điều vẫn bị tách đôi (như ADR-0025) cho tới khi có bảng thuật ngữ (FR2).

<a id="adr-0027"></a>

## ADR-0027: Bảng thuật ngữ dùng chung cho act và atom (FR2) — phác thảo

- **Status**: **Accepted** 2026-11-20 (người phụ trách dự án; ba câu hỏi đã trả lời ở mục cuối)
- **Trạng thái cài đặt**: bước 1 **Tested** (`pipeline/glossary.py`, `pipeline/tests/test_glossary.py`, bảng hạt giống `data/glossary/44-2019-QH14.json`, mọi mục `proposed`); bước 2 **Tested** (`translate.py prompt --glossary`, `check` chế độ bảng, `unapproved_terms`; xem «Bước 2 đã làm»); bước 3 **Tested** (`materialize`, `run.merge` theo id, chặn ở `promote.py`; xem «Bước 3 đã làm»); bước 4 **Tested** (`glossary.py sheet`/`apply`, phiếu trống `docs/review/luu-tru-phieu-da-duyet.md#duyet-bang-thuat-ngu-44-2019-QH14`; xem «Bước 4 đã làm»); bước 5 **đã đo, kết quả âm** (xem «Bước 5: kết quả» và `eval/translate/RECORD.md` «Lần 4»). Bảng đã được duyệt 2026-11-21 (xem «Kết quả duyệt»)
- **Ngày**: 2026-11-20
- **Liên quan**: FR2, [ADR-0004](#adr-0004) (act là id mờ), [ADR-0024](#adr-0024), [ADR-0025](#adr-0025), [ADR-0026](#adr-0026)

### Bối cảnh: vì sao cần

Hiện mỗi bản dịch tự đặt tên act và atom, và khi gộp các điều (`run.py`, `promote.py`) mọi atom bị gắn tên điều («Điều 5 · …») để không gộp nhầm. Hệ quả đo được (`eval/translate/RECORD.md`):

- Điều 15 dùng act `duoc_cap_phep_san_xuat_ruou_cong_nghiep`, Điều 5 dùng `kinh_doanh_ruou_bia`: **không cặp norm nào so được**, nên việc thêm Điều 15 không thêm phép kiểm nào (vẫn 32 cặp). Quan hệ «có giấy phép» giữa lệnh cấm ở Điều 5 khoản 11 và điều kiện cấp phép ở Điều 15 không được biểu diễn.
- Cùng một khái niệm («độ cồn từ 15 độ trở lên», «địa điểm là cơ sở y tế») có tên khác nhau ở mỗi bản dịch và ở bản mã hóa tay, nên `compare` phải đoán theo nguồn.
- Điều 5 có 14 act cho 20 norm; `consistentOn` gần như rỗng vì phần lớn cặp khác act.

Một kiểm tra *trong một văn bản* chỉ có nghĩa khi các điều nói cùng một thứ bằng cùng một tên.

### Phương án đề xuất

**1. Một tệp thuật ngữ cho mỗi văn bản**, ví dụ `data/glossary/44-2019-QH14.json`, là dữ liệu (không phải code), được người duyệt:

```json
{ "doc_id": "44/2019/QH14",
  "acts":  [ { "id": "kinh_doanh_ruou", "gloss": "mua bán, sản xuất rượu để kiếm lời",
               "sources": ["Điều 5 khoản 11 nhánh (i)", "Điều 15"], "status": "approved" } ],
  "atoms": [ { "id": "co_giay_phep_kinh_doanh_ruou", "kind": "situation", "domain": "bool",
               "gloss": "chủ thể có giấy phép kinh doanh rượu còn hiệu lực",
               "sources": ["Điều 5 khoản 11 nhánh (i)", "Điều 15 khoản 4"], "status": "approved" },
             { "id": "do_con", "kind": "situation",
               "domain": [ {"label": "dưới 5,5 độ", "source": "Điều 15 khoản 5"},
                           {"label": "từ 5,5 đến dưới 15 độ", "source": "Điều 13"},
                           {"label": "từ 15 độ trở lên", "source": "Điều 5 khoản 9"} ],
               "status": "approved" } ] }
```

**2. Bản dịch dùng id của bảng.** Câu lệnh liệt kê các mục đã duyệt (id + giải thích). Trong JSON dịch, `{"sit": "co_giay_phep_kinh_doanh_ruou"}` chỉ tới mục bảng; thuật ngữ mới phải ghi vào một phần riêng `glossary_proposals` (id, gloss, nguồn), không được tự dùng.

**3. Chặn thuật ngữ chưa duyệt (AC của FR2).** `check` cho phép đề xuất nhưng `promote.py` từ chối mọi norm dùng act hoặc atom có `status` khác `approved`. `run.py` vẫn chạy bản nháp nhưng báo rõ các thuật ngữ chưa duyệt.

**4. Gộp theo id.** Atom của bảng không bị gắn tên điều: cùng id ở hai điều là **một** atom. Atom riêng của một điều (chưa vào bảng) vẫn gắn tên điều như hiện nay. Nhờ vậy Điều 5 và Điều 15 có thể dùng chung `co_giay_phep_kinh_doanh_ruou` và cùng act.

**5. Phiếu duyệt thuật ngữ** (cùng kiểu phiếu của ADR-0026, ghim sha256 bảng): mỗi mục một hàng «Chấp nhận / Bác», kèm lý do. Duyệt bảng đi trước duyệt norm dùng bảng.

**6. Lean không đổi.** `Core` giữ nguyên; bảng chỉ quyết định tên và cách gộp atom trước khi sinh bảng atom của module. Không thêm giả định vào kernel.

### Rủi ro

- **Gộp nhầm**: hai khái niệm khác nhau chung một id che mất khác biệt (ví dụ «kinh doanh» và «bán»). Chỉ người duyệt bảng chặn được; công cụ chỉ bắt được miền giá trị không khớp.
- **Ngưỡng số**: các điều dùng ngưỡng khác nhau (15 độ ở Điều 5, 5,5 độ ở Điều 12 và 15). Một atom độ cồn chung phải là enum gồm các dải tách nhau; đã có `Core/NumericBands.lean` (`tiles`) để kiểm các dải nối liền.
- **Quan hệ giữa act** («bán» là một dạng «kinh doanh») không biểu diễn được bằng id mờ (ADR-0004). Ngoài phạm vi phác thảo này; ghi thành giới hạn.
- **Các bản dịch đã có** (Điều 5, 15, 19) đặt tên riêng; cần một bước ánh xạ tên cũ sang id của bảng, cũng phải được duyệt.

### Các bước nếu chấp nhận (mỗi bước nhỏ, có test)

1. Lược đồ bảng thuật ngữ và `check` của nó; một bảng hạt giống lấy từ atom của `AlcoholSale.lean` (trạng thái `proposed`).
2. Câu lệnh dịch liệt kê bảng; lược đồ dịch có `glossary_proposals`.
3. `run.py`/`promote.py` gộp theo id; `promote.py` chặn thuật ngữ chưa duyệt.
4. Phiếu duyệt thuật ngữ.
5. Thử lại Điều 5 + Điều 15 với act và atom chung, đo số cặp được kiểm tăng bao nhiêu.

### Bước 4 đã làm (2026-11-20)

- `glossary.py sheet FILE -o SHEET.md`: mỗi mục `proposed` một hàng (`T:act:<id>`, `T:atom:<id>`), ba lựa chọn Chấp nhận / Bác / **Để sau**; lý do bắt buộc khi bác.
  - Phiếu ghim sha256 của bảng; các mục đã quyết được liệt kê riêng, chỉ để đọc.
  - Vì phiếu chỉ gồm mục `proposed`, duyệt được theo **từng đợt**: mục mới (ví dụ đề xuất từ bản dịch) vào đợt sau.
- `glossary.py apply FILE SHEET`: từ chối nếu phiếu thiếu hàng, thiếu người duyệt hoặc ngày, đánh dấu sai, bác không lý do, hoặc sha256 khác bảng hiện tại. Khi từ chối thì không ghi gì vào bảng.
  - Khi nhận: ghi `status`, `reviewed_by`, `reviewed_on`, và `review_note` nếu có lý do. Mục «Để sau» giữ `proposed`, chỉ thêm `review_note`.
  - Chạy lại `check` trước khi ghi.
- Đây là cách duy nhất công cụ đổi trạng thái của một mục. Công cụ không kiểm ai là người duyệt.
- Trong lúc làm bước này phát hiện một lỗi ở `promote.ticked`: một lựa chọn rỗng (ô kết thúc bằng `<br>`) bị tính là đã đánh dấu.
  - Ô «☐ Chấp nhận<br>» bị đọc thành «Bác». Đã sửa và có test.
  - Các phiếu đã nộp (nhánh `phong-review-law`) không có ô như vậy.

### Bước 5: kết quả (2026-11-20)

- Quy trình: dịch Điều 5 với bảng; `glossary.py adopt` chép đề xuất vào bảng (vẫn `proposed`); dịch Điều 15 với bảng đã mở rộng; chạy `run.py` trên hai tệp. Cả hai bản dịch qua `check` ngay lần đầu.
- **Số cặp được kiểm không tăng:** 5 cặp khi không dùng bảng, **3 cặp** khi dùng bảng. Hai điều không có act chung, và kết quả vẫn rỗng về thông tin.
- Lý do: Điều 5 khoản 11 (cấm kinh doanh khi không có giấy phép) và Điều 15 (điều kiện để cơ quan *cấp* giấy phép) điều chỉnh hai hành vi khác nhau. Chúng nối với nhau qua một quan hệ giữa các mệnh đề, không qua một act chung.
- Bảng thuật ngữ đúng là không giải quyết được việc này. Đây là giới hạn «quan hệ giữa act» đã ghi ở mục Rủi ro.
- Bảng có tác dụng khi nhiều điều điều chỉnh cùng một hành vi (Điều 5 khoản 3 và Điều 19, cùng `ban_ruou_bia`). Bảng cũng làm lộ ra một rủi ro có thật: hai atom độc lập cho cùng độ cồn (`do_con`, `do_con_nguong_5_5`).
- Hệ quả cho lộ trình: muốn kiểm Điều 5 với Điều 15 thì cần **quy tắc nối** giữa các mệnh đề, ví dụ «được cấp phép ⇒ có giấy phép». Đó là thay đổi ở `Core`, chưa đề xuất ở đây; nếu làm thì cần một ADR riêng.

### Câu hỏi đã quyết (2026-11-20)

- Bảng **theo từng văn bản**.
- Người duyệt bảng: **Phong** (cùng người duyệt norm).
- «bán», «cung cấp», «khuyến mại» là **ba act riêng** (giữ G7 của bản mã hóa tay).

Bước 1 thêm một quy tắc chưa có ở trên: một nhãn của enum mà không khoản nào nêu (ví dụ phần bù «từ đủ 18 tuổi trở lên») phải có `note` giải thích, không được thiếu nguồn mà im lặng.

### Bước 2 đã làm (2026-11-20)

- Bản dịch bật chế độ bảng bằng khóa `"glossary": "data/glossary/44-2019-QH14.json"` (đúng một bảng cho mỗi văn bản; đường dẫn khác bị từ chối).
- Ở chế độ này `atoms` phải rỗng: mọi `act`, `sit`, `param` là id của bảng (trừ mục `rejected`) hoặc id trong `glossary_proposals`. Đề xuất được kiểm như mục của bảng (gloss, nguồn có thật, `note` cho nhãn không nguồn), không được ghi `status`, không được trùng id của bảng.
- Không có khóa `glossary` thì mọi thứ như trước (Điều 5, 15, 19 đã dịch vẫn qua `check`; câu lệnh mặc định không đổi).
- `check` in danh sách thuật ngữ đang dùng mà chưa `approved`. Việc **chặn** ở `promote.py` là bước 3.
- (Cho tới bước 3, `lean`, `run.py` và `promote.py` từ chối bản dịch dùng bảng. Bước 3 bỏ chặn này.)
- Bản dịch không ghim sha256 của bảng: nếu bảng đổi sau khi dịch, `check` dùng bảng mới. Phiếu norm ghim nó (bước 3).

### Bước 3 đã làm (2026-11-20)

- `translate.materialize`: bản dịch dùng bảng thành dạng thường. Chỉ atom mà norm dùng mới vào bảng atom (giữ thứ tự của bảng), tên là id, đánh dấu `shared`.
  - Lean cần một nguồn đọc được cho mỗi atom và mỗi nhãn, nên lấy nguồn đầu tiên. Nhãn chỉ có `note` thì lấy nguồn đầu tiên của atom.
  - Phần bị lược (các nguồn khác, ghi chú, giải thích, trạng thái) được in ở đầu bản nháp và đầu module («Glossary terms used», kèm sha256 bảng).
- `run.merge`: atom `shared` giữ id và chỉ xuất hiện **một lần** dù nhiều điều dùng; atom riêng vẫn gắn tên điều.
  - `run.admit` và `promote.py` từ chối tệp khi cùng một id có loại hoặc nhãn khác nhau giữa hai điều (hai đề xuất cùng id), hoặc hai điều dùng hai phiên bản bảng.
- Một đề xuất đã được chép vào bảng (cùng id, cùng loại và nhãn) được thay bằng mục của bảng, nên bản dịch không phải sửa.
- **Chặn (AC của FR2)**: `promote.py` tính thuật ngữ trên các norm *được chấp nhận*. Còn một act hay atom chưa `approved` (kể cả đề xuất) thì từ chối và liệt kê chúng.
- Phiếu norm của bản dịch dùng bảng có mục «0. Thuật ngữ bản dịch dùng» (chỉ để đọc) và dòng `sha256 bảng thuật ngữ`. Bảng đổi sau khi lập phiếu thì phiếu bị từ chối.
  - Hệ quả: duyệt thêm một mục bảng làm mọi phiếu norm đã lập trước đó hết hiệu lực. Vì vậy duyệt bảng trước, rồi mới lập phiếu norm.
- Test cho thấy tác dụng: «được phép khi KHÔNG phải cơ sở y tế» (Điều 5, thử) và 19.1 «cấm ở cơ sở y tế».
  - Với atom chung, Lean cho `consistentOn`. Với atom riêng của từng điều, Lean báo xung đột giả (`test_sharing_removes_a_spurious_conflict`).
- Còn hở: bản dịch không dùng bảng vẫn qua `promote.py` với atom riêng. Chưa bắt buộc dùng bảng, vì sẽ chặn các bản dịch Điều 5, 19 đang chờ duyệt.

### Câu hỏi ban đầu

- Bảng theo **văn bản** (đề xuất) hay dùng chung **nhiều văn bản** (gần Level 2)?
- Ai duyệt bảng: cùng người duyệt norm hay người khác?
- Mức chi tiết act: «bán», «cung cấp», «khuyến mại» là ba act (như bản tay, G7) hay một act với atom «hình thức»?

### Kết quả duyệt (2026-11-21)

Phong duyệt cả 61 mục qua `glossary.py apply`: chấp nhận 60, bác 1.

- Bác `co_giay_phep_hoac_dang_ky_kinh_doanh_ruou` («có giấy phép **hoặc** đã đăng ký»), lý do: «thiếu một trong hai đã vi phạm». Quyết định này khớp với việc Phong bác N:5.11.1 và A:13 ở phiếu Điều 5. Ở lần điền đầu, Phong chấp nhận mục này; khi được hỏi lại về chỗ mâu thuẫn, Phong đổi thành bác.
- Hệ quả: bản dịch Điều 5 lần 4 (`eval/translate/article5.glossary.llm.json`) không còn qua `check`, vì norm 5.11.i dùng mục đã bị bác. Điều 5 phải dịch lại, có hay không có bảng.
- Câu lệnh `prompt --glossary` giờ liệt kê thêm các mục bị bác, dưới tiêu đề «Mục ĐÃ BÁC», kèm lý do của người duyệt (`review_note`). Quy tắc 15 cấm dùng lại id đó và cấm đề xuất lại cùng nghĩa dưới id khác. Trước đây mục bị bác chỉ bị ẩn đi, nên người dịch không biết lý do và dễ đề xuất lại đúng cách đọc ấy. Câu lệnh dịch lại Điều 5: `eval/translate/prompt-article5.glossary-2.txt`.
- Bản dịch lại (`eval/translate/article5.glossary-2.llm.json`, máy kiểm, chưa ai đối chiếu) qua `check` và không dùng mục đã bác. Nó tách khoản 11 nhánh (i) thành hai atom đề xuất, `co_giay_phep_kinh_doanh_ruou` và `co_dang_ky_kinh_doanh_ruou`, và cấm khi thiếu một trong hai; 18 norm còn lại giống lần 4. Hai đề xuất đã được chép vào bảng bằng `glossary.py adopt` (trạng thái proposed) và chờ duyệt ở `docs/review/luu-tru-phieu-da-duyet.md#duyet-bang-thuat-ngu-44-2019-QH14-2`. Câu hỏi cho người duyệt: chữ «đăng ký» ở Điều 5 khoản 11 có cùng nghĩa với `co_dang_ky_kinh_doanh` (Điều 15 khoản 4) hay không.
- Phong duyệt hai đề xuất (2026-11-21, `glossary.py apply`): chấp nhận `co_giay_phep_kinh_doanh_ruou`; bác `co_dang_ky_kinh_doanh_ruou`, lý do «trùng với co_dang_ky_kinh_doanh». Bảng còn 61 mục đã duyệt, 2 mục bị bác. Bản dịch lần 2 không còn qua `check`.
- Dịch lại lần 3 (câu lệnh `eval/translate/prompt-article5.glossary-3.txt`, bản dịch `eval/translate/article5.glossary-3.llm.json`, máy kiểm, chưa ai đối chiếu): qua `check`, không đề xuất mục mới; khoản 11 nhánh (i) dùng `co_giay_phep_kinh_doanh_ruou` và `co_dang_ky_kinh_doanh`; 18 norm còn lại giống lần 2. Phiếu duyệt bản dịch: `docs/review/duyet-ban-dich-dieu-5-lan-3.md` (chưa điền).
- «Đã duyệt» nghĩa là một người đã tick đủ phiếu. Nó không chứng minh các giải thích đúng luật, và một người duyệt chưa đủ cho các mục gây tranh cãi như mục bị bác ở trên.

<a id="adr-0028"></a>

## ADR-0028: Norm suy ra — kiểm các điều điều chỉnh hai hành vi khác nhau

- **Status**: **Accepted** 2026-11-20 (người phụ trách dự án chọn hướng này thay cho «ràng buộc tình huống» và «ghi thành giới hạn»)
- **Trạng thái cài đặt**: bước 1 **Tested** (`pipeline/derived.py`, `run.py --derived`, `pipeline/tests/test_derived.py`, tệp `data/derived/44-2019-QH14.json` với 2 mục `proposed` do AI đề xuất). Bước 2 **Tested**: phiếu duyệt `derived.py sheet`/`apply`; phiếu trống `docs/review/luu-tru-phieu-da-duyet.md#duyet-norm-suy-ra-44-2019-QH14`. Đã duyệt 2026-11-21: cả D1 và D2 bị bác (xem «Kết quả duyệt»). Đưa vào `promote.py`: chưa làm.
- **Ngày**: 2026-11-20
- **Liên quan**: [ADR-0004](#adr-0004), [ADR-0027](#adr-0027) (bước 5, kết quả âm), [ADR-0025](#adr-0025)

### Bối cảnh

ADR-0027 bước 5 cho thấy Điều 5 và Điều 15 không có act chung. Điều 5 khoản 11 cấm *người kinh doanh* kinh doanh rượu khi không có giấy phép; Điều 15 cấm *cơ quan* cấp phép khi thiếu điều kiện. Hai lệnh cấm, hai chủ thể: theo đúng chữ, chúng **không thể** khắc nhau ở Level 1, có bảng thuật ngữ hay không. Một ràng buộc giữa atom («được cấp phép ⇒ có giấy phép») chỉ loại bớt tình huống, không tạo được cặp khắc nhau.

Hai điều chỉ so được với nhau qua một **cách đọc** mà luật không viết thẳng, ví dụ «có giấy phép thì được kinh doanh rượu».

### Quyết định

1. **Norm suy ra là dữ liệu riêng**, mỗi văn bản một tệp `data/derived/<doc>.json`, không nằm trong bản dịch của một điều. Mỗi mục có các trường:
   - `id` (D1, D2, ...), `modality`, `act`, `condition`, `exceptions`; act và atom chỉ được dùng id của bảng thuật ngữ (ADR-0027);
   - `derived_from`: các đơn vị là căn cứ suy ra;
   - `reading`: cách suy ra, bằng lời;
   - `proposed_by`: ai đề xuất;
   - `status`, với `reviewed_by` và `reviewed_on` khi đã duyệt (cùng luật như bảng thuật ngữ).
2. **`pipeline/derived.py check`** kiểm cấu trúc của tệp: id, act và atom có trong bảng và không bị bác, nhãn đúng, nguồn có thật, có `reading` và `proposed_by`.
3. **`run.py --derived FILE` chạy Lean hai lần.**
   - Lần 1 chỉ trên các norm dịch từ chữ luật. Kết luận ở mục 1 của báo cáo chỉ đến từ lần này, và tệp norm suy ra không bao giờ đổi được nó.
   - Lần 2 thêm các norm suy ra, với id «SUY RA D1» để mọi báo cáo đều thấy norm nào không phải chữ luật. Kết quả lần 2 ghi riêng ở mục 5b: nêu từng cặp xung đột và cho biết cặp đó có dính norm suy ra không.
4. **Diễn giải.** Một cặp xung đột có dính norm suy ra nghĩa là: *nếu* đọc luật theo cách đó thì có tình huống hai norm khắc nhau. Đó là lý do để sửa cách đọc, thêm ngoại lệ, hoặc bác nó. Nó **không** phải bằng chứng luật mâu thuẫn.
5. **Lean không đổi.** Norm suy ra đi qua cùng `pfindings` và `analyzeReport`; không thêm giả định vào kernel, không đụng tới `Atoms.valid`.

### Kết quả đầu tiên (2026-11-20, các cách đọc chưa ai duyệt)

`run.py eval/translate/article5.glossary.llm.json eval/translate/article15.glossary.llm.json --derived data/derived/44-2019-QH14.json`:

- Lần 1, chỉ chữ luật: consistentOn, rỗng về thông tin (không đổi so với ADR-0027 bước 5).
- Lần 2, có norm suy ra: 8 cặp cùng act được kiểm, **3 cặp xung đột, cả 3 đều dính norm suy ra**.
  - D1 («có giấy phép thì được kinh doanh rượu») **không** xung đột với 5.11.i («cấm kinh doanh rượu khi không có giấy phép»). Đây là phép kiểm có nghĩa đầu tiên giữa Điều 5 và Điều 15, và cách đọc qua được nó.
  - D1 × 5.12.i.1: có giấy phép vẫn bị cấm kinh doanh rượu giả, nhập lậu, không bảo đảm chất lượng, không rõ nguồn gốc. Vậy D1 cần ngoại lệ cho các trường hợp của khoản 12, nếu không thì D1 nói nhiều hơn luật.
  - D2 × 5.11.i: đọc «Điều kiện cấp phép … bao gồm» (Điều 15 khoản 4) là điều kiện đủ thì có tình huống đủ điều kiện nhưng chưa có giấy phép: được phép theo D2, bị cấm theo Điều 5 khoản 11. Như vậy công cụ **bác được** cách đọc của bản dịch lần 3: đủ điều kiện cấp phép không phải là có giấy phép.
  - D2 × 5.12.i.1: cùng lý do với D1.

Đây là kết quả trên bản dịch chưa ai duyệt và trên cách đọc do AI đề xuất. Nó cho thấy cách làm có tác dụng; nó chưa phải kết luận về luật.

### Rủi ro

- **Cách đọc sai được đưa vào như thể là luật.** Có ba lớp chặn: id «SUY RA», mục 5b riêng của báo cáo, và kết luận chính không đổi. Nhưng một người chỉ đọc lướt vẫn có thể nhầm.
- **Cách đọc quá yếu làm mất xung đột.** Chỉ người duyệt nhìn ra được, giống `valid` (trust base).
- Cách đọc là chỗ ý kiến của người duyệt có trọng lượng lớn nhất; một người duyệt chưa đủ cho các mục gây tranh cãi (như Q5).

### Bước 2: phiếu duyệt (2026-11-20)

- `derived.py sheet FILE -o SHEET.md`: mỗi mục `proposed` một hàng (`D:D1`). Hàng ghi tính chất, hành vi, điều kiện và ngoại lệ bằng lời, «Suy ra từ», cách suy ra và người đề xuất. Ba lựa chọn Chấp nhận / Bác / Để sau; bác thì phải ghi lý do.
  - Mục 0 liệt kê các thuật ngữ mà norm suy ra dùng, kèm trạng thái duyệt của chúng.
  - Phiếu ghim sha256 của **cả** tệp norm suy ra **và** bảng thuật ngữ, vì nghĩa của norm phụ thuộc vào nghĩa của các id.
- `derived.py apply FILE SHEET`: từ chối phiếu thiếu hàng, thiếu tên hoặc ngày, đánh dấu sai, bác không lý do, hoặc khi một trong hai sha256 đã đổi; khi từ chối thì không ghi gì.
  - Khi nhận, mỗi mục được quyết có thêm `reviewed_content_sha256`: sha256 của nội dung mục lúc duyệt (mọi trường, trừ các trường duyệt).
- **Khác bảng thuật ngữ:**
  - `check` báo finding khi một mục `approved` hoặc `rejected` không có `reviewed_content_sha256` (tức trạng thái được ghi tay, không qua phiếu).
  - `check` cũng báo khi nội dung đã đổi sau khi duyệt, ví dụ thêm ngoại lệ cho D1. Một cách đọc đã sửa không còn là cách đọc đã được duyệt.
  - Bảng thuật ngữ chưa có chốt này; nên thêm nếu dùng thật.

### Chưa làm

- Đưa norm suy ra đã duyệt vào `promote.py`: một module có `derived` riêng và định lý riêng cho `norms ++ derived`.
- Ngoại lệ cho D1 theo khoản 12, nếu người duyệt chấp nhận hướng đó.

### Kết quả duyệt (2026-11-21)

Phong bác cả hai cách đọc qua `derived.py apply`:

- **D1** («có giấy phép hoặc đăng ký thì được kinh doanh rượu»), lý do: «phải có cả đăng ký kinh doanh và giấy phép kinh doanh rượu thì mới được phép». Atom D1 dùng cũng bị bác ở bảng thuật ngữ.
- **D2** («đủ điều kiện ở Điều 15 khoản 4 thì được kinh doanh»), lý do: «đủ điều kiện chỉ là đủ để xin cấp phép, chưa có giấy phép thì chưa được kinh doanh». Lần chạy thứ hai của công cụ đã cho thấy D2 khắc với Điều 5 khoản 11 (mục «Kết quả đầu tiên»), và người duyệt bác nó với cùng lý do.

**Sửa công cụ.** Một mục bị bác chỉ còn là bản ghi của quyết định:
- `check` vẫn kiểm id, nguồn, cách đọc, người đề xuất và dấu duyệt của mục đó, nhưng không kiểm thuật ngữ của nó. Lý do: thuật ngữ bị bác thường chính là lý do mục bị bác.
- `as_translation` và `run.py --derived` bỏ qua mục bị bác. Khi mọi mục đều bị bác, mục 5b ghi «Không chạy» và không có lần chạy Lean thứ hai.

Hiện tệp không còn norm suy ra nào dùng được, nên Điều 5 và Điều 15 vẫn chưa có phép kiểm chéo nào. Một cách đọc mới, ví dụ «có cả giấy phép và đăng ký thì được kinh doanh rượu, trừ các trường hợp của khoản 12», phải được đề xuất và duyệt lại từ đầu.

<a id="adr-0029"></a>

## ADR-0029: Cạnh kéo theo giữa các hành vi, duyệt theo nhu cầu; module gộp được kernel chứng minh

- **Status**: **Accepted** 2026-11-25 (người phụ trách dự án chọn hướng này sau các thử nghiệm E1–E9, xem «Bằng chứng»)
- **Trạng thái cài đặt**:
  - Lõi Lean **Implemented**: `LexProof/Verify/Entail.lean` (`Edge`, `derive`, `derive_sound`, `conflict_derived_meaning`), test `Verify/EntailTests.lean`.
  - Module gộp **Implemented**: `LexProof/Laws/Law44.lean` (15 điều, 73 norm), có `covers_articles` và `covers_articles_source`.
  - Công cụ **Tested**: `pipeline/edges.py` (check, draft, sheet, apply, module), `pipeline/tests/test_edges.py`.
  - Báo cáo **Tested**: `report.py --module law44` (chỉ `draft`), `pipeline/report_promoted.py`.
  - Dữ liệu: `data/edges/44-2019-QH14.json`, 13 cạnh `proposed` do AI đề xuất, **chưa ai duyệt**; phiếu cho E9, E10: `docs/review/luu-tru-phieu-da-duyet.md#duyet-canh-keo-theo-44-2019-QH14`.
  - Nhiều cách đọc **Tested**: `pipeline/readings.py`, `data/readings/44-2019-QH14.json` (R1, R2 do AI đề xuất), `pipeline/tests/test_readings.py`. Chọn cách đọc bằng phiếu: `readings.py sheet` / `apply` (chấp nhận nhiều nhất một; R0 là cách đọc theo đúng bản dịch đã duyệt); phiếu `docs/review/huong-dan-doi-chieu.md#chon-cach-doc-44-2019-QH14`.
- **Ngày**: 2026-11-25
- **Liên quan**: [ADR-0026](#adr-0026), [ADR-0027](#adr-0027), [ADR-0028](#adr-0028)

### Bối cảnh

`Conflict` chỉ so hai norm có **cùng id act**. Trên 15 điều đã duyệt, không act nào mang hai modality khắc nhau, nên
mọi kết quả «nhất quán» đều rỗng. Thử nghiệm gieo lỗi (E2, E5) cho thấy một xung đột nằm giữa hai hành vi khác tên mà
kéo theo nhau thì không bao giờ hiện ra. Định nghĩa chuẩn trong tài liệu (Kelsen, Vranes; Robaldo & Pozzato 2024;
T-NORM của Fornara và cs. 2021) là: hai norm xung đột khi **tuân thủ norm này kéo theo vi phạm norm kia**. Định nghĩa
này bao cả trường hợp hành vi bị bắt buộc cụ thể hơn hành vi bị cấm.

### Quyết định

1. **Cạnh là dữ liệu riêng**, mỗi văn bản một tệp `data/edges/<doc>.json`. Mỗi cạnh có `id` (E1, …), `src`, `dst` (id act
   của bảng thuật ngữ), `source` (đơn vị luật làm căn cứ), `reading` (bằng lời), `proposed_by` và trạng thái duyệt. Luật
   duyệt giống norm suy ra (ADR-0028): chỉ `apply` ghi trạng thái, kèm sha256 nội dung lúc duyệt.
2. **Phép suy ra nằm trong Lean**, không trong Python. Lệnh cấm trên `dst` sinh lệnh cấm trên `src`; nghĩa vụ trên `src`
   sinh nghĩa vụ trên `dst`; quyền không được truyền. Norm suy ra mang cạnh trong id («SUY RA [A ⇒ B] …»).
   - `derive_sound`: mọi norm suy ra đến từ một norm đầu vào, cùng modality, điều kiện, ngoại lệ, ưu tiên; ai tôn trọng
     các cạnh mà tuân thủ norm gốc thì cũng tuân thủ norm suy ra.
   - `conflict_derived_meaning`: một `Conflict` với norm suy ra nghĩa là norm gốc áp dụng ở đó, và không ai tôn trọng các
     cạnh lại vừa làm theo norm thứ nhất vừa tuân thủ norm gốc.
3. **Kết quả có dùng cạnh không bao giờ đổi kết luận về chữ luật.** Nó được báo riêng (mục 5 của báo cáo `law44`), ghi
   rõ là về cách đọc.
4. **Duyệt theo nhu cầu.** `edges.py draft` chạy Lean với mọi cạnh chưa bị bác và liệt kê các cạnh nằm trên đường dẫn
   tới một cặp xung đột. Người duyệt quyết các cạnh đó trước (`edges.py sheet --ids …`). Một cạnh không nằm trên đường
   xung đột nào, đúng hay sai, không đổi kết quả. Một cạnh sai mà sinh xung đột thì tự lộ ra trong danh sách phải duyệt.
5. **Chỉ cạnh `approved` vào thư viện**: `edges.py module` viết một module `Laws` riêng với định lý kernel
   (`consistent` hoặc `has_conflict`) trên `norms ++ derive edges norms`.
6. **Module gộp.** `promote.py promote` nhận nhiều cặp (bản dịch, phiếu) cùng một người duyệt (các ngày có thể khác
   nhau; `status` mang ngày mới nhất). `--covers` thêm định lý rằng danh sách norm gộp đúng bằng norm của các module
   từng điều. Định lý so id, modality, act, nguồn, tham chiếu và số ngoại lệ, **không** so điều kiện.
7. **Phiếu duyệt bản dịch không mất hiệu lực khi bảng thuật ngữ chỉ thêm mục.** Phiếu ghim sha256 của cả bảng. Khi
   sha256 khác, `promote.py` tìm phiên bản bảng mang sha256 đó trong lịch sử git. Nếu mọi thuật ngữ bản dịch dùng có cùng
   nghĩa (id, kind, domain, gloss, sources) ở hai bảng, phiếu được dùng tiếp và module ghi rõ điều này. Nếu một thuật
   ngữ đã đổi, hoặc không tìm thấy phiên bản, phiếu bị từ chối như trước.

### Bằng chứng (thử nghiệm 2026-11-25, chi tiết và script ở [`eval/entailment/`](../eval/entailment/README.md))

- E1: kernel chứng minh `consistent` trên 69 norm của 14 điều trong 195 giây. Module `Law44` với 73 norm và hai định lý
  `covers_*` build trong khoảng 330 giây.
- E2, E5: gieo lỗi trên luật thật. Đổi modality cùng act: bắt 23/23. Điều kiện phủ định: 0/23 báo nhầm. Ca khác act mà
  là xung đột theo định nghĩa kéo theo: 0/3 khi không có cạnh, 3/3 khi có cạnh. Nhãn «nên bắt» ở E5 tính từ chính các cạnh,
  nên E5 chỉ chứng tỏ Lean thực hiện đúng ngữ nghĩa của cạnh.
- E4: 14 cạnh (13 của AI và 1 cạnh cố ý sai làm đối chứng). Chỉ 2 cạnh thật nằm trên đường xung đột; cạnh sai tự lộ ra
  với 16 cặp xung đột vô lý.
- E7: ứng viên Điều 32 khoản 4 × Điều 5 khoản 12 chỉ đứng khi đọc lệnh cấm tàng trữ, vận chuyển theo đúng chữ; nó mất khi
  đọc lệnh cấm là chỉ nhắm việc kinh doanh, hoặc khi thừa nhận ngoại lệ ngầm cho việc thu hồi.
- Kernel chứng minh `has_conflict` trên `Law44` cộng hai cạnh thu hồi trong 43 giây.

### Rủi ro

- **Cạnh sai được đọc như luật.** Có ba lớp chặn: id «SUY RA [A ⇒ B]», mục riêng của báo cáo, và kết luận chính không đổi.
- **Cạnh thiếu che xung đột thật.** Duyệt theo nhu cầu không nhìn thấy cạnh chưa ai đề xuất; chỉ một người đọc luật đề
  xuất thêm cạnh mới bù được.
- **Xung đột qua cạnh vẫn có thể được luật giải quyết ngầm** (luật riêng thắng luật chung, mục đích của điều luật).
  Báo cáo phải gọi nó là «khoảng trống ưu tiên cần người quyết», không phải «luật mâu thuẫn».
- **Một người duyệt** cho cả bản dịch lẫn cạnh.

### Chưa làm

- Phiếu cho E9 và E10 (hai cạnh trên đường xung đột) và câu hỏi về ứng viên Điều 32 khoản 4 × Điều 5 khoản 12 cho người học luật.
- Kiểm norm thừa, norm chết, ngoại lệ không kích hoạt (E6, E8) trong Lean: nằm ngoài phạm vi Level 1 hiện ghi, cần quyết riêng.

<a id="adr-0030"></a>

## ADR-0030: Dấu hiệu lỗi soạn thảo — norm chết, norm thừa, ngoại lệ không kích hoạt

- **Status**: **Accepted** 2026-11-25 (người phụ trách dự án chọn mở rộng phạm vi Level 1 ở mức Should)
- **Trạng thái cài đặt**: **Implemented**. Lõi `LexProof/Verify/Drafting.lean`, test `Verify/DraftingTests.lean`; công cụ
  `pipeline/drafting.py`, test `pipeline/tests/test_drafting.py`; module `LexProof/Laws/Law44Drafting.lean`; mục 6 của
  báo cáo `report.py --module law44`. Yêu cầu: FR14.
- **Ngày**: 2026-11-25
- **Liên quan**: [ADR-0029](#adr-0029); thử nghiệm E6, E8 trong [`eval/entailment/`](../eval/entailment/README.md)

### Bối cảnh

Kết quả nhất quán của `Law44` rỗng về thông tin: không act nào mang hai modality khắc nhau. Một phép kiểm chỉ có giá
trị khi nó **có thể thất bại**. Ba lỗi soạn thảo trong một văn bản có thể thất bại thật trên luật này, kể cả khi luật
chỉ có cấm và bắt buộc: một norm không bao giờ áp dụng, một norm bị norm khác bao trùm, một ngoại lệ không bao giờ kích
hoạt (Feng và cs., N-Check, định nghĩa «thừa» theo cùng cách). Phạm vi Level 1 cũ chỉ gồm xung đột và tham chiếu treo,
nên đây là mở rộng phạm vi.

### Quyết định

1. **Báo riêng, mức Should (FR14).** Không phải xung đột, không đổi kết luận nhất quán, có mục riêng trong báo cáo.
2. **Mục «sạch» là mệnh đề tồn tại, chứng minh bằng chứng nhân.** `Live`, `NotSubsumed`, `ExcFires` đều có dạng «có một
   tình huống mà…». Công cụ Python (không tin cậy) tìm một tình huống cho từng mục; `checkLive`, `checkNotSubsumed`,
   `checkExcFires` kiểm các chứng nhân bằng `decide`; `live_of_check`, `notSubsumed_of_check`, `excFires_of_check` nâng
   kết quả `true` thành định lý cho mọi norm (cặp, ngoại lệ). Kernel chỉ kiểm từng điểm, không duyệt cả miền.
3. **Chứng nhân ở dạng thô.** Hai danh sách chỉ số giá trị, đọc bằng `decodeVal`. `decodeVal` từ chối danh sách không hợp
   lệ, nên chứng nhân sai làm phép kiểm thất bại. Dạng `Valuation` kèm chứng minh trong từng chứng nhân làm bộ soạn hết
   ngân sách nhịp (thử 2026-11-25).
4. **Fail closed.** Mục không tìm được chứng nhân vào danh sách `skip` của module (`liveSkip`, `subSkip`, `excSkip`) và
   danh sách `unknown` có lý do. Định lý loại đúng các mục đó. Báo cáo ghi chúng là «không biết». Hệ thống **không bao giờ**
   khẳng định một norm chết hay thừa: điều đó cần một chứng minh «với mọi tình huống» (dựa trên phép chiếu theo atom của
   `Verify/ProjectedCheck.lean`), chưa làm.
5. **Bộ tìm có giới hạn.** Duyệt các atom mà điều kiện dùng, tối đa 65 536 điểm cho một mục; vượt thì mục đó là «không biết».

### Kết quả đầu tiên (`Law44`, 2026-11-25)

- 73/73 norm có chứng nhân sống; 322 cặp cùng hành vi, cùng tính chất có chứng nhân không bao trùm; 5/6 ngoại lệ có
  chứng nhân kích hoạt. Kernel kiểm module trong khoảng 80 giây.
- **1 mục «không biết»: ngoại lệ của norm 15.2** (Điều 15 khoản 2, bản dịch cũ không theo bảng thuật ngữ).
  - Điều kiện của 15.2 đòi chủ thể là doanh nghiệp, hợp tác xã, liên hiệp hợp tác xã hoặc hộ kinh doanh.
  - Ngoại lệ («trừ trường hợp quy định tại khoản 3») đòi chủ thể là hộ gia đình hoặc cá nhân.
  - Bản mã hóa dùng **một** atom `loai_chu_the` cho cả hai, nên hai tập rời nhau và ngoại lệ không bao giờ kích hoạt.
  - Hai cách giải thích, người duyệt phải chọn: (a) bản mã hóa sai khi coi «hộ kinh doanh» và «hộ gia đình, cá nhân» rời
    nhau (một hộ gia đình có thể đăng ký hộ kinh doanh); (b) chữ «trừ trường hợp quy định tại khoản 3» của luật thừa, vì
    danh sách chủ thể ở khoản 2 đã loại khoản 3.
  - Trước khi có người quyết, đây chỉ là dấu hiệu, không phải lỗi của luật.
  - **Người duyệt (Vũ Đức Phong) chọn (a)**, 2026-11-25, trả lời bằng tin nhắn: «xuất hiện trùng nhau giữa hộ gia đình,
    cá nhân và hộ kinh doanh». Sau đó người duyệt nói rõ thêm (cùng ngày): hộ gia đình đã đăng ký hộ kinh doanh được tính
    là hộ kinh doanh, tức hai nhóm **tách nhau**. Vậy câu hỏi (a)/(b) đặt sai chỗ: lỗi của bản mã hóa cũ là đưa danh sách
    chủ thể của khoản 2 (điểm a) vào phạm vi của norm, trong khi luật ghi nó là **một điều kiện cấp phép**. Bản dịch theo
    bảng thuật ngữ đặt nó vào điều kiện; khi đó ngoại lệ «trừ khoản 3» có tác dụng (loại hộ gia đình, cá nhân của khoản 3
    khỏi lệnh cấm cấp phép) dù hai nhóm tách nhau. Kết luận vẫn là: lỗi của bản mã hóa, không phải của luật.
  - Lần 2 (`docs/review/luu-tru-phieu-da-duyet.md#duyet-ban-dich-dieu-15-lan-2`) bị bác hai giả định (A:3, A:5). Lần 3
    (`eval/translate/article15.glossary-2.llm.json`, phiếu `docs/review/duyet-ban-dich-dieu-15-lan-3.md`, cùng phiếu bảng
    thuật ngữ `-5` cho một act mới) theo các câu trả lời của người duyệt; khi được duyệt, `Article15` và `Law44` được promote lại.
  - **Kết quả sau lần 3** (cả hai phiếu được chấp nhận đủ, 2026-11-25): `Law44` có 77 norm; `Law44Drafting`: 77/77 norm
    sống, 322 cặp không bao trùm, 6/6 ngoại lệ kích hoạt, **0 «không biết»**. `Law44.consistent` không còn rỗng: 4 act của
    Điều 15 có cả lệnh cấm lẫn quyền.
  - **Sau bản sửa Q20** (Điều 12, 13 dịch lần 2, được duyệt 2026-12-16): `Law44` có 86 norm; `Law44Drafting`: 86/86 norm sống,
    610 cặp không bao trùm, 8/8 ngoại lệ kích hoạt, 0 «không biết».
- So với thử nghiệm E8 (Python, chỉ 14 bản dịch theo bảng thuật ngữ, không có Điều 15): E8 báo 0. Mục này chỉ hiện khi gộp
  cả Điều 15.

### Rủi ro

- **«Thừa» không phải lỗi.** Luật có khi cố ý nhắc lại một quy tắc. Báo cáo ghi rõ điều này.
- **Chỉ nói về phần đã mã hóa và cách mã hóa.** Một mục «không biết» có thể do bản mã hóa (như trường hợp 15.2), không do luật.
- **Bỏ qua `Atoms.valid`.** Các module `Laws` hiện không dùng ràng buộc toàn vẹn; nếu sau này có, một chứng nhân có thể là
  tình huống mà `valid` loại. Lúc đó phải thêm điều kiện `valid` vào phép kiểm.

<a id="adr-0031"></a>

## ADR-0031: Thu gọn yêu cầu cho bản đồ án

- **Status**: **Accepted** 2026-11-25 (người phụ trách dự án đồng ý)
- **Ngày**: 2026-11-25
- **Liên quan**: [requirements.md](requirements.md), [ADR-0019](#adr-0019), [ADR-0024](#adr-0024), [ADR-0030](#adr-0030)

### Bối cảnh

Các yêu cầu Must do dự án tự đặt từ đầu, khi còn định gọi LLM tự động qua API. Đến 2026-11-25:

- Dự án không dùng API (không có kinh phí); bước dịch là dán tay (ADR-0024), người duyệt là hàng rào tin cậy.
- Nhiều trạng thái trong `requirements.md` đã lỗi thời: việc đã làm vẫn ghi Planned.
- Còn khoảng 5–7 ngày việc kỹ thuật cho các Must còn mở, trong khi phần quan trọng nhất còn lại của đồ án là đóng gói.

Mục tiêu: một danh sách yêu cầu đúng với sản phẩm thật, **không** hạ những yêu cầu bảo vệ tính đúng (soundness, phạm vi
trung thực, fail closed, truy vết nguồn, build kiểm tra).

### Quyết định

| Yêu cầu | Trước | Sau | Lý do |
|---|---|---|---|
| FR4 Sửa lỗi có giới hạn | Must, Planned | **Won't (bản đồ án)** | Chỉ có nghĩa khi dịch tự động qua API. Dịch lại khi bị bác do người làm, đã chạy thật (Điều 32 lần 2, Điều 5 lần 3). AC «không điều khoản nào bị loại mà không có lý do» vẫn đúng qua `not_encoded` và lý do bác ghi vào module |
| FR5 Dịch ngược | Must, Open | **Must, Implemented ở mức tối thiểu** | Phiếu duyệt in mỗi norm thành lời bằng bộ in tất định (`promote.words`), cạnh câu trích của luật. Đúng hướng «ưu tiên tất định» của ADR-0019. Dịch vòng bằng LLM (roundtrip) để lại cho nghiên cứu sau |
| N8 Scale | Must, Planned | **Should, «đo và ghi giới hạn»** | Kernel có giới hạn nhịp (`maxHeartbeats`): vượt thì build thất bại, không có kết quả, tức đã fail closed. Không làm `outOfBudget` |
| N9 Maintainability | Must, Planned | **Should, Implemented** | Đã kiểm thực tế: từ 2026-11-19 có 8 commit thêm 17 module `Laws` mà `Core/` không đổi |
| N5 Evaluability | Must, Planned | **Should, Partial** | Đã có gieo lỗi trên luật thật (`eval/entailment/`, E2, E5). Precision do người đánh giá thì phụ thuộc FR12 |
| N7, N10, N11 | Must, Planned | Must, **làm trong bước đóng gói** | Chủ yếu là tài liệu và một lệnh demo |
| FR12 | Should | Should, **ghi thành giới hạn** | Phụ thuộc người ngoài; không có thì chỉ có báo cáo nháp |

Giữ nguyên Must: FR1–FR3, FR5–FR11, N1–N4, N6, N7, N10–N12.

### Hệ quả

- Việc kỹ thuật còn lại trước đóng gói: FR9 (phản ví dụ bằng tiếng Việt) và cập nhật trạng thái.
- Câu trả lời trung thực khi được hỏi «hệ thống có tự sửa lỗi dịch không»: không; người duyệt bác, người dịch lại.
- Bài báo cần nhiều hơn bản đồ án: FR12, dịch vòng, đánh giá với nhãn độc lập. Quyết định này chỉ áp cho bản đồ án.

<a id="adr-0032"></a>

## ADR-0032: Mở Level 2 và chọn văn bản thứ hai, thứ ba

- **Status**: **Accepted** 2026-11-27 (người phụ trách dự án chọn: mở Level 2, thêm cả hai văn bản; trả lời Q1 và Q5 trong `roadmap.md`)
- **Ngày**: 2026-11-27
- **Liên quan**: [roadmap.md](roadmap.md) (Giai đoạn 2, đầu mục 2 và 4), [docs/research.md#research-plan](research.md#research-plan) (RQ1), [ADR-0031](#adr-0031), [ADR-0033](#adr-0033)

### Bối cảnh

Level 1 tạm coi là xong (2026-11-27). Module gộp `Law44` có kết luận nhất quán không rỗng, nhưng chỉ ở 4 act của Điều 15, và
chưa có phát hiện nào được chuyên gia xác nhận. `CLAUDE.md` ghi «không làm Level 2». Roadmap chỉ ra Level 2 (luật với nghị định
hướng dẫn) là đường ngắn nhất tới một xung đột thật; một luật khác lĩnh vực có nhiều quyền thì cho Level 1 có nội dung.

### Quyết định

1. **Mở Level 2**: nhất quán **giữa** các văn bản, gồm thứ bậc hiệu lực (văn bản cấp trên thắng cấp dưới), văn bản sau thắng văn
   bản trước khi cùng cấp, ngày hiệu lực, và dẫn chiếu chéo giữa văn bản.
2. **Văn bản thứ hai (Level 2)**: nghị định quy định chi tiết Luật 44/2019/QH14. Trước khi mã hóa phải tra trên nguồn chính thức
   số hiệu, ngày hiệu lực và các văn bản sửa đổi còn hiệu lực, rồi ghi vào `data/`; không dùng số hiệu nhớ lại.
3. **Văn bản thứ ba (Level 1)**: một luật khác lĩnh vực có nhiều quy định «được» bên cạnh «cấm» và «phải», để kết luận nhất quán
   không rỗng ở nhiều act. Chọn cụ thể ở bước 4 của roadmap, theo tiêu chí: có cả ba modality trên cùng act, ≤ 60 điều, có văn
   bản hướng dẫn (dùng lại cho Level 2 sau này).

### Ràng buộc giữ nguyên

- Ba giá trị, fail closed, ranh giới tin cậy, mọi norm giữ ID nguồn: áp nguyên cho Level 2.
- Kết luận Level 2 chỉ được nêu sau khi có định lý liên kết mở rộng (phép chiếu và tìm kiếm vẫn đúng khi có thứ bậc và thời gian).
  Trước đó, kết quả Level 2 chỉ là **ứng viên**, báo riêng, không gộp vào kết luận Level 1.
- Kết luận Level 1 hiện có không đổi; module `Laws` hiện có không sửa vì quyết định này.
- Ngày hiệu lực và thứ bậc là dữ liệu có nguồn, người duyệt; không suy ra bằng LLM.

### Hệ quả

- Sửa phần Scope trong `CLAUDE.md`.
- Mục tạm gác «Nghị quyết 66.18/2026/NQ-CP và ca C24» nay thuộc phạm vi; vẫn chờ câu trả lời Q8–Q10 của người đối chiếu.
- Việc kỹ thuật kế tiếp: thiết kế mở rộng `Core` (văn bản, cấp, ngày hiệu lực, quan hệ hướng dẫn) và định lý liên kết; ghi
  thành ADR riêng trước khi viết mã.

<a id="adr-0033"></a>

## ADR-0033: Dịch theo lô qua API

- **Status**: **Accepted** 2026-11-27 (người phụ trách dự án xác nhận có kinh phí API; trả lời Q3 trong `roadmap.md`)
- **Ngày**: 2026-11-27
- **Liên quan**: [ADR-0024](#adr-0024) (dán tay), [ADR-0031](#adr-0031), [ADR-0032](#adr-0032)

### Bối cảnh

Dán tay (ADR-0024) chạy được cho Luật 44 nhưng không đạt quy mô của đầu mục 4 (≥ 3 văn bản, ≥ 300 khoản) và khó tái lập cho bài
báo. Nay có kinh phí gọi API.

### Quyết định

1. Thêm đường dịch theo lô trong `pipeline/` gọi API LLM. Đường dán tay giữ nguyên.
2. **Ranh giới tin cậy không đổi**: đầu ra API đi qua đúng `check` của ADR-0024 và đúng quy trình người duyệt trước khi vào `Laws`.
   API không làm thay bước duyệt nào.
3. Tái lập: mỗi lần chạy ghi model ID chính xác, sha256 của prompt, tham số sinh, thời điểm, và lưu đầu ra thô.
4. Khóa API đọc từ biến môi trường, không ghi vào repo.
5. Chạy thử trên khoảng 30 khoản trước để đo chi phí và tỉ lệ bị `check` bác, rồi mới chạy cả văn bản.
6. Nếu kết quả dùng cho bài ICAIL 2027: điều lệ ICAIL đòi so với ít nhất một mô hình open-weights cùng điều kiện. Đường dịch
   phải cho phép đổi nhà cung cấp mô hình mà không đổi `check`.

### Chưa quyết

- Thư viện client (thêm dependency): hỏi trước khi thêm, theo quy tắc trong `CLAUDE.md`.
- FR4 (sửa lỗi có giới hạn) vẫn Won't cho bản đồ án; có thể mở lại cho bài báo khi đường API chạy ổn.

<a id="adr-0034"></a>

## ADR-0034: Phạm vi sửa lỗi (bản mã hóa và đề xuất sửa văn bản); chatbot để sau Level 2

- **Status**: **Accepted** 2026-11-27 (người phụ trách dự án chọn: sửa (b) bản mã hóa và (c) văn bản; không sửa câu trả lời chatbot;
  chatbot chỉ bàn tới khi Level 2 xong, đối tượng là luật sư)
- **Ngày**: 2026-11-27
- **Liên quan**: [ADR-0031](#adr-0031) (FR4 Won't cho bản đồ án), [ADR-0032](#adr-0032),
  [ADR-0033](#adr-0033), [docs/design.md#architecture](design.md#architecture) (Loop A, Loop B), [docs/research.md#research-plan](research.md#research-plan)

### Bối cảnh

Mục tiêu dài hạn của người phụ trách dự án: một lõi truy xuất, kiểm chứng và sửa lỗi mạnh, sau đó mới thêm chatbot. Repo hiện chỉ
**tìm** mâu thuẫn. FR4 (sửa lỗi dịch) đang Won't vì không có dịch tự động; nay đã có API (ADR-0033).

Có ba thứ có thể «sửa»: (a) câu trả lời của chatbot, (b) bản mã hóa khi dịch sai, (c) chính văn bản luật khi có mâu thuẫn hoặc lỗi
soạn thảo. Kernel bảo đảm được những điều khác nhau cho mỗi loại, và **không** bảo đảm được độ trung thực cho loại nào.

### Quyết định

1. **Làm (b) và (c). Không làm (a).**
2. **Trọng tâm của đề tài là kiểm chứng (verify) và đề xuất sửa.** Chatbot chỉ là cách giao tiếp với lõi đó, không phải đóng góp
   nghiên cứu. Không thiết kế, không viết mã, không đưa chatbot vào bài báo cho tới khi Level 2 xong. Khi bàn tới, đối tượng đầu
   tiên là **luật sư**.
3. Đường sửa không bao giờ thay người duyệt. Kernel chỉ chứng minh tính chất **logic** của bản sửa; bản sửa có đúng luật hay
   không, có nên sửa luật như vậy không, là việc của người.

#### (b) Sửa bản mã hóa (mở lại FR4, Loop A)

Tín hiệu kích hoạt: `check` bác, Lean có finding, người duyệt bác, hoặc câu trả lời của công cụ cho một tình huống khác nhãn chuyên
gia. LLM đề xuất bản sửa; bản sửa đi lại đúng đường `check` → người duyệt như bản dịch đầu. Kernel phải chứng minh, trước khi bản
sửa được gửi tới người duyệt:

- **S1 hợp lệ**: module sau sửa qua `validate`, không finding mới.
- **S2 đúng ca**: ca kích hoạt cho kết quả bằng nhãn chuyên gia.
- **S3 cục bộ**: với mọi tình huống ngoài một vùng D khai báo trước, kết quả trước và sau sửa bằng nhau. Báo kích thước vùng thay đổi.
- **S4 không lùi**: mọi ca trước đó khớp chuyên gia vẫn khớp.

Tối đa N vòng; hết N vòng thì khoản vào `notEncoded` có lý do (đúng phát biểu gốc của FR4).

#### (c) Đề xuất sửa văn bản

Đầu vào: một xung đột có chứng minh, hoặc một dấu hiệu lỗi soạn thảo có bằng chứng (ADR-0030). Công cụ sinh **nhiều** phương án từ
một tập toán tử đóng, ví dụ: thêm thứ tự ưu tiên (theo hai chiều), thêm ngoại lệ trên vùng xung đột, thu hẹp điều kiện, sửa đích
dẫn chiếu treo. Mỗi phương án kèm:

- chứng minh kernel rằng module sau sửa không còn xung đột đó (và không sinh xung đột mới trên phần đã mã hóa);
- danh sách chính xác các tình huống đổi kết quả, in bằng lời (như FR9).

Công cụ **không chọn** phương án và không xếp hạng theo giá trị pháp lý. Khái niệm mở vẫn là tham số. Câu chữ đề xuất sửa (tiếng
Việt) nếu do LLM viết thì ghi rõ là chưa kiểm. Phương án không bao giờ vào `Laws`. Kết luận chỉ có dạng «phương án này hết xung đột
trên phần đã mã hóa», không bao giờ «luật sau sửa là đúng».

### Hệ quả

- `requirements.md`: FR4 từ Won't (bản đồ án) sang Should (giai đoạn 2); thêm FR15 (đề xuất sửa văn bản), Should.
- Viết ADR thiết kế cho S1–S4 và tập toán tử (c) trước khi viết mã, như với Level 2.
- (b) cần đường dịch API (ADR-0033) và nhãn chuyên gia (đầu mục 5), nên làm sau hai việc đó.
- (c) cần xung đột thật để có ý nghĩa. `Law44` hiện nhất quán, nên đánh giá trước trên xung đột gieo (`eval/mutation/`), sau trên xung
  đột thật tìm được ở văn bản thứ hai, thứ ba. Người gán nhãn đánh giá phương án ở một vòng sau.
- Bài ICAIL 2027 không chứa (c); (b) chỉ vào nếu kịp với S1–S4 có chứng minh.
- Chưa khảo sát tài liệu về thay đổi chuẩn tắc (norm change / revision) trong logic chuẩn tắc; phải làm trước khi viết ADR thiết kế (c).

<a id="adr-0035"></a>

## ADR-0035: Định nghĩa Level 2 — nhất quán giữa các văn bản, theo thời gian

- **Status**: **Accepted** 2026-11-28 (người phụ trách dự án duyệt cùng ngày; soạn theo yêu cầu «xác định lại chính xác level tiếp theo»)
- **Ngày**: 2026-11-28
- **Liên quan**: [ADR-0032](#adr-0032) (mở Level 2), [ADR-0034](#adr-0034) (sửa (b), (c); chatbot sau Level 2),
  [docs/corpus.md#corpus-level2](corpus.md#corpus-level2) (kho D1–D8, quan hệ R1–R7), [docs/research.md#research-plan](research.md#research-plan) mục 8

### Bối cảnh

ADR-0032 mở Level 2 bằng một dòng («thứ bậc, sau thắng trước, ngày hiệu lực, dẫn chiếu chéo») nhưng chưa nói Level 2 hỏi câu gì,
trả lời bằng gì, và khi nào thì xong. Kho cụm rượu, bia (2026-11-28) cho thấy các quan hệ thật giữa văn bản (R1–R7) rộng hơn bốn chữ
đó: văn bản dưới điền tham số mở của văn bản trên, mở rộng danh mục, có điều khoản chuyển tiếp, và có văn bản cấp dưới tạm ngừng văn
bản cấp trên trong một khoảng thời gian (Nghị quyết 66.18/2026/NQ-CP với Luật 44). Chưa có định nghĩa thì không viết được ADR thiết
kế `Core`, và cũng không biết khi nào «Level 2 xong» (ADR-0034 lấy mốc đó để bàn chatbot).

### Quyết định

#### 1. Câu hỏi của Level 2

> Cho một tập văn bản đã mã hóa, **tại một thời điểm**, với **một tình huống**: những norm nào đang có hiệu lực và áp dụng; nếu chúng
> cho modality xung khắc trên cùng hành vi thì quy tắc xử lý xung đột (thứ bậc, sau thắng trước, ưu tiên khai báo) có quyết được không,
> quyết theo hướng nào, và việc quyết đó có để lộ một khuyết tật giữa văn bản không?

Level 1 là trường hợp riêng: một văn bản, một thời điểm, không có quy tắc giữa văn bản.

#### 2. Đầu vào (mọi mục là dữ liệu có nguồn, người duyệt; không suy ra bằng LLM)

| Đối tượng | Nội dung |
|---|---|
| Văn bản | mã, hình thức (luật, nghị quyết, nghị định…), cơ quan ban hành, **bậc hiệu lực**, ngày ban hành, khoảng hiệu lực `[từ, đến)` |
| Hiệu lực theo đơn vị | khi một văn bản khác sửa, bãi bỏ hay **tạm ngừng** một đơn vị (`ClauseRef`) trong một khoảng thời gian, khoảng hiệu lực của đơn vị đó khác khoảng của cả văn bản |
| Quan hệ giữa văn bản | `delegates` (đơn vị của văn bản trên giao một tập atom hoặc tham số cho văn bản dưới, ví dụ «Chính phủ quy định»), `details` (văn bản dưới nhận ủy quyền đó), `amends`, `repeals`, `suspends` (có khoảng thời gian), `cites` |
| Quy tắc xử lý xung đột | M1 bậc cao hơn thắng; M2 cùng cơ quan thì văn bản sau thắng; M3 ưu tiên trong một văn bản (Level 1, đã có); M4 **ưu tiên do văn bản tự khai báo** (ví dụ Điều 7 Nghị quyết 66.18). Mỗi quy tắc giữ ID điều khoản nguồn; M1, M2 lấy từ luật về ban hành văn bản quy phạm pháp luật hiện hành, số hiệu và điều phải tra trên nguồn chính thức trước khi mã hóa |
| Đồng nhất atom giữa văn bản | bảng ánh xạ: atom hay act của văn bản này là cùng một khái niệm với atom của văn bản kia. Đây là dữ liệu trung thực (G2), có người duyệt, không phải mặc định theo tên |

#### 3. Tình huống và thời gian

Tình huống Level 2 là một cặp `(s, t)`: `s` là tình huống Level 1 trên bảng atom hợp nhất, `t` là thời điểm. Thời gian vẫn là miền
hữu hạn: các ngày mốc (đầu và cuối mọi khoảng hiệu lực trong kho) chia trục thời gian thành hữu hạn đoạn, và trong một đoạn tập norm
có hiệu lực không đổi. Điều khoản chuyển tiếp («đã được cấp phép **trước** ngày Nghị định này có hiệu lực») là atom gắn với một ngày
mốc. Việc «một đại diện cho mỗi đoạn là đủ» phải được **chứng minh**, không được giả định (mục 6).

#### 4. Đầu ra: kết quả ba giá trị và các loại phát hiện

Vẫn ba giá trị: **phát hiện** / **nhất quán trên phần đã mã hóa, trong cửa sổ thời gian W** / **không biết**. Phát hiện Level 2 được
phân loại:

| Mã | Phát hiện | Ý nghĩa |
|---|---|---|
| X1 | Mâu thuẫn chưa giải quyết | hai norm có hiệu lực tại `(s, t)` xung khắc, không quy tắc nào xếp được thứ tự |
| X2 | Vi phạm thứ bậc | xung khắc được M1 quyết (văn bản trên thắng), nhưng chính việc văn bản dưới trái văn bản trên là một khuyết tật cần báo |
| X3 | Thay thế ngầm | xung khắc được M2 quyết (văn bản sau thắng) mà văn bản sau không nói rõ là sửa hay bãi bỏ; báo để người xem |
| X4 | Quy tắc xử lý xung đột bất đồng | M4 nói một hướng, M1 nói hướng kia (Nghị quyết 66.18 với Luật 44). Kết quả là **không biết**, kèm kết luận dưới từng cách đọc quy tắc |
| X5 | Dẫn chiếu, ủy quyền treo giữa văn bản | ủy quyền không có văn bản nhận tại `t`; dẫn chiếu tới đơn vị không tồn tại, đã bãi bỏ hay đang bị tạm ngừng |
| X6 | Vượt phạm vi ủy quyền | văn bản dưới quy định atom hay act không nằm trong tập được giao |
| X7 | Định nghĩa lệch | cùng một thuật ngữ được hai văn bản định nghĩa khác nhau trên phần đã mã hóa |

Báo riêng, mức ưu tiên thấp hơn, không gộp vào kết luận nhất quán (giống FR14 ở Level 1): **chế tài lệch** (hành vi bị cấm mà không
có chế tài, hoặc bị phạt mà không bị cấm), **khoảng trống thời gian** (một đoạn thời gian mà hành vi đã mã hóa không có quy định).

Kết quả Level 1 của từng văn bản giữ nguyên và in riêng. Phát hiện Level 2 không bao giờ sửa kết luận Level 1.

#### 5. Ngoài phạm vi Level 2

- Quyết định một văn bản có hợp pháp hay không. Công cụ báo X2, X4, X6 kèm căn cứ hai bên; **không** tuyên văn bản nào vô hiệu.
- Thông tư, văn bản của địa phương, án lệ, Hiến pháp: để sau, chỉ thêm bằng một ADR.
- Dự thảo. Văn bản hợp nhất (VBHN) chỉ dùng để đối chiếu, không phải nguồn norm.
- Khái niệm mở (vẫn là tham số), và mọi quyết định về cách đọc (vẫn do người).

#### 6. Bảo đảm cần có trước khi kết quả Level 2 là kết luận

Trước khi có đủ ba định lý dưới đây, mọi kết quả Level 2 chỉ là **ứng viên**, báo riêng (CLAUDE.md, ADR-0032):

- **L2-a (thời gian):** với cửa sổ W, kiểm một đại diện cho mỗi đoạn giữa các ngày mốc tương đương với kiểm mọi `t` trong W.
- **L2-b (chiếu):** phép chiếu và tìm kiếm của Level 1 vẫn đúng khi norm mang văn bản và khoảng hiệu lực.
- **L2-c (xử lý xung đột):** phân loại X1–X4 mà công cụ báo trùng với định nghĩa ngữ nghĩa của nó; với X4, kết luận dưới từng cách
  đọc quy tắc là định lý riêng.

Không `sorry`, không thêm axiom, như mọi phần khác.

#### 7. Khi nào «Level 2 xong»

Level 2 xong (mốc ADR-0034 dùng để bàn chatbot) khi đủ cả năm điều:

1. ADR thiết kế `Core` cho Level 2 được chấp nhận, mã viết xong, L2-a, L2-b, L2-c được kernel chứng minh, `#audit_axioms` qua.
2. Ít nhất D1 (Luật 44) và D2 (Nghị định 24/2020) mã hóa với siêu dữ liệu đã duyệt; D3 (Nghị quyết 66.18) mã hóa ít nhất ba đơn vị
   tạm ngừng.
3. Mỗi loại quan hệ R1–R4 có ít nhất một ca đã duyệt chạy qua; R5–R7 có ít nhất ứng viên.
4. Có bộ ca Level 2 với nhãn độc lập của người gán nhãn (như FR12).
5. `analyzeReport` in phát hiện Level 2 tách khỏi Level 1, kèm trạng thái duyệt và cửa sổ thời gian.

### Hệ quả

- Sửa phần Scope trong `CLAUDE.md` cho trỏ tới ADR này.
- ADR thiết kế `Core` (văn bản, bậc, khoảng hiệu lực, quan hệ, quy tắc xử lý xung đột, bảng đồng nhất atom, ngày mốc) viết tiếp theo,
  dựa trên mục 2–4; chưa viết mã trước đó.
- Thêm đơn vị nhỏ hơn khoản vào `ClauseRef` (lỗi khóa trùng của bộ ca `Law44`) trở nên cần hơn: `suspends` và `amends` tác động tới
  từng đơn vị.
- Việc tra luật về ban hành văn bản quy phạm pháp luật hiện hành (cho M1, M2) đi vào kho như một văn bản D0.
- Yêu cầu Level 2 là FR16 trong `requirements.md` (thêm 2026-11-28, khi ADR này được chấp nhận).

<a id="adr-0036"></a>

## ADR-0036: Thiết kế `Core` cho Level 2 — văn bản, khoảng hiệu lực, quan hệ, quy tắc xử lý xung đột

- **Status**: **Accepted** 2026-11-29 (người phụ trách dự án duyệt cùng ngày; cho tạo `data/level2/`; bước S1 bắt đầu 2026-11-29)
- **Ngày**: 2026-11-29
- **Liên quan**: [ADR-0035](#adr-0035) (định nghĩa Level 2; ADR này **làm mịn** mục 2 và mục 4 của nó, không sửa chữ),
  [ADR-0007](#adr-0007) (trường Level 2 trong `SourceId`), [ADR-0021](#adr-0021)
  (`valid` trong trust base), [ADR-0013](#adr-0013) (ưu tiên có hướng, chu trình),
  [docs/corpus.md#corpus-level2](corpus.md#corpus-level2) mục 3, 5, 6, 7 (quan hệ quan sát được), FR16

### Bối cảnh

ADR-0035 nói Level 2 hỏi gì và trả lời bằng gì, và yêu cầu thiết kế `Core` dựa trên các quan hệ quan sát được trong kho, không tự đặt
ra. Kho cụm rượu, bia (D0–D11, `data/README.md`) cho bảy loại quan hệ R1–R7 và bốn điều mà ADR-0035 chưa nói:

1. **Ưu tiên của Nghị quyết 66.18 có căn cứ.** D11 (Nghị quyết 206/2025/QH15, cùng bậc với luật) cho Chính phủ «điều chỉnh một số
   quy định của luật» trong thời hạn, trong phạm vi, có điều kiện thủ tục. D0 Điều 58 khoản 6 nói cách áp dụng khác các quy tắc
   thông thường do Quốc hội quy định. Vì vậy D3 với Luật 44 không đơn thuần là «M4 ngược M1» (X4) như ADR-0035 lấy làm ví dụ.
2. **Ưu tiên tự khai báo có phạm vi** (D3 Điều 7 khoản 3: chỉ «thủ tục hành chính, điều kiện kinh doanh»).
3. **Dẫn chiếu theo mô tả**, đích đổi theo thời gian (D9 Điều 30 khoản 3 → Nghị định 117/2020, rồi D6).
4. **Hiệu lực theo đơn vị**, không chỉ theo văn bản (D5 Điều 21 khoản 3; D3 tạm ngừng từng khoản; D3 Điều 7 khoản 2, khoản 4).

Ràng buộc cứng từ CLAUDE.md: không đổi kết luận Level 1; Level 2 chỉ là ứng viên tới khi L2-a, L2-b, L2-c được chứng minh; dữ liệu
Level 2 có nguồn, người duyệt, không do LLM suy; công cụ không tuyên văn bản vô hiệu; miền hữu hạn; không Mathlib.

### Các phương án đã xét

| Phương án | Ưu | Nhược | Chọn |
|---|---|---|---|
| A. Thêm trường thời gian, văn bản vào `Norm` | một kiểu duy nhất | đụng mọi định lý Level 1; ADR-0007 đã để sẵn trường mà không cần đổi lược đồ | không |
| B. **Lớp bọc** Level 2 quanh `Norm` không đổi: `DocNorm`, siêu dữ liệu văn bản và quan hệ là dữ liệu riêng | Level 1 nguyên vẹn; L2-b phát biểu được như «Level 1 trên lát cắt» | phải chứng minh lát cắt đúng | **có** |
| C. Mã hóa thời gian thành một atom tình huống | dùng lại ngay bộ tìm kiếm | trục thời gian lẫn vào điều kiện; không tách được «có hiệu lực» với «áp dụng»; không báo được X5 | không |

### Quyết định

Chọn phương án B. Mọi thứ dưới đây là **dữ liệu và hàm thuần** trên miền hữu hạn; tên kiểu là đề xuất.

#### 1. Văn bản và thời gian (`Core/Doc.lean`, mới)

- `Date` giữ như cũ; thêm `Date.key : Date → Nat` (năm·10000 + tháng·100 + ngày) để so thứ tự, và `Date.valid` (tháng 1–12, ngày hợp
  lệ theo tháng, năm nhuận). Ngày không hợp lệ là **phát hiện của validator**, không bị sửa ngầm.
- `Interval := { since : Date, until? : Option Date }`, nửa mở `[since, until)`; `until? = none` là chưa có ngày kết thúc. Quy ước «đến
  hết ngày D» được ghi thành `until = D + 1 ngày` **trong dữ liệu**, kèm điều khoản nguồn; công cụ không tự diễn giải câu chữ.
- `Doc := { id, docType, issuer : IssuerId, rank : Nat, issued : Date, inForce : Interval, source : ClauseRef }`. `rank` là **dữ liệu
  đã duyệt**, lấy từ D0 Điều 4 (số nhỏ là bậc cao), kèm điều khoản nguồn; cho tới khi Q14 được trả lời, cột này mang trạng thái
  `proposed`. `source` là điều hiệu lực của chính văn bản, không phải siêu dữ liệu trang web (corpus-level2 mục 7.4).
- `DocNorm := { doc : DocId, unit : ClauseRef, norm : Norm }`. `Norm` không đổi; `norm.source.docId` phải bằng `doc` (validator).

#### 2. Quan hệ (`Core/Relation.lean`, mới)

Mỗi quan hệ có `id` và **điều khoản nguồn** (`DocId × ClauseRef`) nơi chữ văn bản tạo ra nó.

| Hàm dựng | Ý nghĩa | Ví dụ trong kho |
|---|---|---|
| `delegates (from : unit) (to : IssuerId) (scope : List AtomRef)` | đơn vị của văn bản trên giao một tập atom, tham số | Luật 44 Điều 12 k.6 → Chính phủ |
| `details (by : unit) (fills : RelId)` | đơn vị của văn bản dưới nhận một ủy quyền | D2 Điều 5 → Luật 44 Điều 12 k.6 |
| `amends (by : unit) (target : unit) (at : Date)` | sửa | D5 Điều 16 → D4 Điều 4 |
| `repeals (by : unit) (target : unit) (at : Date)` | bãi bỏ | D5 Điều 17; D6 Điều 115 k.2 |
| `suspends (by : unit) (target : unit) (during : Interval)` | tạm ngừng có thời hạn | D3 tiểu mục 3.2 B.I → Luật 44 Điều 5 k.11 |
| `cites (by : unit) (target : Target)` với `Target := unit u \| described key` | dẫn chiếu; `described` phân giải tại `t` bằng bảng `DescribedTarget` có nguồn | D9 Điều 30 k.3 |
| `authorizesOverride (by : unit) (grantee : IssuerId) (over : RankRange) (window : Interval) (excluded : List DomainTag) (conditions : List ParamName)` | **mới so với ADR-0035**: văn bản cho một cơ quan điều chỉnh văn bản bậc cao hơn cơ quan đó, có thời hạn, phạm vi, điều kiện | D11 Điều 4 k.2, Điều 1 k.2 |
| `declaresPriority (by : unit) (scope : List DomainTag) (during : Interval)` | ưu tiên tự khai báo, **có phạm vi** | D3 Điều 7 k.3 |

`DomainTag` là nhãn phạm vi có nguồn (ví dụ «thủ tục hành chính», «điều kiện kinh doanh», «quyền cơ bản của công dân»). Việc gắn
nhãn cho một đơn vị là **dữ liệu đã duyệt** (người quyết, như khái niệm mở). Không có nhãn thì không có ưu tiên (fail closed).

Từ quan hệ, hàm `unitInForce (u) (t) : Option Bool` = đơn vị thuộc văn bản đang có hiệu lực tại `t`, chưa bị bãi bỏ trước `t`, không
bị tạm ngừng tại `t`. `none` khi dữ liệu thiếu hay mâu thuẫn (ví dụ hai `amends` cùng ngày lên cùng đơn vị): kết quả là «không biết».

#### 3. Đồng nhất atom giữa văn bản (`Core/AtomLink.lean`, mới)

`AtomLink := { a : DocId × String, b : DocId × String, source, status : reviewed | proposed }`. Bảng atom hợp nhất là các lớp tương
đương của link **đã duyệt**; atom không có link là **khác nhau** (không bao giờ ghép theo tên). Một link `proposed` làm mọi kết luận
dùng nó thành ứng viên. R1 (văn bản dưới điền tham số mở) được biểu diễn bằng link từ atom mở của văn bản trên tới **một điều kiện**
của văn bản dưới (`fills : Cond` trên bảng atom của văn bản dưới), có nguồn `details`.

#### 4. Ngày mốc và lát cắt (`Verify/Timeline.lean`, mới)

- `breakpoints W` = mọi đầu mút khoảng (văn bản, quan hệ, ủy quyền) và mọi ngày trong atom chuyển tiếp («trước ngày …»), rơi trong
  cửa sổ `W`, sắp xếp, bỏ trùng. Các đoạn giữa hai mốc liên tiếp là hữu hạn.
- `sliceAt t : List DocNorm → List Norm` = các norm có đơn vị `unitInForce _ t = some true`; đơn vị `none` làm cả lát «không biết».
- **L2-a** (phát biểu đề xuất): với mọi `t₁ t₂` cùng một đoạn, `sliceAt t₁ = sliceAt t₂`. Hệ quả: kiểm một đại diện mỗi đoạn tương
  đương kiểm mọi `t` trong `W`. Chứng minh trên `Date.key` (số tự nhiên), không cần lịch.

#### 5. Xử lý xung đột giữa văn bản (`Verify/Resolve.lean`, mới)

Cặp `(x, y)` của hai `DocNorm` xung khắc tại `(s, t)` theo đúng `Conflict` của Level 1 trên lát `sliceAt t` (L2-b). Thứ tự quyết:

1. **M3** (trong một văn bản): như Level 1, khi `x.doc = y.doc`.
2. **Điều chỉnh có căn cứ (M4a)**: nếu `x` có quan hệ `suspends`/`amends`/`declaresPriority` lên đơn vị của `y`, văn bản của `x` có căn
   cứ là một `authorizesOverride` mà: bậc người trao ≥ bậc văn bản của `y`, người được trao là cơ quan ban hành `x`, `t` trong
   `window`, đơn vị của `y` không mang nhãn `excluded` → `x` thắng, **kèm danh sách `conditions` chưa kiểm** (tham số mở; ví dụ «đã
   báo cáo Ủy ban Thường vụ Quốc hội»). Kết quả là «thắng có điều kiện», không bao giờ «hợp lệ».
3. **M1**: bậc khác nhau → văn bản bậc cao thắng; đồng thời báo **X2** (văn bản dưới trái văn bản trên).
4. **M2**: cùng cơ quan ban hành, cùng bậc → văn bản ban hành sau thắng; nếu không có `amends`/`repeals` nối hai đơn vị thì báo **X3**.
5. **M4b** (ưu tiên tự khai báo **không** có căn cứ, hay phạm vi không khớp nhãn): không quyết; nếu M1/M2 cho hướng ngược lại thì
   **X4**, kết quả «không biết», kèm kết luận dưới từng cách đọc (bỏ M4b / giữ M4b), như `readings` ở Level 1.
6. Không quy tắc nào áp dụng → **X1**.

Kiểu kết quả: `Verdict := winsCond (n : NormId) (unchecked : List ParamName) | wins (n) | unresolved | disagree (readings)`. Không
có giá trị nào nghĩa là «văn bản vô hiệu».

**L2-c** (phát biểu đề xuất): `resolve` trả `wins n` hay `winsCond n _` khi và chỉ khi có một quy tắc ở trên áp dụng được và chọn `n`;
trả `disagree` khi và chỉ khi hai quy tắc áp dụng được và chọn khác nhau; mỗi kết luận dưới một cách đọc là định lý riêng.

#### 6. Các phát hiện còn lại (`Verify/CrossFindings.lean`, mới)

- **X5**: `delegates` không có `details` đang có hiệu lực tại `t`; `cites` tới đơn vị không có, đã bãi bỏ, đang tạm ngừng, hay tới
  `described` không phân giải được tại `t`; chế tài dẫn tới giấy phép mà thủ tục cấp đang tạm ngừng (corpus-level2 mục 6.2) là một ca.
- **X6**: `details` có norm trên act hay atom **ngoài** `scope` của `delegates` nó nhận (đây là phần kiểm «giao diện» của I1).
- **X7**: hai atom có link đã duyệt nhưng định nghĩa nguồn khác nhau trên phần đã mã hóa (cần dữ liệu định nghĩa; làm sau cùng).
- Báo riêng, không vào kết luận nhất quán: **chế tài lệch** (bản đồ chế tài, corpus-level2 mục 6, gồm hai ca «chồng chế tài»),
  **khoảng trống thời gian**.

#### 7. Validator và cửa vào

- `validateL2` chạy **trước** mọi tìm kiếm, như `analyze` ở Level 1: ngày hợp lệ, khoảng không rỗng, mọi `ClauseRef` của quan hệ trỏ
  tới văn bản có trong kho, mọi `DocNorm` có văn bản, `rank` có mặt, không chu trình `amends`, quan hệ `details` trỏ tới `delegates` có
  thật, link atom trỏ tới atom có thật. Một lỗi là phát hiện và làm kết quả «không biết», không bao giờ bị bỏ qua.
- Cửa vào duy nhất `analyzeL2Report (corpus) (W)`; mọi thứ dưới nó trong `LexProof.Internal`, thêm vào `#audit_encapsulation`.
- Bản in tách khỏi Level 1, ghi: cửa sổ `W`, trạng thái duyệt của từng nhóm dữ liệu (văn bản, quan hệ, link, nhãn), «ỨNG VIÊN» cho
  tới khi L2-a/b/c có trong `#audit_axioms`, và danh sách điều kiện thủ tục chưa kiểm.

#### 8. Thứ tự làm (mỗi bước có `lake build` xanh và ca thử riêng)

| Bước | Nội dung | Ca thử đầu tiên |
|---|---|---|
| S1 | `Doc`, `Interval`, `Date.valid`, `unitInForce`, `breakpoints`, `sliceAt`; chứng minh **L2-a** | C24 trên D1 + D3: kết quả đổi tại 01/7/2026 và tại 01/3/2027 (I2) |
| S2 | `delegates`/`details`, `AtomLink`, X5, X6 trên D1 + D2 (I1) | 5 atom mở của `Law44` được D2 Điều 5, 6 điền |
| S3 | `resolve` với M1, M2, M4a, M4b; chứng minh **L2-b**, **L2-c** | C24 với D11: «D3 thắng có điều kiện»; bỏ D11 khỏi kho → X4 |
| S4 | bản đồ chế tài (báo riêng) | hai ca chồng chế tài của corpus-level2 mục 6 |

### Hệ quả

- Không đổi `Norm`, `Cond`, `Atoms`, hay định lý Level 1 nào. `SourceId.docType`/`effective` (ADR-0007) không được dùng để quyết
  hiệu lực; nguồn duy nhất là `Doc.inForce` và quan hệ.
- Trust base Level 2 thêm: `rank`, nhãn `DomainTag`, `AtomLink`, bảng `DescribedTarget`, và quy ước «đến hết ngày D». Ghi vào
  `docs/requirements.md#traceability` khi có mã.
- ADR-0035 mục 2 (M4) và mục 4 (ví dụ X4) được làm mịn thành M4a/M4b ở đây; ADR-0035 không sửa chữ. Nếu ADR này được chấp nhận, thêm
  một dòng «làm mịn bởi ADR-0036» vào chỉ mục.
- Cần câu trả lời của chuyên gia trước S3: Q11 (phạm vi M4), Q14 (thứ bậc), Q15 (phạm vi được trao quyền). S1, S2 làm được trước.
- Thêm thư mục dữ liệu Level 2 (ví dụ `data/level2/` cho văn bản, quan hệ, link, nhãn) là **thay đổi cấu trúc thư mục**: hỏi người
  phụ trách trước khi tạo.
- Chưa giải quyết: lex specialis không có trong D0 Điều 58 nên không là quy tắc; nếu chuyên gia cho là cần, thêm bằng ADR riêng.

### Tiến độ

- **S1 xong 2026-11-29** (`lake build` xanh, `#audit_axioms` qua): `Core/Doc.lean`, `Verify/Timeline.lean`,
  `Verify/TimelineTests.lean`, `Laws/Level2Alcohol.lean`; phiếu nguồn `data/level2/alcohol-s1.md`. Khác với mục 4: L2-a được chứng
  minh trên khóa số của ngày (`Date.key`) với điều kiện «cùng phía mọi mốc» (`SameSegment`); tập đại diện là đầu cửa sổ cộng mọi mốc
  trong cửa sổ (`Window.reps`), không bỏ trùng. Mục III của Nghị quyết 66.18 Phụ lục I.2 Tiểu mục 3.2 phần B (tạm ngừng một cụm từ
  trong khoản 1 Điều 16) không mã hóa được vì `ClauseRef` chưa có đơn vị nhỏ hơn khoản; ghi trong `notEncoded`.
- **S2 xong 2026-11-29** (`lake build` xanh, audit qua): `delegates`, `details` trong `Relation`; `Verify/Delegation.lean`,
  `Verify/DelegationTests.lean`, `Laws/Level2Delegation.lean`; phiếu `data/level2/alcohol-s2.md`. Khác với mục 3 và bước S2 trong
  bảng mục 8: liên kết atom ở bước này chỉ ở mức **giao diện** (đơn vị nhận nêu atom nào nó cho nội dung); `AtomLink` với điều kiện
  `fills : Cond` của văn bản dưới cần mã hóa nội dung Nghị định 24/2020 và người duyệt, nên tách thành **S2b**. Thêm loại báo riêng
  `unanchored` (đơn vị tự nhận là quy định chi tiết mà không khớp chỗ giao nào; không phải X6).
- **S2b xong 2026-11-29, bản nháp chưa duyệt** (`lake build` xanh, audit qua): `Verify/Fill.lean` (thay atom mở bằng điều kiện, có
  định lý nghĩa), `Laws/Level2Fill.lean`; phiếu `data/level2/alcohol-s2b.md`. Khác với mục 3: không có kiểu `AtomLink` riêng; liên kết
  là một lần điền `(chỉ số bộ đọc, điều kiện)` trên bảng ghép `Law44.tS ++ tD2`, và việc dùng lại atom của `Law44` trong điều kiện là
  dữ liệu cần duyệt. Kiểm toàn module bằng `analyzeP` không xong trong 50 phút; thay bằng `changed_never_conflict`. Phát hiện phụ:
  bản mã hóa `Law44` có thể bỏ sót việc Điều 13 dẫn chiếu Điều 12 (Q20), ứng viên sửa bản mã hóa, chưa sửa.
- **S3 phần chung xong 2026-11-29** (`lake build` xanh, audit qua): `amends`, `authorizesOverride`, `declaresPriority`, `tags` trong
  `Relation`; `Verify/Resolve.lean` (L2-b, `resolve`, L2-c, X1–X4), `Verify/ResolveTests.lean` (kho tổng hợp). Khác với mục 5: L2-c
  được phát biểu theo chiều «kết luận ⇒ điều kiện của quy tắc» (một định lý cho mỗi loại), chưa có chiều ngược; khi cả hai bên cùng có
  M4a thì kết quả là chưa giải quyết (X1); ưu tiên tự khai báo chỉ áp dụng cho đơn vị có nhãn nằm trong phạm vi của nó, đơn vị không
  nhãn thì không có ưu tiên (fail closed). **Chưa** áp dụng vào kho thật: chờ nhãn đã duyệt và Q11, Q14, Q15.
- **Cách đọc cho tác động của văn bản dưới lên văn bản trên, 2026-11-30**: `Verify/Standing.lean`, `Laws/Level2C24.lean`, phiếu
  `data/level2/alcohol-s3.md`. Mục 4 của ADR này (lát cắt) đã ngầm coi mọi `suspends`/`repeals`/`amends` có hiệu lực như văn bản tự nói;
  điều đó sai khi văn bản tác động có bậc thấp hơn đích (Nghị quyết 66.18 với Luật 44). Sửa bằng ba cách đọc (`asStated` = S1,
  `authorizedOnly`, `strict`) tính song song, không chọn; thêm `basedOn` (căn cứ ban hành) để biết việc tác động có dựa trên trao quyền
  không. Kết quả S1 (`sunset_back`, `c24_*`) giữ nguyên nhưng nay ghi rõ là dưới cách đọc `asStated`.

<a id="adr-0037"></a>

## ADR-0037: Tạm ngừng một phần của đơn vị (cụm từ bên trong khoản)

- **Status**: **Accepted** 2026-12-08 (người phụ trách dự án duyệt cùng ngày; mã đã viết trên nhánh `level2-corpus`, commit `5a13055`)
- **Ngày**: 2026-12-08
- **Liên quan**: [ADR-0035](#adr-0035) mục 7 điều kiện 2 («D3 mã hóa ít nhất ba đơn vị tạm ngừng»),
  [ADR-0036](#adr-0036) §2 (quan hệ) và §4 (lát cắt), bước S2b (`Verify/Fill.lean`).

### Bối cảnh

Nghị quyết 66.18/2026/NQ-CP Phụ lục I.2 Mục 3 Tiểu mục 3.2 phần B có ba mục «không thực hiện». Mục I và II tạm ngừng cả một
đơn vị (nhánh (i) khoản 11 Điều 5; Điều 15) và đã mã hóa bằng `suspends`. Mục III viết:

> Không thực hiện quy định “Đáp ứng quy định tại khoản 4, khoản 5 Điều 15” tại khoản 1 Điều 16

Khoản 1 Điều 16 Luật 44 là «Đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật này». Mục III bỏ **một cụm từ**, không
bỏ cả khoản: trong thời gian Nghị quyết 66.18 có hiệu lực, khoản 1 vẫn đòi đáp ứng Điều 18. `suspends` chỉ biết tắt cả đơn vị, nên
mục III đang nằm trong danh sách «không mã hóa».

Bản mã hóa Level 1 (đã duyệt) dùng **một** atom cho cả câu: `dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18`; norm `Điều 16:16.1` cấm bán
qua thương mại điện tử khi atom này sai.

### Các phương án đã xét

1. **Tạm ngừng cả khoản 1 Điều 16.** Sai nghĩa: bỏ luôn yêu cầu Điều 18. Đã bác ở bước S1.
2. **Coi cụm từ là một đơn vị pháp lý** (thêm trường vào `ClauseRef`). Cụm từ không phải điều, khoản, điểm; và tắt một «đơn vị con»
   không có norm riêng thì không đổi gì, vì norm nằm ở khoản.
3. **Tách atom trong bản Level 1** thành hai atom (khoản 4, 5 Điều 15; Điều 18). Đổi bản đã duyệt và bảng thuật ngữ, phải duyệt lại
   bốn điều; không cần cho Level 1.
4. **Quan hệ mới `suspendsPart` + cách đọc là phép thay atom** (chọn). Quan hệ ghi đúng chữ của văn bản (đơn vị đích, cụm từ, khoảng
   thời gian). Tác động lên norm là một **cách đọc** riêng, ghi trong module `Laws` và phải được duyệt: trong khoảng đó, mỗi norm của
   đơn vị đích được đọc với một phép thay atom (`Norm.substAll`, đã có định lý ở S2b).

### Quyết định

- `Core/Doc.lean`: `Relation.suspendsPart (src : SrcRef) (target : UnitRef) (during : Interval) (phrase : String)`.
  `blocksAt` luôn sai (đơn vị vẫn có hiệu lực); `endpoints` là hai mốc của khoảng (để L2-a cắt đúng chỗ). Thêm
  `Relation.actsAt k`: quan hệ đang tác động tại `k` (bãi bỏ, sửa đổi từ ngày của nó; tạm ngừng, tạm ngừng một phần trong khoảng).
- `Verify/PartSuspend.lean`: `PartReading` = (đơn vị đích, cụm từ, danh sách phép thay). `applyParts` thay norm của mọi đơn vị bị một
  `suspendsPart` đang tác động phủ; **không có cách đọc cho một cụm từ đang tác động ⇒ `none` (không biết)**, không bỏ qua.
  `sliceAtP` = `applyParts` rồi `sliceAt`. Định lý: `applyParts_congr`, `sliceAtP_congr` (L2-a giữ nguyên), `applyParts_eq_some_self`
  (kho không có `suspendsPart` thì không đổi gì), `applyParts_mem` (norm giữ id, act, modality; chỉ điều kiện đổi qua `substAll`).
- `missingReadings`: mỗi `suspendsPart` không có cách đọc là một phát hiện dữ liệu; `analyzeL2` khi đó trả «không biết».
- `standing` xét `suspendsPart` như `suspends` (văn bản dưới tác động lên văn bản trên cần căn cứ, câu hỏi Q15).
- Mục III: cách đọc thay atom `dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18` bằng atom mới `l2_dap_ung_quy_dinh_dieu_18` («đáp ứng
  quy định tại Điều 18»). Cách đọc này dựa trên giả định: atom cũ đúng khi và chỉ khi cả hai phần đúng. Giả định đó vào **trust base**.

### Hệ quả

- D3 có ba đơn vị tạm ngừng được mã hóa (phần mã của điều kiện 2, ADR-0035); cả ba còn là **dữ liệu chưa duyệt**.
- Chưa làm: các cách đọc «chỉ khi có căn cứ» / «chặt» (`Verify/Standing.lean`) cho `suspendsPart`; phép thay luôn áp như văn bản
  ghi. Chỉ số atom trong phép thay không được kiểm với bảng bộ đọc của module (lỗi chỉ số làm sai nghĩa, không làm sai chứng minh).
- Người duyệt cần xem thêm một dòng trong phiếu S1 (cụm từ, cách đọc, atom mới).

<a id="adr-0038"></a>

## ADR-0038: Thiết kế sửa bản mã hóa (b) và đề xuất sửa văn bản (c), Level 1

- **Status**: **Proposed** 2026-12-09
- **Ngày**: 2026-12-09
- **Liên quan**: [ADR-0034](#adr-0034) (phạm vi: làm (b), (c); điều kiện S1–S4; viết ADR thiết kế trước khi viết mã),
  [ADR-0030](#adr-0030) (lỗi soạn thảo), [ADR-0011](#adr-0011) (cổng người duyệt),
  [ADR-0033](#adr-0033) (dịch qua API, đang hoãn), FR4, FR15, RQ5, RQ6. Khảo sát tài liệu: `docs/research.md#related-work` mục I.

### Bối cảnh

ADR-0034 chọn hai việc sửa. (b): khi bản mã hóa sai, một bản sửa chỉ tới người duyệt khi kernel đã chứng minh S1 hợp lệ, S2 đúng ca
kích hoạt, S3 cục bộ, S4 không lùi. (c): với một xung đột hay lỗi soạn thảo có chứng minh, công cụ sinh nhiều phương án sửa văn bản từ
một tập toán tử đóng; mỗi phương án có chứng minh hết xung đột, không sinh xung đột mới, và danh sách chính xác tình huống đổi kết quả.

Ba điều đã có trong repo làm nền:

1. **So sánh hai danh sách norm** (`Verify/Sunset.lean`, việc A9): `sunsetDiff` liệt kê id có norm khác nhau; `sunset_frame` chứng minh,
   với **mọi** bảng atom và mọi tình huống, id không được liệt kê thì kết quả không đổi; `change_iff_*` cho tập tình huống đổi chính
   xác. Định lý này không phụ thuộc thời gian: nó so **bất kỳ** hai phiên bản, nên dùng lại được cho S3 và cho «danh sách đổi» của (c).
2. **Kiểm theo cặp có chiếu** (`Verify/AnalyzeProjected.lean`): xung đột được kiểm trên từng cặp cùng act, chỉ trên các atom cặp đó dùng.
   Một bản sửa chỉ đổi vài norm thì chỉ các cặp chứa norm đổi cần kiểm lại.
3. **Bộ chạy ca** (`Verify/Cases.lean`, `CasesScoped.lean`): kết quả của mỗi ca là một định lý.

`Law44` hiện nhất quán, nên (c) chưa có xung đột thật để sửa trên văn bản này; đánh giá trước trên xung đột gieo (`eval/mutation/`).

### Khảo sát (tóm tắt mục I của `docs/research.md#related-work`)

- Thay đổi chuẩn tắc theo kiểu AGM (Alchourrón, Gärdenfors, Makinson 1985; Boella, Pigozzi, van der Torre 2009, 2016): tìm **một** hệ sau
  sửa thỏa các tiên đề «thay đổi ít nhất». Ở đây công cụ **không chọn**: nó liệt kê phương án và đo chính xác phần đổi. Ta không khẳng
  định các tiên đề AGM; chỉ chứng minh «thành công» (xung đột hết) và «không đổi ngoài vùng khai báo».
- Thứ bậc trong bộ quy phạm (Alchourrón, Makinson 1981): đặt thứ tự ưu tiên giữa các norm để gỡ mâu thuẫn ⇒ toán tử C1, C2.
- Tinh chỉnh bằng ngoại lệ (Maranhão) và «thu hẹp» norm trên vùng xung đột (Vasconcelos, Kollingbaum, Norman 2009) ⇒ toán tử C3, C4.
- Bãi bỏ, hủy bỏ, rút gọn theo thời gian (Governatori, Rotolo 2008–2010; Governatori và cs. 2013): thuộc Level 2, để ADR sau (I6).
- Vòng mã hóa – dịch ngược – sửa có phạm vi (Amrollahi và cs. 2026): gần (b); họ kiểm tương đương bằng solver, ta bằng kernel.

### Các phương án đã xét

1. **Kiểm cả module sau sửa từ đầu** (`analyzeP` trên toàn bộ). Đơn giản nhưng `Law44` build khoảng 330 giây mỗi bản sửa; mỗi vòng (b)
   và mỗi phương án (c) phải chờ như vậy. Giữ làm **kiểm cuối** cho bản người duyệt chấp nhận, không làm vòng lặp chính.
2. **Kiểm tăng dần** (chọn): chứng minh một lần rằng cặp không chứa norm đổi thì kết quả không đổi; mỗi bản sửa chỉ kiểm cặp chứa norm
   đổi, ca, và vùng đổi.
3. **Để LLM tự kiểm** (hỏi lại LLM bản sửa có đúng không). Không phải chứng minh; bác.

### Quyết định

#### 1. Phần chung: `Verify/Patch.lean`

- `Patch` = danh sách norm thay thế, norm thêm, id bỏ (dữ liệu, in được, so được bằng `DecidableEq`). `Patch.apply ns`.
- `normDiff` = `sunsetDiff` đổi tên cho đúng nghĩa chung (giữ tên cũ làm bí danh). Định lý dùng lại: `frame`, `complete`, `change_iff_*`.
- **Vùng đổi của một id**: điều kiện `changeCond o n` = «`o` áp dụng khác `n` áp dụng», dựng thành `Cond` (thêm/bỏ: chính điều kiện áp
  dụng của norm). Định lý: tại mọi điểm, `changeCond` đúng ⇔ kết quả của id đó đổi. In bằng lời như phản ví dụ (FR9), và **đếm** số
  điểm trên phép chiếu xuống các atom của hai norm (kích thước vùng đổi, độ đo của RQ5, RQ6).
- **Kiểm xung đột tăng dần**: định lý `projHits_patch`: tập cặp xung đột của module sau sửa = cặp xung đột cũ không chứa id đổi ∪ cặp
  xung đột mới có chứa id đổi. Nên «không xung đột mới» chỉ cần kiểm cặp chứa id đổi.

#### 2. (b) Sửa bản mã hóa: `Verify/RepairB.lean`

Đầu vào: module nháp (bảng atom, bộ đọc, norm), tín hiệu kích hoạt (một trong: `check` bác, `pfindings` khác rỗng, người duyệt bác có lý
do, một ca cho kết quả khác nhãn chuyên gia), bản sửa (`Patch`, có thể kèm atom mới), và **tập id được phép đổi** `D` (khai báo trước
khi xem bản sửa: các norm của khoản bị bác, hoặc norm trong kết quả của ca kích hoạt).

Một hàm `repairCheck : Bool`, tính bằng `decide +kernel`, và định lý `repairCheck_sound` cho bốn mệnh đề:

- **S1 hợp lệ**: `pfindings` của module sau sửa rỗng (bảng, bộ đọc, tham chiếu, chu trình ưu tiên).
- **S2 đúng ca**: ca kích hoạt cho đúng nhãn đã ghi. Nhãn là của người (chuyên gia hay người duyệt), không bao giờ của LLM.
- **S3 cục bộ**: `normDiff` cũ và mới ⊆ `D`; theo `frame`, mọi id ngoài `D` giữ nguyên kết quả **tại mọi tình huống**. In vùng đổi và
  kích thước của từng id trong `D`.
- **S4 không lùi**: mọi ca đạt trước khi sửa vẫn đạt; ca ngoài phạm vi vẫn được báo là ngoài phạm vi, không tính là đạt.

Vòng lặp nằm ngoài Lean (`pipeline/repair.py`, không tin cậy): sinh bản sửa (LLM hoặc người) → ghi tệp Lean kiểm → `lake env lean` →
nếu `repairCheck` sai, gửi lại lý do (mệnh đề nào sai, ca nào) → tối đa **N = 3** vòng; hết vòng thì khoản vào `notEncoded` với lý do
(FR4). Bản qua cả bốn vẫn chỉ là **đề xuất**: phải qua `translate.py check` và phiếu người duyệt như bản dịch đầu (ADR-0011).

#### 3. (c) Đề xuất sửa văn bản: `Verify/RepairC.lean`

Đầu vào: một cặp xung đột có chứng minh `(n₁, n₂)` (`pairHit`), hoặc một chứng nhân lỗi soạn thảo (ADR-0030). Tập toán tử **đóng**,
mỗi toán tử sinh tối đa một phương án, theo thứ tự cố định (không xếp hạng):

| Mã | Toán tử | Áp cho |
|---|---|---|
| C1 | `n₁` ưu tiên hơn `n₂` (thêm vào `priority`) | xung đột |
| C2 | `n₂` ưu tiên hơn `n₁` | xung đột |
| C3 | thêm ngoại lệ cho `n₁` đúng trên vùng xung đột (điều kiện áp dụng của `n₂`) | xung đột |
| C4 | thêm ngoại lệ cho `n₂` trên vùng xung đột | xung đột |
| C5 | thu hẹp điều kiện của một norm bằng một điều kiện **do người đưa** (công cụ chỉ kiểm, không sinh) | xung đột |
| C6 | bỏ norm chết (không bao giờ áp dụng) | lỗi soạn thảo |
| C7 | bỏ ngoại lệ không bao giờ kích hoạt | lỗi soạn thảo |
| C8 | sửa đích dẫn chiếu treo sang một đơn vị **do người đưa**, có trong danh mục | dẫn chiếu treo |

Mỗi phương án kèm ba định lý (tính bằng `decide +kernel` trên module nhỏ hoặc theo cặp):

- **thành công**: cặp `(n₁, n₂)` sau sửa không còn xung đột (hoặc chứng nhân lỗi soạn thảo không còn);
- **không xung đột mới** trên phần đã mã hóa (`projHits_patch`, chỉ cặp chứa id đổi);
- **danh sách đổi**: `normDiff` và vùng đổi của từng id, in bằng lời. C6, C7 phải có vùng đổi **rỗng** (bỏ thứ không bao giờ có tác
  dụng thì không tình huống nào đổi); nếu khác rỗng thì phương án bị loại.

Kết luận duy nhất được in: «phương án này hết xung đột đó trên phần đã mã hóa, và chỉ đổi kết quả ở các tình huống sau». Công cụ không
chọn, không xếp hạng theo giá trị pháp lý, không viết câu chữ sửa luật; nếu LLM viết câu chữ tiếng Việt thì ghi «chưa kiểm». Phương án
không bao giờ vào `Laws` (chỉ ở `eval/` hoặc `reports/`).

#### 4. Đánh giá (RQ5, RQ6), ghi trước khi chạy

- (b): dùng lại đột biến Level 1 (`eval/mutation/`): các mutant «vô hình» làm ít nhất một ca đổi (77 mutant, `eval/mutation/posthoc-cases.md`)
  là lỗi dịch gieo có ca kích hoạt sẵn. Đo: số sửa được trong N vòng, số vòng, bản sửa trùng bản gốc hay chỉ cùng kết quả trên ca, kích
  thước vùng đổi. Người duyệt chấm một mẫu bản sửa.
- (c): xung đột gieo bằng M1, M2 đã bị phát hiện trong `eval/mutation/`. Đo: số phương án có đủ ba định lý, kích thước vùng đổi; về sau
  người học luật đánh giá phương án chấp nhận được (RQ6).

### Hệ quả

- Thứ tự làm: `Verify/Patch.lean` (phần chung, có định lý) → (c) trên xung đột gieo → (b) với bản sửa do người viết → (b) với LLM khi có
  quyết định về API (P5). Mỗi bước có `lake build` xanh và ca thử.
- Không đổi `Core`. Không đổi các module `Laws` đã duyệt.
- Trust base thêm: nhãn của ca kích hoạt (S2) và tập `D` (S3) do người khai báo; điều kiện do người đưa ở C5, C8.
- Không có: sửa ở Level 2 (bãi bỏ rõ ràng, điều khoản chuyển tiếp, thu hẹp ủy quyền: ý tưởng I6), để ADR sau khi Level 2 xong.
- Chưa giải quyết: «thay đổi ít nhất» theo nghĩa AGM; ta chỉ đo và in phần đổi, không tối ưu nó.

<a id="adr-0039"></a>

## ADR-0039: Hệ thống web chạy trên máy: tải văn bản lên, tách, dịch, kiểm, duyệt, báo cáo (Level 1)

- **Status**: **Accepted** 2026-12-09 (người phụ trách dự án đồng ý trong phiên làm việc: hệ thống trên localhost; duyệt ngay trên
  trang web; dịch bằng dán tay trước, thử model mở chạy trên máy; fine-tune để sau khi có dữ liệu duyệt)
- **Ngày**: 2026-12-09
- **Liên quan**: [ADR-0011](#adr-0011) (cổng người duyệt), [ADR-0033](#adr-0033)
  (dịch qua API, vẫn hoãn), [ADR-0034](#adr-0034) (chatbot để sau; đây **không** phải chatbot), FR3, FR5, FR9, N7.

### Bối cảnh

Repo chỉ có lõi Lean và các lệnh dòng lệnh. Không ai ngoài người viết repo thử được công cụ. Đường đi đã có đủ mảnh nhưng gắn cứng vào
Luật 44: bộ tách (`segment.py`) ghim sha256 và dòng đầu trang Công báo của một tệp; câu lệnh dịch (`translate.py`) ghi cứng tên văn bản;
`run.py`, `report.py`, `promote.py` có bảng văn bản cố định.

Máy hiện có: RTX 4050 Laptop 6 GB, RAM 16 GB. Đủ **chạy** model mở 7–8B nén 4-bit; không đủ **train** model như vậy. Dữ liệu đã duyệt:
15 điều, 77 norm, một văn bản: quá ít để fine-tune.

### Quyết định

1. **Một máy chủ web bằng thư viện chuẩn Python** (`pipeline/web.py`, `http.server`), chỉ nghe `127.0.0.1`. Không thêm gói. Trang
   HTML do máy chủ dựng, không framework. Dữ liệu làm việc ở `eval/web/<mã>/` (git bỏ qua), không ghi vào `data/raw` hay `reports/`.
2. **Các bước**, mỗi bước dùng lại công cụ đã có, không viết lại logic:
   - tải lên PDF có lớp chữ (`pdftotext -layout`), `.docx` (đọc XML trong tệp nén), hoặc `.txt`; PDF ảnh quét bị **từ chối** kèm lý do
     (không OCR);
   - tách bằng `segment.segment` với mẫu dòng đầu trang và dòng kết thúc **chung**, cho phép văn bản không có chương; hiện các kiểm S1–S5;
     hành vi cũ cho Luật 44 không đổi;
   - dịch từng điều qua một **ô cắm**: (a) dán tay: trang hiện câu lệnh, người dán câu trả lời; (b) model mở chạy trên máy qua Ollama
     (`http://127.0.0.1:11434`, gọi bằng `urllib`); (c) API: để sau (ADR-0033);
   - `translate.check` từng bản dịch; bản có phát hiện bị từ chối, nêu lý do;
   - Lean chạy trên bản nháp (`run.py`): kết quả **Evaluated**, nhãn «BẢN NHÁP, CHƯA DUYỆT», ba giá trị, cờ rỗng;
   - duyệt trên web: mỗi norm cạnh chữ luật, chấp nhận hoặc bác kèm lý do, tên người duyệt; trang ghi phiếu đúng định dạng
     `promote.py sheet`; chỉ `promote.py` (đã có kiểm sha256) đưa vào `LexProof/Laws/` và build.
3. **Ranh giới tin cậy không đổi.** Máy chủ, bộ tách, model đều không tin cậy. Không gì vào `Laws` nếu chưa qua phiếu duyệt hoàn chỉnh.
   Mọi kết quả trước khi duyệt mang nhãn bản nháp. Model mở hay dán tay đều cho cùng định dạng JSON, cùng bị `check` và người duyệt.
4. **Mỗi lần duyệt được lưu** (bản dịch, sha256, chấp nhận/bác, lý do, nguồn dịch: dán tay hay model nào). Đây là dữ liệu cho việc
   fine-tune sau này và cho phép đo «tỉ lệ norm được chấp nhận theo nguồn dịch».
5. **Fine-tune để sau**: khi có vài trăm norm đã duyệt từ ít nhất 2–3 văn bản. Lúc đó viết ADR riêng (dữ liệu, cách chia tập, thước đo).

### Hệ quả

- Làm theo từng phần, mỗi phần có test: (i) tải lên, tách, dịch dán tay, kiểm, chạy Lean; (ii) model mở; (iii) duyệt và `promote`.
- Bộ tách, câu lệnh dịch, `run.py` nhận văn bản đăng ký lúc chạy, không chỉ Luật 44.
- Giới hạn: PDF quét không dùng được; bộ tách dựa vào cách trình bày «Chương / Điều / khoản / điểm» chuẩn, văn bản lạ có thể tách
  sai (S1–S5 báo, người xem); thời gian Lean tăng theo số norm (Luật 44 gộp: khoảng 330 giây).
- Cài Ollama và tải model mở là thay đổi trên máy (người phụ trách dự án đã đồng ý 2026-12-09); không phải phụ thuộc của repo.

<a id="adr-0040"></a>

## ADR-0040: Hỏi bằng lời qua model chạy trên máy (Qwen3.5-9B), câu trả lời do kernel tính

- **Status**: **Accepted** 2026-12-10 (người phụ trách dự án chọn «cả hai»: trang đọc kết quả, và hỏi bằng lời thường qua
  Qwen3.5-9B). Thay một phần [ADR-0034](#adr-0034): phần «chatbot để sau Level 2».
- **Liên quan**: [ADR-0039](#adr-0039) (web trên máy), [ADR-0011](#adr-0011) (biên tin
  cậy), [ADR-0019](#adr-0019) (câu tất định), B1 (`pipeline/ask.py`).

### Bối cảnh

ADR-0034 hoãn mọi giao diện hỏi đáp tới khi Level 2 xong. Ngày 2026-12-10 người phụ trách dự án muốn người dùng **đọc** được
các kết quả đã kiểm bằng Lean kernel và **hỏi** bằng tiếng Việt thường qua web, dùng model mở Qwen3.5-9B chạy trên máy. Đã có:
`ask.py` (chọn sự kiện từ bảng atom → bộ chạy ca có định lý → câu trả lời tất định, xuất chứng minh kernel).

Rủi ro chính: model 9B đọc sai câu hỏi (lần đo W2: dịch sai nghĩa Điều 16 cả 5 lần) hoặc nói một câu trả lời trái với điều
kernel đã tính.

### Quyết định

1. **Model chỉ đổi câu hỏi thành sự kiện, không bao giờ trả lời.** Đầu ra của model bị ràng buộc bằng lược đồ JSON: hành vi là
   một id trong danh sách act của module; mỗi sự kiện là một nhãn trong miền của atom hoặc «không rõ». Không có id hay nhãn
   nào ngoài bảng đã duyệt.
2. **Người dùng xác nhận.** Sự kiện model rút ra được điền sẵn vào biểu mẫu của trang hỏi, kèm câu trích từ câu hỏi làm căn cứ
   cho từng sự kiện; người dùng sửa hoặc giữ rồi mới bấm hỏi. Sự kiện «không rõ» để trống, nên kết quả có thể là «không biết»
   (fail closed); model không được điền mặc định.
3. **Câu trả lời luôn là câu tất định** của `ask.render`, tính bằng `runCase` và có thể xuất chứng minh kernel. Không có lời diễn
   giải tự do của model trong bản này; nếu sau này thêm, nó phải hiện bên dưới câu tất định, ghi «không kiểm chứng», và không
   được thay nó.
4. **Trang đọc kết quả** (`pipeline/readout.py`, `/read`) không dùng model: chỉ gom trạng thái duyệt, báo cáo `analyzeReport`,
   các định lý của module cùng tiên đề Lean báo, câu đọc lại của từng norm và các khoản không mã hóa.
5. Đây là giao diện, **không phải đóng góp nghiên cứu** (giữ tinh thần ADR-0034): không đưa vào claim của bài báo ngoài việc mô
   tả hệ thống. Đối tượng đầu tiên vẫn là người làm luật.

### Hệ quả

- Lỗi đọc câu hỏi của model chỉ làm sai **câu hỏi** (người dùng thấy và sửa được), không làm sai **câu trả lời** cho câu hỏi đã
  xác nhận. Không có gì của model vào `Laws`.
- Chất lượng rút sự kiện chưa được đo; trước khi giới thiệu cho người ngoài cần một bộ câu hỏi có đáp án sự kiện (việc sau).
- Chậm: mỗi câu hỏi một lần gọi model (vài chục giây trên GPU 6 GB) cộng một lần chạy Lean.

<a id="adr-0041"></a>

## ADR-0041: Web vận hành được: lưu trạng thái, hàng đợi, log, kiểm tra sức khỏe, sẵn sàng triển khai

- **Status**: **Accepted** 2026-12-18 (người phụ trách dự án chọn «chắc chắn trên máy, sẵn sàng cho MVP và triển khai»).
- **Liên quan**: [ADR-0039](#adr-0039), [ADR-0040](#adr-0040), [ADR-0011](#adr-0011) (biên tin cậy).

### Bối cảnh

`pipeline/web.py` giữ việc nền trong bộ nhớ: tắt máy chủ là mất, không giới hạn số việc Lean chạy cùng lúc, không ghi lại
câu hỏi, lỗi chỉ in ra cửa sổ. Người phụ trách dự án muốn bản đủ chắc để dựng MVP và triển khai sau.

### Quyết định

1. **Lưu trạng thái bằng SQLite của thư viện chuẩn Python** (`pipeline/store.py`, tệp `lexproof.db` trong thư mục dữ liệu),
   không thêm phụ thuộc. Bảng `jobs` giữ việc nền; bảng `asks` ghi mọi câu hỏi trên `/ask` cùng câu trả lời đã hiện.
2. **Fail closed khi khởi động lại**: việc đang chờ hoặc đang chạy lúc máy chủ dừng được đánh dấu `interrupted`, không bao giờ
   `done`; trang việc nói rõ không có kết quả.
3. **Lịch sử câu hỏi chỉ là nhật ký**, không bao giờ đọc ngược. Câu trả lời lấy từ bộ nhớ đệm `answers` chỉ khi khóa trùng:
   khóa là sha256 của mọi tệp Lean trong `LexProof/`, `lean-toolchain`, `pipeline/ask.py` và chính câu hỏi (hành vi, sự kiện,
   khoản). Bộ chạy ca tất định nên cùng khóa cho cùng kết quả; đổi một tệp Lean là đổi khóa. Trang ghi rõ kết quả lấy lại.
4. **Hàng đợi có giới hạn**: tối đa `--workers` việc chạy cùng lúc (mặc định 1, vì mỗi việc là một lần chạy Lean) và
   `--max-queue` việc chờ (mặc định 8); quá thì trả 503 «máy chủ đang bận».
5. **Vận hành**: log xoay vòng ở `logs/web.log` (truy cập, từ chối, lỗi kèm mã lỗi); `GET /healthz` trả JSON (commit, kho dữ
   liệu, số việc theo trạng thái, có `lake` không, trạng thái model), mã 503 khi kho hoặc Lean hỏng; SIGTERM dừng gọn.
6. **Cấu hình**: `--host`, `--port`, `--data-dir`, `--workers`, `--max-queue`, hoặc biến môi trường `LEXPROOF_HOST`,
   `LEXPROOF_PORT`, `LEXPROOF_DATA`, `LEXPROOF_WORKERS`, `LEXPROOF_MAX_QUEUE`.
7. **Mặc định vẫn chỉ 127.0.0.1.** Địa chỉ khác bị từ chối nếu thiếu `--allow-remote`; tên máy được nhận phải khai bằng
   `--allow-host`. Kiểm `Host` và `Origin` giữ nguyên.

### Hệ quả

- Trước khi mở cho người khác qua mạng còn thiếu: đăng nhập và phân quyền (người hỏi, người duyệt), HTTPS (đặt sau một reverse
  proxy), sao lưu `lexproof.db`, và đóng gói Lean kèm model. Mỗi việc đó cần quyết định riêng; bản này không làm.
- Một thư mục dữ liệu chỉ cho một máy chủ: máy chủ thứ hai mở cùng tệp sẽ đánh dấu việc của máy chủ thứ nhất là bị ngắt.
- Test: `pipeline/tests/test_store.py` (kết quả và lỗi còn sau khởi động lại, việc dở thành bị ngắt, hàng đợi có giới hạn,
  ghi câu hỏi, bộ nhớ đệm, sao lưu), `test_web.py` (câu hỏi được ghi, trang lịch sử, lấy lại từ bộ nhớ đệm, kiểm tệp tải lên,
  Lean quá hạn cho «không biết», hết chỗ cho 503, header bảo mật).

### Bổ sung 2026-12-18 (cùng ngày): chịu tải, lỗi, bảo mật, sao lưu

8. **Câu hỏi có giới hạn chạy cùng lúc**: tối đa `--lean-slots` (mặc định 2) lần tính bằng Lean và 1 lần đọc câu hỏi bằng model;
   chờ quá 60 giây thì trả 503 «máy chủ đang bận».
9. **Thời hạn cho mọi lệnh gọi ngoài**: Lean khi hỏi 120 giây (`LEXPROOF_LEAN_TIMEOUT`, chứng minh gấp đôi), đọc module 600 giây,
   bản nháp 1800 giây, model 600 giây, `pdftotext` 120 giây. Lean quá hạn thì trang nói «không biết», không có câu trả lời và
   không ghi vào lịch sử (fail closed); model quá hạn thì người dùng tự chọn sự kiện.
10. **Bộ nhớ đệm câu trả lời** theo mục 3.
11. **Sao lưu**: một bản lúc khởi động rồi mỗi `--backup-hours` giờ (mặc định 24) vào `backups/` qua API sao lưu của SQLite,
    giữ 7 bản; `/healthz` báo bản mới nhất.
12. **Bảo mật**: tệp tải lên phải đúng loại (chữ ký `%PDF-`, zip có `word/document.xml` giải nén không quá 50 MB, văn bản
    UTF-8); mọi trang có header `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, `Content-Security-Policy`.
13. **Đo tải**: `eval/load/loadtest.py`, kết quả cạnh script.

### Bổ sung 2026-12-19: chống làm nghẽn, chia công bằng, đo tài nguyên

14. **Câu hỏi được kiểm bằng Python trước khi chạy Lean**: hành vi, tên sự kiện và giá trị phải có trong bảng atom đã duyệt, khoản
    phải có dạng «Điều N …» (tối đa 80 ký tự). Sai thì từ chối ngay, không tốn một lần chạy Lean (trước đó một câu sai tốn khoảng
    5 giây Lean chỉ để báo «không khớp»). Thử chèn mã Lean gọi lệnh hệ thống vào ô sự kiện và ô khoản: bị coi là dữ liệu.
15. **Giới hạn kết nối**: tối đa `--max-connections` (mặc định 64) kết nối cùng lúc, quá thì trả 503 ngay mà không mở luồng; mỗi
    kết nối phải gửi xong yêu cầu trong 30 giây (chặn kiểu «slowloris»).
16. **Chia công bằng**: khi bật đăng nhập, mỗi tài khoản tối đa `--ask-rate` (mặc định 20) câu hỏi mới mỗi phút; câu lấy từ bộ nhớ
    đệm không tính. Quá thì trả 429.
17. **Bộ nhớ đệm có giới hạn**: tối đa 50 000 câu trả lời, quá thì xóa câu cũ nhất.
18. **Đo tài nguyên**: một lần hỏi là một tiến trình Lean khoảng 280 MB, khoảng 4,3 giây. Máy dev (14 nhân, 20 luồng, 16 GB) với 6
    chỗ Lean: 16 câu hỏi mới cùng lúc xong trong 11,7 giây (với 2 chỗ: 35,7 giây), tức khoảng 80 câu mới mỗi phút
    (`eval/load/results-2026-12-19-slots6.md`). Mặc định `--lean-slots` nay là một phần ba số luồng CPU, trong khoảng 2 đến 6;
    nút thắt là CPU, không phải RAM.

<a id="adr-0042"></a>

## ADR-0042: Tài khoản, vai trò, nhật ký thao tác và thời hạn giữ câu hỏi cho web

- **Status**: **Accepted** 2026-12-18 (người phụ trách dự án chọn: tài khoản riêng có mật khẩu, ba vai hỏi / duyệt / quản trị, mỗi
  người chỉ thấy câu hỏi của mình và câu hỏi tự xóa sau 90 ngày).
- **Liên quan**: [ADR-0041](#adr-0041), [ADR-0011](#adr-0011) (người duyệt là cổng duy nhất vào `Laws`), [ADR-0039](#adr-0039).

### Bối cảnh

ADR-0041 để lại ba thiếu sót trước khi mở web cho người khác: không có đăng nhập (ai vào cũng tải văn bản, dịch, duyệt, và tự gõ
tên người duyệt), lịch sử câu hỏi ai cũng xem được và giữ mãi, không có nhật ký ai làm gì.

### Quyết định

1. **Tài khoản trong cùng cơ sở dữ liệu SQLite** (`pipeline/auth.py`, `store.py`), không thêm thư viện. Mật khẩu băm scrypt của
   thư viện chuẩn, có muối, so sánh thời gian không đổi; tối thiểu 10 ký tự, không chứa tên đăng nhập. Tên không có thật cũng
   tốn cùng thời gian kiểm.
2. **Phiên**: mã ngẫu nhiên trong cookie `HttpOnly; SameSite=Strict` (thêm `Secure` bằng `--secure-cookies` khi có HTTPS), hết
   hạn sau 12 giờ. Cơ sở dữ liệu chỉ giữ sha256 của mã, nên bản sao lưu không chứa mã dùng được. Đổi mật khẩu hoặc khóa tài
   khoản kết thúc mọi phiên của tài khoản đó.
3. **Ba vai**: `ask` (đọc kết quả, hỏi tình huống, xem câu hỏi của mình), `review` (thêm: tải văn bản, dịch, ghi phiếu duyệt, kiểm
   bằng Lean, đưa vào thư viện), `admin` (thêm: trang quản trị, nhật ký, xem mọi câu hỏi). Kiểm vai ở một chỗ duy nhất trước
   mọi đường dẫn (`Handler.gate`); đường dẫn không nhận ra mặc định cần vai thấp nhất đã đăng nhập, không bao giờ mở công khai.
4. **Người duyệt là tài khoản**: khi bật đăng nhập, tên người duyệt trên phiếu là tên hiển thị của tài khoản, máy chủ ghi đè
   mọi giá trị gửi lên. Điều này làm G2.1 (ADR-0011) kiểm được «ai duyệt» ở lớp web; chưa phải chữ ký mật mã.
5. **Tạo tài khoản chỉ bằng dòng lệnh** trên máy chủ (`python pipeline/auth.py create|passwd|disable|enable|list`), không có
   trang web nào tạo hoặc nâng quyền tài khoản.
6. **Chống dò mật khẩu**: tối đa 5 lần sai trong 15 phút cho mỗi tên đăng nhập và mỗi địa chỉ; quá thì trả 429 kể cả khi sau đó
   nhập đúng.
7. **Nhật ký thao tác** (bảng `audit`, trang quản trị): đăng nhập, đăng nhập sai, bị chặn, đăng xuất, tải văn bản, dán hoặc dịch
   bằng model, ghi phiếu duyệt, kiểm Lean, đưa vào thư viện, bị từ chối vì thiếu quyền, thao tác tài khoản.
8. **Giữ câu hỏi 90 ngày** (`--retention-days`): xóa khi khởi động và mỗi 24 giờ; mỗi câu hỏi ghi tên tài khoản hỏi; người vai
   `ask` hoặc `review` chỉ thấy câu hỏi của mình.
9. **Khi nào bắt buộc**: đăng nhập luôn bật nếu `--host` không phải địa chỉ trên máy, hoặc khi thêm `--require-login`; máy chủ
   không khởi động nếu chưa có tài khoản quản trị. Chạy trên 127.0.0.1 không cờ nào thì người ngồi tại máy là quản trị, như trước.
10. `/healthz` cho người chưa đăng nhập chỉ trả `{"ok": …}`; chi tiết (commit, đường dẫn, số việc) chỉ cho quản trị.
11. **Quên mật khẩu và đặt lại** (bổ sung cùng ngày). Hệ thống **không có thư điện tử**, nên không tự gửi liên kết: người dùng nhờ
    quản trị, quản trị chạy `python pipeline/auth.py reset TEN` và gửi đường dẫn `/reset?token=…` in ra. Liên kết dùng một lần,
    hết hạn sau 60 phút, liên kết mới hủy liên kết cũ; trong cơ sở dữ liệu chỉ có sha256 của mã. Đặt lại xong thì mọi phiên của
    tài khoản bị kết thúc, và việc thử liên kết sai bị giới hạn theo địa chỉ như đăng nhập sai. Người đang đăng nhập đổi mật khẩu
    ở trang **Tài khoản** (phải nhập mật khẩu hiện tại; các phiên khác bị đăng xuất, phiên đang dùng được cấp mã mới). Cả hai
    việc đều vào nhật ký. Tự phục vụ qua thư điện tử cần máy chủ gửi thư; chưa làm.
12. **Nút «Quên mật khẩu?» và thông báo sai mật khẩu** (bổ sung 2026-12-19, sau lần dùng thử đầu). Trang đăng nhập có liên kết «Quên
    mật khẩu?» tới `/forgot`: người dùng nhập tên đăng nhập, yêu cầu hiện ở trang Quản trị («Yêu cầu đặt lại mật khẩu đang chờ»),
    quản trị bấm «Tạo liên kết đặt lại» để nhận liên kết dùng một lần (hiện một lần duy nhất, gửi cho người dùng bằng kênh riêng).
    Trang trả lời giống hệt dù tên có thật hay không, và giới hạn số yêu cầu mỗi địa chỉ, nên không dò được tên tài khoản. Sai mật
    khẩu thì trang báo trong khung đỏ, giữ lại tên đã gõ và nói còn bao nhiêu lần thử trước khi khóa 15 phút.
13. **Lỗi `Origin: null` khi đăng nhập** (cùng ngày): header `Referrer-Policy: no-referrer` khiến trình duyệt gửi `Origin: null` cho
    biểu mẫu cùng trang, và kiểm tra CSRF từ chối đăng nhập. Nay đặt `same-origin`, và `null` chỉ được nhận khi trình duyệt báo
    `Sec-Fetch-Site: same-origin`.

### Hệ quả

- Còn thiếu để triển khai thật: HTTPS (đặt sau reverse proxy, rồi `--secure-cookies`), đóng gói Lean và model, đặt lại mật khẩu
  tự phục vụ qua thư điện tử, xác thực hai bước, đăng nhập qua nhà cung cấp ngoài.
- Nhật ký chỉ thêm, không có gì sửa hay xóa nó qua web; chưa chống sửa trực tiếp tệp cơ sở dữ liệu.
- Test: `pipeline/tests/test_auth.py` (băm và chính sách mật khẩu, khóa sau lần sai, chỉ chuyển hướng cùng trang, phiên hết hạn
  và chỉ lưu băm, khóa tài khoản kết thúc phiên, xóa câu hỏi cũ, nâng cấp cơ sở dữ liệu cũ, và một máy chủ thật: chuyển tới trang
  đăng nhập, vai, khóa 429, đăng xuất, Origin lạ, menu theo vai, đặt lại mật khẩu dùng một lần, đổi mật khẩu của chính mình).
