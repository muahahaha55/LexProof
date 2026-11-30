# ADR-0036: Thiết kế `Core` cho Level 2 — văn bản, khoảng hiệu lực, quan hệ, quy tắc xử lý xung đột

- **Status**: **Accepted** 2026-11-29 (người phụ trách dự án duyệt cùng ngày; cho tạo `data/level2/`; bước S1 bắt đầu 2026-11-29)
- **Ngày**: 2026-11-29
- **Liên quan**: [ADR-0035](0035-level-2-definition.md) (định nghĩa Level 2; ADR này **làm mịn** mục 2 và mục 4 của nó, không sửa chữ),
  [ADR-0007](0007-keep-level2-fields-in-sourceid.md) (trường Level 2 trong `SourceId`), [ADR-0021](0021-integrity-constraint-valid.md)
  (`valid` trong trust base), [ADR-0013](0013-directional-priority-and-cycles.md) (ưu tiên có hướng, chu trình),
  [corpus-level2.md](../corpus-level2.md) mục 3, 5, 6, 7 (quan hệ quan sát được), FR16

## Bối cảnh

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

## Các phương án đã xét

| Phương án | Ưu | Nhược | Chọn |
|---|---|---|---|
| A. Thêm trường thời gian, văn bản vào `Norm` | một kiểu duy nhất | đụng mọi định lý Level 1; ADR-0007 đã để sẵn trường mà không cần đổi lược đồ | không |
| B. **Lớp bọc** Level 2 quanh `Norm` không đổi: `DocNorm`, siêu dữ liệu văn bản và quan hệ là dữ liệu riêng | Level 1 nguyên vẹn; L2-b phát biểu được như «Level 1 trên lát cắt» | phải chứng minh lát cắt đúng | **có** |
| C. Mã hóa thời gian thành một atom tình huống | dùng lại ngay bộ tìm kiếm | trục thời gian lẫn vào điều kiện; không tách được «có hiệu lực» với «áp dụng»; không báo được X5 | không |

## Quyết định

Chọn phương án B. Mọi thứ dưới đây là **dữ liệu và hàm thuần** trên miền hữu hạn; tên kiểu là đề xuất.

### 1. Văn bản và thời gian (`Core/Doc.lean`, mới)

- `Date` giữ như cũ; thêm `Date.key : Date → Nat` (năm·10000 + tháng·100 + ngày) để so thứ tự, và `Date.valid` (tháng 1–12, ngày hợp
  lệ theo tháng, năm nhuận). Ngày không hợp lệ là **phát hiện của validator**, không bị sửa ngầm.
- `Interval := { since : Date, until? : Option Date }`, nửa mở `[since, until)`; `until? = none` là chưa có ngày kết thúc. Quy ước «đến
  hết ngày D» được ghi thành `until = D + 1 ngày` **trong dữ liệu**, kèm điều khoản nguồn; công cụ không tự diễn giải câu chữ.
- `Doc := { id, docType, issuer : IssuerId, rank : Nat, issued : Date, inForce : Interval, source : ClauseRef }`. `rank` là **dữ liệu
  đã duyệt**, lấy từ D0 Điều 4 (số nhỏ là bậc cao), kèm điều khoản nguồn; cho tới khi Q14 được trả lời, cột này mang trạng thái
  `proposed`. `source` là điều hiệu lực của chính văn bản, không phải siêu dữ liệu trang web (corpus-level2 mục 7.4).
- `DocNorm := { doc : DocId, unit : ClauseRef, norm : Norm }`. `Norm` không đổi; `norm.source.docId` phải bằng `doc` (validator).

### 2. Quan hệ (`Core/Relation.lean`, mới)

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

### 3. Đồng nhất atom giữa văn bản (`Core/AtomLink.lean`, mới)

`AtomLink := { a : DocId × String, b : DocId × String, source, status : reviewed | proposed }`. Bảng atom hợp nhất là các lớp tương
đương của link **đã duyệt**; atom không có link là **khác nhau** (không bao giờ ghép theo tên). Một link `proposed` làm mọi kết luận
dùng nó thành ứng viên. R1 (văn bản dưới điền tham số mở) được biểu diễn bằng link từ atom mở của văn bản trên tới **một điều kiện**
của văn bản dưới (`fills : Cond` trên bảng atom của văn bản dưới), có nguồn `details`.

### 4. Ngày mốc và lát cắt (`Verify/Timeline.lean`, mới)

- `breakpoints W` = mọi đầu mút khoảng (văn bản, quan hệ, ủy quyền) và mọi ngày trong atom chuyển tiếp («trước ngày …»), rơi trong
  cửa sổ `W`, sắp xếp, bỏ trùng. Các đoạn giữa hai mốc liên tiếp là hữu hạn.
- `sliceAt t : List DocNorm → List Norm` = các norm có đơn vị `unitInForce _ t = some true`; đơn vị `none` làm cả lát «không biết».
- **L2-a** (phát biểu đề xuất): với mọi `t₁ t₂` cùng một đoạn, `sliceAt t₁ = sliceAt t₂`. Hệ quả: kiểm một đại diện mỗi đoạn tương
  đương kiểm mọi `t` trong `W`. Chứng minh trên `Date.key` (số tự nhiên), không cần lịch.

### 5. Xử lý xung đột giữa văn bản (`Verify/Resolve.lean`, mới)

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

### 6. Các phát hiện còn lại (`Verify/CrossFindings.lean`, mới)

- **X5**: `delegates` không có `details` đang có hiệu lực tại `t`; `cites` tới đơn vị không có, đã bãi bỏ, đang tạm ngừng, hay tới
  `described` không phân giải được tại `t`; chế tài dẫn tới giấy phép mà thủ tục cấp đang tạm ngừng (corpus-level2 mục 6.2) là một ca.
- **X6**: `details` có norm trên act hay atom **ngoài** `scope` của `delegates` nó nhận (đây là phần kiểm «giao diện» của I1).
- **X7**: hai atom có link đã duyệt nhưng định nghĩa nguồn khác nhau trên phần đã mã hóa (cần dữ liệu định nghĩa; làm sau cùng).
- Báo riêng, không vào kết luận nhất quán: **chế tài lệch** (bản đồ chế tài, corpus-level2 mục 6, gồm hai ca «chồng chế tài»),
  **khoảng trống thời gian**.

### 7. Validator và cửa vào

- `validateL2` chạy **trước** mọi tìm kiếm, như `analyze` ở Level 1: ngày hợp lệ, khoảng không rỗng, mọi `ClauseRef` của quan hệ trỏ
  tới văn bản có trong kho, mọi `DocNorm` có văn bản, `rank` có mặt, không chu trình `amends`, quan hệ `details` trỏ tới `delegates` có
  thật, link atom trỏ tới atom có thật. Một lỗi là phát hiện và làm kết quả «không biết», không bao giờ bị bỏ qua.
- Cửa vào duy nhất `analyzeL2Report (corpus) (W)`; mọi thứ dưới nó trong `LexProof.Internal`, thêm vào `#audit_encapsulation`.
- Bản in tách khỏi Level 1, ghi: cửa sổ `W`, trạng thái duyệt của từng nhóm dữ liệu (văn bản, quan hệ, link, nhãn), «ỨNG VIÊN» cho
  tới khi L2-a/b/c có trong `#audit_axioms`, và danh sách điều kiện thủ tục chưa kiểm.

### 8. Thứ tự làm (mỗi bước có `lake build` xanh và ca thử riêng)

| Bước | Nội dung | Ca thử đầu tiên |
|---|---|---|
| S1 | `Doc`, `Interval`, `Date.valid`, `unitInForce`, `breakpoints`, `sliceAt`; chứng minh **L2-a** | C24 trên D1 + D3: kết quả đổi tại 01/7/2026 và tại 01/3/2027 (I2) |
| S2 | `delegates`/`details`, `AtomLink`, X5, X6 trên D1 + D2 (I1) | 5 atom mở của `Law44` được D2 Điều 5, 6 điền |
| S3 | `resolve` với M1, M2, M4a, M4b; chứng minh **L2-b**, **L2-c** | C24 với D11: «D3 thắng có điều kiện»; bỏ D11 khỏi kho → X4 |
| S4 | bản đồ chế tài (báo riêng) | hai ca chồng chế tài của corpus-level2 mục 6 |

## Hệ quả

- Không đổi `Norm`, `Cond`, `Atoms`, hay định lý Level 1 nào. `SourceId.docType`/`effective` (ADR-0007) không được dùng để quyết
  hiệu lực; nguồn duy nhất là `Doc.inForce` và quan hệ.
- Trust base Level 2 thêm: `rank`, nhãn `DomainTag`, `AtomLink`, bảng `DescribedTarget`, và quy ước «đến hết ngày D». Ghi vào
  `traceability.md` khi có mã.
- ADR-0035 mục 2 (M4) và mục 4 (ví dụ X4) được làm mịn thành M4a/M4b ở đây; ADR-0035 không sửa chữ. Nếu ADR này được chấp nhận, thêm
  một dòng «làm mịn bởi ADR-0036» vào chỉ mục.
- Cần câu trả lời của chuyên gia trước S3: Q11 (phạm vi M4), Q14 (thứ bậc), Q15 (phạm vi được trao quyền). S1, S2 làm được trước.
- Thêm thư mục dữ liệu Level 2 (ví dụ `data/level2/` cho văn bản, quan hệ, link, nhãn) là **thay đổi cấu trúc thư mục**: hỏi người
  phụ trách trước khi tạo.
- Chưa giải quyết: lex specialis không có trong D0 Điều 58 nên không là quy tắc; nếu chuyên gia cho là cần, thêm bằng ADR riêng.

## Tiến độ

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
