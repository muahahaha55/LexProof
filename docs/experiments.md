# Thí nghiệm

Kết quả sinh tự động của thí nghiệm đột biến Level 1 nằm ở `eval/mutation/` (`results.md`, `posthoc-*.md`).

Mục lục:

- [LexProof — Mô hình "tình huống là phép gán trị cho các atom có tên"](#situation-model)
- [Thí nghiệm chi phí kernel: V-lite có chịu được không?](#situation-model-experiment)
- [Phân tích quy mô cho lát cắt 1 — Luật 44/2019/QH14](#scaling-analysis)
- [Thí nghiệm đột biến trên bản nháp mã hóa nhóm «bán / cung cấp / khuyến mại rượu, bia»](#mutation-experiment)
- [Thí nghiệm đột biến cho phần Level 2 (S1–S3)](#mutation-level2)
- [Kết quả thí nghiệm đột biến Level 2](#mutation-level2-results)
- [Bộ «mâu thuẫn đã biết»: kiểm LexProof bằng lỗi người khác đã chỉ ra](#known-defects)

<a id="situation-model"></a>

## LexProof — Mô hình "tình huống là phép gán trị cho các atom có tên"

> **Cập nhật 2026-10-30 — số đo quy mô.** Các số kiểu "2^12 ≈ 1 s … 2^16 ≈ 50 s" trong tài liệu này đến từ phép đo **đại diện** (`(List.range N).all`), thấp hơn chi phí thật khoảng 5–8 lần. Chi phí đo bằng `analyze` thật là **2,3 đến 3,5 ms mỗi điểm** (N8 trong [requirements.md](requirements.md), [experiments.md#situation-model-experiment](experiments.md#situation-model-experiment)). Phần còn lại của tài liệu giữ nguyên.

> **Trạng thái**: phân tích trên giấy, **không có dòng Lean nào được chạy hay viết**
> cho tài liệu này. Mọi số dòng là ước lượng và mang nhãn **chưa kiểm**.
> Số đo về quy mô lấy từ [experiments.md#scaling-analysis](experiments.md#scaling-analysis) (mô hình
> Python, lưu ở `eval/scaling/`), số đo về chứng minh lấy từ thí nghiệm A1
> (`LexProof/Verify/Projection.lean`).
>
> Tài liệu **không trả lời** G1, G4, G7, G12 của [slice1-notes.md](slice1-notes.md).
> Chỗ nào kết quả phụ thuộc vào chúng, tôi nêu cả hai phía hoặc nói rõ là không phụ
> thuộc.

### 0. Câu hỏi và ba lựa chọn

**Câu hỏi.** Nếu một *tình huống* **là**, theo định nghĩa, một phép gán trị cho các
atom có tên (mỗi atom là Bool hoặc enum nhỏ); atom là **dữ liệu** (tên + miền giá
trị) chứ không phải hàm Lean từ `S` ra `Bool`; ràng buộc toàn vẹn (IC) là các cây
`Cond` trên cùng các atom đó; và miền hữu hạn là **tích** của các miền atom — thì
được gì, mất gì, so với giữ nguyên thiết kế hiện tại (`S` mờ, atom là hàm) rồi làm
tiếp A2–A9 của scaling-analysis?

Để so sánh công bằng tôi tách ba lựa chọn:

| Ký hiệu | Nội dung | Đụng vào mã hiện có |
|---|---|---|
| **C** | Giữ `S` mờ và atom là hàm. Làm tiếp (a) chiếu theo cặp + (b) IC là cây | Có: `Conflict.lean` (A5–A8), thêm IC |
| **V-lite** | **Thêm** một lớp "bảng atom → `Atoms`" ở file mới. API hiện tại (`Atoms S P`, `Finite`, mọi định lý) **giữ nguyên**; bảng chỉ là một cách *sinh ra* `Atoms` | Không (chỉ thêm file mới) |
| **V-full** | Thay hẳn: `Atoms` là bảng dữ liệu, `S`/`P` biến khỏi chữ ký, mọi định lý phát biểu trên phép gán | Có: gần như mọi file `.lean` |

Hai biến thể con của V về cách biểu diễn enum (ảnh hưởng đến hầu hết con số bên dưới):

- **V-enum**: thêm vào `Cond` một nút "atom `i` nhận giá trị `v`". Enum là atom hạng
  nhất; "đúng một trong k" là hệ quả của cấu trúc.
- **V-Bool**: chỉ giữ atom Bool, enum biểu diễn bằng k Bool + một IC "đúng một".
  Không đổi `Cond`, nhưng tốn bit (S02 tốn 3 bit thay vì 1,58; S07 tốn 4 thay vì 2; đo ở
  scaling-analysis 1.7 cho trường hợp ngưỡng độ cồn là Bool rời: thêm 3–4 cặp báo động
  giả nếu bỏ IC).

Từ đây "V" nói chung cho V-lite và V-full, và nói rõ khi chúng khác nhau.

### 1. V đơn giản hóa điều gì

#### 1.1 Nâng phản ví dụ đã chiếu thành điểm thật (realisability)

*Phản ví dụ đã chiếu* là một phép gán **một phần** `v` trên tập atom `F` mà hai norm
của cặp đọc, làm cả hai cùng áp dụng. Nó mới là **ứng viên**
(xem phần "(S) không cho ta điều gì" trong `Projection.lean`). Để thành xung đột
thật cần một điểm đầy đủ `(π, s)` **thỏa `valid`** mà `Conflict` đúng tại đó.

| | C (S mờ) | V (bảng atom) |
|---|---|---|
| Dựng `s` từ giá trị atom | Không có cách tổng quát. Chỉ làm được nếu `S` là tích các trường độc lập — **một quy ước** mỗi module `Laws` tự giữ, kernel không kiểm | Là **định lý chứng minh một lần**: mọi phép gán hợp lệ trên các atom là một tình huống. Không còn quy ước |
| Phần còn lại sau khi có `v` | Tìm hoàn tất trên hộp đen `valid`: trường hợp xấu quét `S × P` (scaling-analysis 2.4, mục 3) | **Thỏa mãn được các IC** (SAT trên cây `Cond`) |
| Trên những atom nào | Không xác định được — không biết `valid` đọc atom nào | Chỉ trên **thành phần liên thông của IC** chạm vào `F`: các IC có atom chung với `F`, rồi các IC có atom chung với những IC đó, v.v. Trừ đi chính `F`. Atom ngoài thành phần này **tự do** (đặt giá trị mặc định) |
| Kernel kiểm gì | Một điểm: `valid` đúng và `Conflict` đúng | Giống hệt (không đổi) — phần tìm hoàn tất vẫn **không tin cậy**, hợp với ADR-0020 |

**Con số** (mô hình Python, ma trận tám biến thể, cột "khi giữ IC"): với bốn IC của
tôi (IC1–IC4), khi tính cả thành phần IC thì ở G1 a **mọi** cặp vẫn ≤ 12 bit; ở G1 b
có 3 (mịn) đến 6 (thô) cặp rơi vào khoảng 12–14 bit; không cặp nào vượt 14 bit.
Nghĩa là bước hoàn tất chỉ duyệt thêm vài bit cho mỗi cặp. ICX (giả định của tôi)
đọc S23–S26, bốn fact phương tiện quảng cáo.

**Hai điều V *không* làm được ở đây**, để khỏi hiểu lầm:

1. Chiều **loại ứng viên** bằng IC ("ứng viên này không có hoàn tất hợp lệ nên không
   phải xung đột") cần một định lý riêng: nếu không có hoàn tất nào trong thành phần
   thì không có điểm hợp lệ nào khớp `v` trên `F`. Định lý này **dùng lại**
   `Cond.evalE_congr` (đã chứng minh): IC là `Cond` nên tính cục bộ có sẵn. Với
   `valid` mờ không có định lý tương đương (scaling-analysis 2.4, mục 2). Nhưng nó
   vẫn là *việc phải chứng minh* (mảnh "A5/A6" trong C, "T4/T5" bên dưới).
2. V **không** làm SAT rẻ hơn về bản chất; nó chỉ làm cho SAT *có chỗ nói được* (có
   atom, có miền). Ở lát cắt này các thành phần nhỏ nên không thành vấn đề.

#### 1.2 `card S`, `Scope` và D23

| Mục hiện tại | Vấn đề (scaling-analysis 1.6) | Với V |
|---|---|---|
| `Finite.card S` (= độ dài `enum`) | Cần dựng danh sách `enum`; S chung có 2^33,6 điểm — không dựng được | **Tích các kích thước miền**, tính bằng nhân; chứng minh `card = tích` một lần, không liệt kê. Làm được cho S chung hay cho từng module (G12 cả hai phía) |
| `Scope.situations`, `params` | Dùng `Finite.card` | Là cùng phép nhân. **Số không đổi** so với đếm tay trong slice1-notes B3 (2^33,6 × 2^13) |
| `Scope.validTotal` | Độ dài `validPoints` (toàn tích) | Tích hai số trên |
| `Scope.validExcluded`, `validExcludedOf` | Quét toàn miền để đếm | **Vẫn là vấn đề.** V cho phép đếm *không liệt kê* bằng cách tách IC thành thành phần liên thông và nhân số mô hình từng thành phần (mảnh B5 của scaling-analysis, 200–350 dòng thô, tùy chọn) — chỉ khả thi vì IC là cây có danh sách atom. Hoặc thay con số bằng **danh sách IC** (người đọc thấy ràng buộc thay vì một số) — đó là đổi nội dung `Scope`, một quyết định của bạn |
| `excludedPoints` (liệt kê điểm bị loại, có `cap`) | Quét toàn miền | Đổi ý nghĩa: "IC nào bị vi phạm bởi điểm nào" thay vì "những điểm nào" — lấy mẫu theo từng IC |
| `coApplyPoint?` (D23, dùng trong `resolutionOf?`) | Quét toàn miền để tìm điểm hợp lệ mà cả hai norm áp dụng | Viết lại thành: tìm phép gán trên `F` (chiếu), rồi hoàn tất theo 1.1. Giữ được hình dạng của `resolutionOf?_spec` / `resolution_has_witness` (vẫn là "tồn tại điểm hợp lệ mà cả hai áp dụng") |

**Giới hạn thật thà**: V *không* loại bỏ nhu cầu viết lại `scopeOf`, `coApplyPoint?`,
`Audit.resolutions` (đó là mảnh A7 của C, 120–200 dòng thô). V chỉ làm cho việc viết
lại đó có nền: con số `card` và việc dựng điểm là có thể chứng minh chứ không phải
quy ước.

#### 1.3 Trust base

| Mục | Hiện tại (`requirements.md#traceability` §3) | Với V |
|---|---|---|
| Hàm đọc atom `S → Bool` (hàm Lean tùy ý) | Được tin: "atom 5 đọc đúng trường nào" — kernel không kiểm | **Rời khỏi trust base.** Bộ đọc là phép tra bảng sinh ra từ dữ liệu; ý nghĩa còn lại là **nhãn** (tên atom, tên giá trị) |
| `Atoms.valid` (hàm Bool tùy ý) | Được tin; "quá mạnh che xung đột thật" (ADR-0021) | **Vẫn trong trust base, nhưng thu hẹp**: một danh sách cây `Cond` in được, có kiểm chỉ số/miền. Quá mạnh vẫn che xung đột — chỉ khác là nhìn thấy, và báo cáo có thể nói IC nào loại ứng viên nào |
| "`S` là tích các trường độc lập" | Quy ước ngầm (cần cho A5) | **Định lý** (miền = tích theo định nghĩa) |
| `Finite S` viết tay cho từng `Laws` | `complete` được chứng minh nên **không** trong trust base, nhưng tốn công (N9) | Instance sinh một lần cho mọi bảng |
| Đáp ứng nghĩa của **nhãn** | Tên atom cũng chỉ là chuỗi | **Vào trust base theo nghĩa review**: nhãn và biên dải (5,5 / 15, 18 tuổi, 18–21 giờ) là *toàn bộ* ý nghĩa của atom. Hiện tại biên dải còn nằm trong mã bộ đọc, có thể đọc; với V chỉ còn là chuỗi + chỉ số |
| Ngữ nghĩa nút "atom = giá trị" (chỉ V-enum) | — | Vào cạnh `Cond.eval` trong bảng trust base |
| Cách `Atoms` được **nạp** | Là mã Lean được biên dịch | Nếu bảng là một `def` Lean do pipeline *sinh ra* thì giữ nguyên (kernel thấy được). Nếu là JSON đọc lúc chạy thì cần một bộ phân tích cú pháp — **bộ đó vào trust base**. Tôi khuyến nghị bảng là mã sinh ra, nhưng đó là quyết định chưa chốt |

Tóm lại: **bề mặt tin cậy đổi hình dạng hơn là nhỏ đi**. Mã tùy ý (bộ đọc, `valid`)
nhường chỗ cho dữ liệu in được (bảng, IC). Điều đó có lợi cho người duyệt, nhưng
cái cần duyệt (biên dải, tính đủ của IC) **không giảm**.

#### 1.4 In ra và dịch ngược (FR5, ADR-0019)

Lợi ích có thật nhưng **nhỏ hơn tôi tưởng lúc đầu**, vì `Atoms.sit` hiện đã mang
tên (một cặp tên–hàm), nên một renderer cho `Cond` đã có thể in tên atom.

| | Hiện tại | V |
|---|---|---|
| Tên atom trong `Cond` | Có (qua `Atoms.sit`/`param`) | Có |
| Giá trị của enum | Không có nhãn: mỗi dải là một bộ đọc Bool riêng | **Có nhãn giá trị** ("dưới 5,5", "từ 15 trở lên"); renderer viết "dải độ cồn là từ 15 trở lên" thay vì "S02a" |
| Phản ví dụ | `Counterexample S P` in được nếu `S` có `Repr` (tên trường Lean, không phải nhãn tiếng Việt) | In theo bảng: danh sách (nhãn atom = nhãn giá trị), cả phản ví dụ **một phần** đã chiếu |
| Danh sách ràng buộc | Không in được (`valid` là hàm) | In được từng IC — cần (b) dù chọn C hay V |
| Renderer tất định viết trong Lean (phương án A của ADR-0019) | Khả thi nhưng lần lượt cho từng kiểu `S` | Một renderer cho mọi bảng |

V không giải quyết điều ADR-0019 coi là rủi ro chính (lỗi tương quan giữa dịch xuôi
và dịch ngược); chỉ làm renderer tất định dễ viết hơn.

#### 1.5 Việc soạn một module `Laws`

Hiện tại mỗi văn bản cần: một `structure S`, một `structure P`, hai instance
`Finite` (viết tay, `complete` chứng minh bằng `cases … <;> decide`, ADR-0009,
`Smoke.lean`), một bảng atom đọc hàm. Với 32 fact và 13 tham số của lát cắt này
(slice1-notes B1, B2) đó là hai structure lớn và một instance tích lồng nhau. Với V
người/pipeline chỉ phải sinh **bảng** (S01–S32, P01–P13: đúng các bảng B1/B2 đã có
trong slice1-notes, gồm tên, kiểu, giá trị) và danh sách IC. Đây là lợi ích thực tế
nhất của V ngoài chứng minh — nhưng nó là lợi ích về **công sức soạn và về ranh giới
pipeline**, không phải về tính đúng.

### 2. V phá vỡ điều gì

Quy ước ở đây: **thô** = ước lượng tôi sẽ đưa trước thí nghiệm A1; **×2,5** = thô nhân
hệ số hiệu chỉnh từ A1. Mọi con số **chưa kiểm**.

**Về hệ số hiệu chỉnh — cần nói rõ giới hạn.** A1 ước lượng 100–120 dòng và
`Projection.lean` cần khoảng 270 dòng chứng minh (419 dòng cả file, khoảng 367 dòng
không tính dòng trống/chú thích), nên ×2,5. Nhưng file đó **không chỉ chứa A1**: nó
còn chứa A2 (phép gán, `evalE`), A3 (liệt kê đầy đủ) và phần lõi của A4 (bộ kiểm
theo cặp và định lý (S)). Cộng ước lượng thô A1–A4 được 330–460, và 270/395 ≈ **0,7**.
Hai cách quy kết cho hệ số khác nhau 3,5 lần. Tôi dùng ×2,5 làm cận **bi quan** theo
đúng yêu cầu và ghi cận lạc quan ×0,7 ở mục 2.4. Chỉ có **một** điểm dữ liệu,
và nó lẫn; đừng coi hệ số này là đã hiệu chỉnh.

#### 2.1 Định nghĩa và định lý Lean phải đổi (V-full)

Số lần xuất hiện lấy bằng `grep` trên mã hiện tại (không đếm lỗi suy luận):
`Atoms` 47 lần ở `Conflict.lean`, 11 ở `Norm.lean`, 11 ở `Validate.lean`;
`Finite` 56 lần ở `Conflict.lean`; `valid` 50 lần ở `Conflict.lean`.

| File | Mục phải đổi | Thô | ×2,5 |
|---|---|---|---|
| `Core/Norm.lean` (300 dòng) | `Atoms` (bỏ `sit`/`param` hàm và `valid`; thêm bảng + danh sách IC); `Cond` (V-enum: thêm nút giá trị); `Cond.eval`, `evalAny`, `paramIdxs`, `wf`; `eval_isSome_of_wf`, `evalAny_isSome_of_wf`; `Norm.applies`, `Norm.wf`, `applies_isSome_of_wf`; thêm kiểm "giá trị nằm trong miền" | 80–140 | 200–350 |
| `Core/Finite.lean` (43) | Giữ nguyên các instance. Thêm instance cho phép gán ở **file mới** | 0 (+80–140 ở dòng sau) | — |
| File mới: bảng, phép gán, `Finite`, `card = tích`, bộ đọc, nâng phép gán một phần, IC → `valid` | T1–T5 bên dưới | 230–410 | 575–1 025 |
| `Verify/Validate.lean` (612) | Chữ ký `Atoms S P` → `Atoms` (11 chỗ); `unevaluableIds`, `malformedFindings`; hạng mục phát hiện mới (giá trị ngoài miền, IC sai chỉ số, tên atom trùng); `wf_of_validate_nil` và các định lý đi qua `Atoms` | 40–90 | 100–225 |
| `Verify/Conflict.lean` (780) | Phần **chung với C** (viết lại `cands`, `mem_cands`, `mem_of_mem_cands`, `validPoints`, `validExcludedOf`, `excludedPoints`, `scopeOf`, `coApplyPoint?`, `resolutionOf?`, `check`, `Counterexample`/`Scope`/`Audit`/`Result`, và 13 định lý: `witness_spec`, `conflict_label_spec`, `conditionalConflict_label_spec`, `conflict_of_witness`, `not_conflict_of_consistentOn`, `scopeOf_spec`, `analyze_scope`, `check_scope`, `conflict_all_params`, `conditionalConflict_split`, `resolutionOf?_spec`, `resolution_has_witness`, `applies_isSome_of_validate_nil`) đã nằm trong A5–A8 của C. **Phần thêm riêng của V-full**: bỏ tham số kiểu `S`, `P` khỏi mọi chữ ký và phát biểu | 100–200 (thêm) | 250–500 |
| `Verify/Smoke.lean` (139) | `Sit`, `Params`, hai instance `Finite`, `atoms` → bảng; các định lý `smoke_*` giữ phát biểu, đổi chứng minh | 40–80 | 100–200 |
| `Verify/Tests.lean` (406) | `atomsRestricted` (`valid := fun _ s => !s.overdue`) → một IC; các định lý đụng `Sit`/`Params`/`atoms` (`valid_excludes_the_conflict`, `restriction_is_counted`, `no_restriction_counted`, `conditional_conflict_*`, `smoke_pair_always_evaluates`, …). Các thử nghiệm đồ thị chu trình không phụ thuộc `Atoms` | 40–100 | 100–250 |
| `Verify/Projection.lean` (419) | `Atoms.sitVal`/`parVal` thành tra bảng; `evalE_congr` và họ hàng giữ nguyên (chúng đã trừu tượng hóa môi trường); (S) nhẹ đi vì không cần `Norm.wf`-trong-khoảng riêng | 60–120 | 150–300 |
| `Cert/Audit.lean` | Chỉ thêm `import` cho file mới (bắt buộc vì `ci/audit-coverage.sh`) | ~3 | — |

**Tổng V-full** (chưa kiểm): thô **≈ 590–1 140** dòng, ×2,5 **≈ 1 475–2 850**. Đây là
phần *cộng thêm* trên A5–A8 của C, không phải thay thế chúng (xem 2.4).

Lưu ý cho lựa chọn **V-Bool**: tiết kiệm được dòng thêm nút `Cond` (khoảng 60–100
dòng thô, vì thêm một ca vào mỗi chứng minh quy nạp trên `Cond`: `eval_isSome_of_wf`,
`evalE_congr`, `sitIdxs_lt_of_wf`, …) nhưng phải thêm IC "đúng một" cho mọi nhóm
enum và chịu thêm bit.

#### 2.2 Định lý đang có và được/không được giữ

- **Giữ nguyên nếu chọn V-lite**: tất cả. `check`, `analyze`, `Result`, `Scope`,
  `Atoms S P`, 13 định lý trên, các định lý của validator (`cycle_of_validate_finding`,
  `cycle_finding_of_reaches`, `no_priority_cycle_of_*`, `nodup_ids_of_validate_nil`,
  `succsOf_eq_overrideIds_of_validate_nil`), (L) và (S) của `Projection.lean`.
- **Đổi phát biểu (V-full)**: mọi định lý trên đều có `{A : Atoms S P}` hoặc
  `[Finite S] [Finite P]` trong chữ ký; sau V-full chúng nói về phép gán hợp lệ chứ
  không về `s : S`. Nội dung không đổi, phát biểu và chứng minh phải sửa.
- **Mất (V-full)**: không định lý nào bị bỏ, nhưng các định lý (b) và (d) bị
  **viết lại** cùng với A4–A7 dù chọn C hay V; V không thêm, không bớt phần này.

#### 2.3 Tài liệu phải đổi

| Trang | Mục | Đổi gì |
|---|---|---|
| `docs/design.md#design-core` | §2.2 (`Atoms`, `valid`), §3 (validator), §4 (Conflict/Scope/Result), §5 (Smoke/Tests), §7 (số khai báo audit), §9 (Projection) | Viết lại theo mã; **thô 150–300 dòng văn bản** (chưa kiểm) |
| `docs/requirements.md#traceability` | Bảng trust base (hàng `Atoms.valid`, thêm/bớt hàng bộ đọc và nhãn); bảng G1.x (tên định lý đổi); số khai báo audit | 40–80 dòng văn bản (chưa kiểm) |
| `docs/design.md#architecture` | Tầng `Laws`: một module `Laws` là bảng + IC + norm, không còn `structure S`; ranh giới tin cậy với pipeline (bảng do LLM sinh phải được duyệt, như norm) | 20–60 |
| `docs/requirements.md` | FR5 (dịch ngược), FR6 (khái niệm mở là atom loại tham số), N8 (ngân sách), N9 (không còn instance viết tay) | 10–30 |
| `docs/conventions.md` | Checklist duyệt `valid` → duyệt **bảng** và **IC**; cách viết module `Laws` | 20–40 |
| `docs/experiments.md#scaling-analysis` | Phần 2.1 (bảng A1–A9) và 2.4 (nếu `valid` mờ) lỗi thời một phần; 4.2 thí nghiệm 1 đã làm | 20–50 |
| `docs/slice1-notes.md` | Mục B1/B2 trùng khớp với bảng atom nên **không đổi**; mục B3 (cỡ miền) đổi cách tính `card` | 5–15 |
| ADR | **0006** (S do người gọi cung cấp dưới dạng structure → bị thay thế một phần); **0009** (nhược điểm "phải viết tay instance" biến mất; nội dung `Finite` giữ nguyên); **0003** (P là Bool: V ép "một khái niệm mở một atom" bằng dữ liệu); **0021** (`valid` hàm → IC cây; "đo bao nhiêu điểm bị loại" đổi); **0018**, **0020**; cần **ADR mới** cho mô hình V | mỗi cái 10–40 dòng |

#### 2.4 So sánh tổng chi phí

Cột "C" lấy phần còn lại của A-series. Phần A1–A4 đã nằm trong `Projection.lean`.

| | Mảnh | Thô | ×2,5 |
|---|---|---|---|
| **C** | A5 nâng nhân chứng 70–100 · A6 20–50 · A7 120–200 · A8 120–180 · A9 50–80 · B1–B4 (IC cây) 90–170 | **470–780** | 1 175–1 950 |
| **V-lite** (chỉ thêm) | T1 bảng + miền 30–50 · T2 bộ đọc 40–70 · T3 `Finite` + `card = tích` 80–140 · T4 nâng phép gán một phần 50–90 · T5 IC → `valid` 30–60 · T6 Smoke theo bảng + so sánh `analyze` 40–80 | **270–490** | 675–1 225 |
| **V đầy đủ để dùng được** = V-lite + A6–A9 trên bảng + nút enum | 270–490 + (20–50 + 120–200 + 120–180 + 50–80) + 60–100 | **≈ 640–1 100** | 1 600–2 750 |
| **V-full** (thay hẳn, kể cả chỉnh sửa chữ ký) | A6–A9 (310–510) + toàn bộ bảng 2.1 (590–1 140; đã gồm T1–T5 và nút enum) | **≈ 900–1 650** | 2 250–4 125 |

Nếu thay ×2,5 bằng ×0,7 (cận lạc quan): C ≈ 330–550, V đầy đủ ≈ 450–770.

**Kết luận về chi phí**: V tốn **nhiều dòng hơn C** (khoảng +35–40% ở cùng hệ số), và
V-full tốn nhiều hơn nhiều. Chênh lệch này nằm trong biên sai số của chính ước lượng
(hệ số 0,7 so với 2,5). Cho nên dòng mã **không** là lý do chọn V; lý do chọn V nếu có
phải là các mục 1.1, 1.3, 1.5.

### 3. V không diễn đạt được gì mà thiết kế hiện tại làm được

Thiết kế hiện tại cho phép `S` là *bất kỳ* kiểu Lean hữu hạn nào, và bộ đọc/`valid`
là *bất kỳ* hàm Lean nào. Ví dụ từ các điều đã đọc:

| Hiện tượng | Ví dụ trong lát cắt | Hiện tại | V |
|---|---|---|---|
| **Ngưỡng số so với hằng** | độ cồn ≥ 15 (5.7, 5.9), từ 5,5 đến dưới 15 (13), dưới 5,5 (12.t); tuổi < 18 (5.2, 5.3, 5.4, 12.2.b, 10.3, 19.3) | Có thể là một trường số có biên (ví dụ độ cồn 0–40 bước 0,5) và các bộ đọc "≥ 5,5", "≥ 15": **không thể** chia dải sai vì mọi bộ đọc cùng đọc một số | Phải **chia dải tay** thành enum (S02: 3 dải) hoặc Bool. Lát cắt này mỗi đại lượng chỉ có hằng cố định, nên **không mất gì thật**; nhưng nếu thêm ngưỡng mới (ví dụ ở Điều 11 "dưới 15 độ" hay Điều 36 chuyển tiếp) phải chia lại dải và viết lại mọi điều kiện đọc S02 |
| **Biên dải đúng/sai** | "từ 15 độ trở lên" (≥) so với "dưới 5,5" (<) | Nằm trong mã bộ đọc, đọc được và kiểm được bằng toán | Chỉ là **nhãn** của giá trị enum; không có gì ngăn gắn nhãn sai biên |
| **Quan hệ giữa hai đại lượng số** | "tuổi người uống" và "tuổi người nhận" cùng một người? (5.2 so với 5.3) | Có thể khai hai trường cùng kiểu và `valid` ràng buộc `==` | Chỉ qua IC mệnh đề giữa hai atom Bool; **không có so sánh số**. Cần một nút `Cond` mới nếu muốn |
| **Giờ trong ngày** | "khung 18–21 giờ" (12.3.c, S30), "giờ làm việc/học tập" (5.5, S07), "ngay trước/sau chương trình" (S29) | Một trường giờ 0–23 với các bộ đọc cho từng khung; quan hệ giữa các khung (một giờ nằm trong cả hai khung) tự nhiên có | Mỗi khung là một atom riêng hoặc một enum dải; quan hệ giữa các khung **không tự có**, chỉ có nếu người mã hóa viết IC. Trong luật này "giờ làm việc" không có biên cố định, nên **không mất gì thật** |
| **Đếm / số lượng** | không có trong lát cắt (ví dụ "nhiều hơn k" ở luật khác) | `valid` đếm được | Ràng buộc đếm trên n atom trong cây `Cond` có kích thước **mũ** (hoặc cần nút mới) |
| **Atom suy diễn** | "chưa đủ 18 tuổi" suy từ tuổi; "rượu có độ cồn ≥ 15" suy từ loại đồ uống và độ cồn | Bộ đọc là hàm của nhiều trường | Phải **khai báo như atom** và thêm IC "tương đương" nối với atom gốc, hoặc gộp thành một enum |
| **Thời gian và chủ thể phân cấp** | thời hạn, ngày hiệu lực (Điều 36), "người điều khiển phương tiện" | Hoãn (ADR-0006), nhưng *có thể* mã hóa bằng trường số có biên | Giống nhau: enum hoặc Bool, không có suy luận |
| **Kiểu có sẵn** | tái dùng `Sit`/`Params` của Smoke, `deriving Repr, DecidableEq` | Có | Không có |

**Cái V thật sự mất**: (1) **tính toán tùy ý** trong bộ đọc và `valid`;
(2) **số có miền lớn** biểu diễn gọn (V muốn miền nhỏ; một trường 81 giá trị là một
atom 81 giá trị, và so sánh "≥" thành tuyển 40 nút nếu không có nút thứ tự);
(3) **tái dùng kiểu Lean**. Nếu chọn thêm nút thứ tự "atom ≥ k" cho atom có thứ tự,
(1)–(2) giảm nhiều với chi phí một nút `Cond` nữa (cùng loại sửa như nút enum:
khoảng +60–100 dòng thô cho mỗi nút, **chưa kiểm**).

**Cái V *không* mất trong lát cắt này**: mọi ngưỡng ở Điều 5, 10, 12, 13, 19 là so
sánh một đại lượng với một hằng, đã được chia dải trong từ vựng đề xuất (S02, S07 là
enum; các ngưỡng tuổi và giờ là Bool). Nói cách khác: *từ vựng slice1-notes B1 đã
chính là bảng atom*.

Hai điều **mà cả hai thiết kế đều không làm được**: miền vô hạn/không chặn (số tiền,
thời hạn tùy ý) và suy luận giữa hai văn bản (Level 2).

### 4. Bước đầu nhỏ nhất (giữ `lake build` xanh và các định lý đã chứng minh)

**Bước V0 — chỉ thêm, không sửa gì có sẵn.** Một file Lean mới, cùng một dòng
`import` trong `LexProof.lean` và một dòng `import` trong `Cert/Audit.lean` (bắt
buộc bởi `ci/audit-coverage.sh`). Nội dung (nói bằng lời, không phải mã):

1. Bảng atom: danh sách (tên, miền) với miền Bool hoặc enum có nhãn; một phép gán là
   danh sách giá trị, hợp lệ khi đúng độ dài và mỗi giá trị nằm trong miền.
2. Từ bảng sinh ra một giá trị `Atoms` có cùng chữ ký hiện tại, với kiểu tình huống
   là phép gán hợp lệ. Bộ đọc là tra bảng. `valid` là "mọi IC đúng", với IC là
   danh sách `Cond` (dùng lại `Cond` hiện có, **chưa** thêm nút enum: dùng V-Bool và
   một IC "đúng một" để bước này không sửa `Core/Norm.lean`).
3. Các chứng minh T3–T5: miền là *đầy đủ* (instance `Finite`), kích thước **bằng tích**
   mà không liệt kê, mọi phép gán một phần trên danh sách chỉ số mở rộng được thành
   một phép gán hợp lệ khớp (bổ đề nâng), và `valid` đúng khi mọi IC đúng.
4. T6: dựng lại ví dụ Smoke (`Sit`, `Params`) bằng bảng và chứng minh bằng `decide`
   rằng `analyze` cho **cùng kết quả** (cùng `Result`) với bản viết tay — một kiểm
   tra vi sai không chạm vào Smoke hiện có.

**Quy tắc dừng** (đặt trước khi làm):

- Hết thời hạn một phiên làm việc, **hoặc** vượt khoảng **400 dòng** (≈ ×2,5 thô
  của 160, cận bi quan cho T3–T5) mà bổ đề `card = tích` hoặc bổ đề nâng chưa
  chứng minh xong → **hoàn nguyên** file và hai dòng `import`, build vẫn xanh, báo
  cáo cái gì chặn.
- Nếu T6 đòi sửa *bất kỳ* định nghĩa hay định lý có sẵn → dừng và báo (V-lite mất
  tính "chỉ thêm", nghĩa là chọn V-full ngầm).
- Không `sorry`, `native_decide`, `bv_decide`, axiom mới; kiểm bằng `#print axioms`
  và audit tự động (số khai báo phải tăng).

### 5. Khuyến nghị

**Khuyến nghị**: dùng **V-lite làm nền cho phép chiếu theo cặp**, theo đúng thứ tự
V0 → thí nghiệm chi phí (bên dưới) → quyết định có thay hẳn không. **Không** làm
A5 trên `S` mờ như đã phác thảo.

**Lý do chính**: A5 (nâng nhân chứng) và A7 (`Scope`, D23) là hai mảnh tôi tin ít
nhất trong C, và cả hai đều bị chặn bởi cùng một thứ: không dựng được điểm từ giá
trị atom và không đếm được miền nếu không có cấu trúc tích. Trong C cấu trúc tích là
một **quy ước** mỗi module `Laws` tự giữ; trong V nó là **định lý chứng minh một
lần**. Phần còn lại (trust base đổi hình dạng, FR5 nhẹ hơn, soạn `Laws` rẻ hơn) là
lợi ích phụ.

**Vì sao không chọn V-full ngay**: tốn nhiều dòng nhất (mục 2.4), đụng gần như mọi
file, phụ thuộc vào một điều chưa đo (rủi ro 1 bên dưới), và không có lợi ích nào mà
V-lite chưa cho được trước khi phải chọn.

**Độ tin cậy** (cảm nhận chủ quan, không phải xác suất hiệu chỉnh):

- ~**70%** rằng V0 (T1–T6) làm được trong cận 400 dòng và không phải sửa file có sẵn.
- ~**60%** rằng V-lite là nền đúng (so với C) *nếu* thí nghiệm chi phí đạt.
- ~**35%** rằng ước lượng dòng ở mục 2.4 đúng trong vòng ×1,5 (chỉ có một điểm dữ liệu,
  và nó lẫn — xem mục 2).
- ~**30%** rằng V-full là đích cuối nên chọn; quyết định đó nên chờ kết quả V0.

**Thí nghiệm nhỏ nhất xác nhận hoặc bác bỏ** (làm sau V0, dùng chính file V0):

1. Mã hóa cặp lớn nhất — **12.3.c × 13.2** (10,58 bit, 1 536 điểm) — hai lần: một lần
   như hiện tại (structure + bộ đọc là hàm) và một lần bằng bảng của V0. Đo thời gian
   `decide` kiểm xung đột trên cả miền của cặp, trong kernel, với cùng vị từ.
   **Dự đoán** (chưa kiểm): bản bảng chậm hơn 3–10 lần vì mỗi lần đọc atom là tra
   danh sách thay vì chiếu trường. **Bác bỏ** V-lite nếu chậm hơn khoảng 10–20 lần:
   khi đó tổng ngân sách ở scaling-analysis (3,8 nghìn đến 54 nghìn điểm) nhân hệ số đó
   sẽ chạm trần đã đo (2^16 ≈ 50 giây cho vị từ rẻ).
2. Đã nằm trong V0: bổ đề `card = tích` và bổ đề nâng. **Bác bỏ** nếu vượt cận dòng.

Hai phép thử chỉ cần file thử bỏ đi ngoài thư viện (như đã làm với negative test).

### 6. Ba rủi ro lớn nhất

1. **Chi phí kernel của bảng tra (chưa đo).** Bộ đọc hiện tại là chiếu trường O(1);
   bảng tra là duyệt danh sách. Nếu hệ số lớn, V mất đúng thứ mà phép chiếu theo cặp
   mua được (ngân sách). Chỉ có thí nghiệm 1 trả lời được.
2. **Phạm vi và sai số ước lượng.** V đầy đủ ≈ 640–1 100 dòng thô (1 600–2 750 ở ×2,5),
   V-full thêm một lượt viết lại chữ ký ở mọi file; hệ số hiệu chỉnh từ A1 lẫn (0,7
   đến 2,5). Có nguy cơ trượt dài và để repo ở trạng thái nửa chừng. V-lite hạn chế
   bằng cách chỉ thêm file.
3. **Mất khả năng diễn đạt và dời niềm tin sang nhãn.** Ngưỡng số thành dải do người
   chia; biên (≥ hay >) và tính đủ của IC chỉ còn là chữ trên bảng, kernel không kiểm.
   Thêm ngưỡng mới ở điều khác nghĩa là chia lại dải. Kernel vẫn đúng trong khi bảng
   có thể sai.

### 7. Điều tôi không xác minh được

- **Không chạy hay viết Lean** cho V. Mọi con số dòng, mọi dự đoán về thời gian kernel
  và mọi khẳng định "chứng minh được gọn" là suy đoán từ cấu trúc mã hiện tại.
- Hệ số hiệu chỉnh ×2,5 / ×0,7: **một điểm dữ liệu**, lẫn nhiều mảnh (xem mục 2).
- Cách biểu diễn phép gán hợp lệ trong Lean **không Mathlib** (danh sách kèm vị từ
  "hợp lệ" hay một kiểu con) ảnh hưởng đến độ dễ của T3: tôi **chưa thử** cả hai.
- Tôi **chưa đọc từng dòng** của `Conflict.lean`; danh sách định lý phải đổi lấy từ
  cấu trúc file và `grep`, có thể thiếu hoặc thừa.
- Số bit của IC và thành phần IC lấy từ mô hình Python với bốn IC **do tôi đề xuất**
  (ICX là giả định, không phải điều văn bản nói); chúng chưa được duyệt.
- Mô hình norm là do tôi đọc và gom tay từ Điều 5, 10, 12, 13, 19; sai cách đọc sẽ
  đổi tập atom mỗi cặp đọc.
- Không kiểm chứng rằng `ci/` hay CI trên GitHub còn xanh sau V0 (chỉ chạy cục bộ).
- Chưa đọc các văn bản của Chính phủ mà luật dẫn chiếu; atom cho các khe ủy quyền
  (P07, P12, P13) chỉ là tham số mở như hiện tại.

### 8. Quyết định cần bạn

(Không gồm G1, G4, G7, G12; V không phụ thuộc chúng về định tính — chúng chỉ đổi số
atom, số norm và số cặp. G12 đổi việc bảng là **một** hay **nhiều**, và V biểu diễn
được cả hai.)

1. **Có cho phép V0** (một file mới, hai dòng `import`, không sửa gì có sẵn) hay muốn
   tiếp tục C (A5–A9 trên `S` mờ)?
2. **Bảng là mã Lean do pipeline sinh ra** (kernel thấy được, khuyến nghị) hay dữ liệu
   đọc lúc chạy (cần bộ phân tích cú pháp trong trust base)?
3. **Enum**: thêm nút "atom = giá trị" vào `Cond` (V-enum, sửa `Core/Norm.lean`), hay
   giữ Bool + IC "đúng một" (V-Bool, chỉ thêm, nhưng tốn bit)? V0 chọn V-Bool để
   không sửa file có sẵn.
4. **Phạm vi số**: lát cắt này chỉ cần so sánh với hằng, đã nằm trong dải. Có muốn
   nút thứ tự "atom ≥ k" ngay từ đầu (chi phí một nút `Cond`) không, hay chờ đến khi
   luật nào đó cần?
5. **`Scope`**: nếu V được chọn, `validExcluded` nên là con số đếm (cần B5, 200–350
   dòng thô) hay danh sách IC thay cho con số?

<a id="situation-model-experiment"></a>

## Thí nghiệm chi phí kernel: V-lite có chịu được không?

**Ngày chốt ba mục dưới đây: 2026-10-30.** Ba mục này (tiêu chí, dự đoán, ngày) được
viết **trước khi viết bất kỳ dòng Lean nào** của thí nghiệm và **không được sửa**
sau đó. Phần "Kết quả" ở cuối được thêm sau; không đụng vào ba mục này.

Bối cảnh: [experiments.md#situation-model](experiments.md#situation-model) §5 và §6 rủi ro 1 — chi phí kernel
của bảng tra (V-lite) so với bộ đọc là chiếu trường (thiết kế hiện tại) **chưa đo**.

### Mục 1 — Tiêu chí (cố định)

- Mã hóa **A** = thiết kế hiện tại (structure tình huống, bộ đọc là chiếu trường).
  Mã hóa **B** = V-lite (bảng atom `(tên, miền)`, tình huống là phép gán tra danh sách,
  mỗi nhóm ngưỡng là các dải có chú thích khoản luật). Hai mã hóa phải phủ **cùng tập
  điểm** và **cùng các norm**.
- Mỗi mã hóa chứng minh "không có xung đột trên toàn miền của cặp" bằng `decide`
  (kernel). Không `native_decide`, không `bv_decide`, không axiom mới.
- **V-lite bị BÁC BỎ** nếu: (i) tổng thời gian kernel dự đoán cho **B** trên cả 75 cặp
  của biến thể mặc định vượt **60 giây**, **hoặc** (ii) thời gian rõ ràng **siêu
  tuyến tính** theo số điểm (so sánh cặp (a) và cặp (b)).
- Ngược lại là **ĐƯỢC ỦNG HỘ**, bất kể tỉ lệ A/B.
- Tỉ lệ A/B vẫn được báo cáo, đặt cạnh dự đoán dưới đây.

### Mục 2 — Dự đoán số (cố định)

- Tỉ lệ chi phí mỗi điểm **B / A ≈ 4** (khoảng tin cậy chủ quan 2 đến 10).
- Thời gian kernel một cặp 1 536 điểm (cặp (a)): A ≈ 1 giây, B ≈ 4 giây.
- Tổng dự đoán cho **B** trên 75 cặp (Σ điểm ≈ 3,83 nghìn, scaling-analysis §1.3):
  **≈ 10 giây** (khoảng 3 đến 40 giây).
- Thời gian tăng gần tuyến tính theo số điểm (không siêu tuyến tính).

### Mục 3 — Ngày

2026-10-30.

---

## Kết quả (thêm sau; ba mục trên không bị sửa)

Mã, spec và số đo thô: [`eval/situation-model/`](../eval/situation-model) (`gen.py` sinh các file
Lean; `time_runs.py` đo; `timings.csv` chứa **mọi** lượt chạy; README ghi cách chạy). Các file Lean là
file thử bỏ đi, chạy bằng `lake env lean`, **không** thuộc thư viện và không được `LexProof.lean`
import. Không sửa file có sẵn nào.

### 1. Hai cặp và nguồn của chúng trong luật

Cả hai cặp đều là cặp **cấm × cấm** trong biến thể mặc định (G1 a, G4 ngoại lệ, G7 mịn của
[experiments.md#scaling-analysis](experiments.md#scaling-analysis)); tôi không chọn giữa các biến thể đó. Act (`qc_o_noi`, `uong`)
lấy từ bảng act mục C của [slice1-notes.md](slice1-notes.md).

#### Cặp (a): 12.3.c × 13.2 — 10,58 bit, 1 536 điểm (lớn nhất của lát cắt)

| Norm | Điều kiện | Ngoại lệ | Nguồn |
|---|---|---|---|
| **12.3.c** (cấm, `qc_o_noi`) | S24 ∧ ((S29 ∧ P11) ∨ S30) | S31 ∨ P13 | «Báo nói, báo hình ngay trước, trong và ngay sau chương trình dành cho trẻ em; trong thời gian từ 18 giờ đến 21 giờ hằng ngày, trừ trường hợp quảng cáo có sẵn trong các chương trình thể thao mua bản quyền tiếp sóng trực tiếp từ nước ngoài và trường hợp khác theo quy định của Chính phủ» (Điều 12 khoản 3 điểm c); loại *cấm* từ đoạn dẫn khoản 3 |
| **13.2** (cấm, `qc_o_noi`) | B13 ∧ S25, với B13 = (rượu ∧ 5,5 đến dưới 15) ∨ (bia ∧ từ 5,5) | S28 | Điều 13 đoạn dẫn: «rượu có độ cồn từ 5,5 độ đến dưới 15 độ và bia có độ cồn từ 5,5 độ trở lên»; khoản 2: «Trên các phương tiện quảng cáo ngoài trời, trừ biển hiệu của cơ sở kinh doanh rượu, bia» |

| Atom | Miền | Khoản |
|---|---|---|
| S01 loại đồ uống | enum 2: rượu · bia | Điều 2 khoản 1–2; Điều 13 đoạn dẫn |
| S02 dải độ cồn | enum 3: dưới 5,5 · từ 5,5 đến dưới 15 · từ 15 trở lên | Điều 13 đoạn dẫn (5,5; 15); Điều 12 (dưới 5,5); Điều 5 khoản 7 (từ 15) |
| S24 báo nói/báo hình | Bool | 12.3.c |
| S25 phương tiện ngoài trời | Bool | 13.2 |
| S28 biển hiệu của cơ sở kinh doanh rượu, bia | Bool | 13.2 (ngoại lệ) |
| S29 ngay trước/trong/sau chương trình dành cho trẻ em | Bool | 12.3.c |
| S30 trong khung 18–21 giờ | Bool | 12.3.c |
| S31 quảng cáo có sẵn trong chương trình thể thao tiếp sóng từ nước ngoài | Bool | 12.3.c (ngoại lệ) |
| P11 chương trình "dành cho" trẻ em | tham số Bool | 12.3.c (khái niệm mở) |
| P13 "trường hợp khác theo quy định của Chính phủ" | tham số Bool | 12.3.c (khe ủy quyền) |

2 × 3 × 2⁶ = 384 tình huống × 2² tham số = **1 536 điểm**. Khớp với mô hình Python.

#### Cặp (b): 5.5 × 10.6 — 7 bit, 128 điểm (chọn là cặp lớn nhất của act `uong`)

| Norm | Điều kiện | Ngoại lệ | Nguồn |
|---|---|---|---|
| **5.5** (cấm, `uong`) | S06 ∧ (S07 ∈ {trong giờ, nghỉ giữa giờ} ∨ (S07 = ngay trước ∧ P01)) | — | «… uống rượu, bia ngay trước, trong giờ làm việc, học tập và nghỉ giữa giờ làm việc, học tập» (Điều 5 khoản 5); loại *cấm* qua tiêu đề |
| **10.6** (cấm, `uong`) | S19 ∧ S22 | S20 | «Nơi làm việc của cơ quan nhà nước, … trong thời gian làm việc, trừ địa điểm được phép kinh doanh rượu, bia» (Điều 10 khoản 6) |

Atom: S06 (Bool), S07 (enum 4: ngay trước · trong giờ · nghỉ giữa giờ · ngoài), S19, S20, S22 (Bool),
P01 (tham số Bool "ngay trước"). 2 × 4 × 2³ × 2 = **128 điểm**.

#### Những chỗ là **giả định của tôi** (không phải điều luật nói)

1. **"và" đọc là "hoặc"** ở "ngay trước, trong **và** ngay sau" (12.3.c) và "ngay trước, trong giờ … **và** nghỉ
   giữa giờ" (5.5); ở 12.3.c tôi gộp ba thời điểm vào một fact S29. Chữ viết là "và"
   (slice1-notes, ô (13) của hai khoản).
2. **Hai nhánh của 12.3.c nối bằng ∨**, và **ngoại lệ gắn vào cả hai nhánh** (không chỉ nhánh 18–21 giờ);
   "và trường hợp khác" trong ngoại lệ cũng đọc là ∨ (S31 ∨ P13). Slice1-notes 12.3.c (13)(a).
3. **P11 chỉ gắn với nhánh S29**, không với S30.
4. **Biên 21 giờ** không rõ; S30 là Bool, không mã hóa biên (slice1-notes 12.3.c (9)).
5. **13.2 chỉ mang điều kiện dải + S25**; việc Điều 13 "kéo" Điều 12 vào qua đoạn dẫn không nằm trong cặp
   này (đó là norm 13.0 riêng).
6. **Không có ràng buộc toàn vẹn** (`valid` mặc định): miền là tích các miền atom hai norm đọc. Các IC1–IC3 của
   tôi có chạm vào S24, S25, S28, S29, S31 nhưng chúng là đề xuất chưa duyệt nên không đưa vào.
7. Atom S02 có dải "dưới 5,5" chỉ để S02 đúng là enum 3; không norm nào của cặp (a) đọc dải đó.

### 2. Hai mã hóa

- **A (hiện tại)**: `structure Sit` mỗi atom một trường (enum là `inductive`), `structure Params`, hai instance
  `Finite` viết bằng `flatMap` lồng nhau, bộ đọc là `fun s => s.fS24`, `fun s => s.fS02 == .v1`, …
- **B (V-lite)**: một **bảng atom** `(tên + nhãn miền, các dải, khoản nguồn)`; kiểu tình huống `Val doms`
  là một danh sách chỉ số giá trị kèm bằng chứng `legal`; **một instance `Finite` chung** (`allVals`,
  `mem_allVals`, `List.attach`); bộ đọc là `s.vs.getD i 0 == v`. Mỗi dải của S01/S02/S07 mang nhãn và khoản
  nguồn trong bảng.
- Cả hai dùng **cùng danh sách bộ đọc (cùng thứ tự, cùng chỉ số), cùng cây `Cond`, cùng norm**; chỉ khác kiểu.
  Kiểm tra tương đương (`#eval`, `*_check.lean`): hai mã hóa cho **cùng** số tình huống/tham số/điểm, cùng số điểm
  mà từng norm áp dụng, cùng số điểm mà cả hai áp dụng, và **0** điểm không đánh giá được:

  | Cặp | Điểm | 1 norm áp dụng | Cả hai áp dụng | Không đánh giá được |
  |---|---|---|---|---|
  | (a) | 1 536 (384 × 4) | 12.3.c: 120 · 13.2: 192 | 15 | 0 |
  | (b) | 128 (64 × 2) | 5.5: 40 · 10.6: 16 | 5 | 0 |

  A và B trùng từng con số. Việc có điểm cả hai norm cùng áp dụng cho thấy phép đo không rỗng.

### 3. Khẳng định chứng minh bằng `decide` và axiom

`theorem search : (analyze atoms catalog norms).isConsistentOn = true := by decide +kernel`, kèm hệ quả
`strong : ∀ n₁ ∈ norms, ∀ n₂ ∈ norms, ∀ π s, atoms.valid π s = true → ¬ Conflict atoms n₁ n₂ π s`
(qua `not_conflict_of_consistentOn`) và, riêng một lượt, `analyze … = .consistentOn (scopeOf …) (auditOf …)`
như `Smoke.lean`. Chạy qua **`analyze`** thật (có validator), không qua vị từ rẻ.

- **Không dùng `set_option` nào.** `decide` thường (không `+kernel`) chạy được cặp (b) ở cả A và B
  (1,8 giây, không option), nhưng **thất bại ở cặp (a)** với "maximum recursion depth has been reached" ở cả A
  lẫn B (không thử nâng `maxRecDepth`). Vì thế mọi số đo dùng `decide +kernel` (kernel tự tính, không
  `Lean.ofReduceBool`).
- `#print axioms search`, `strong`, `full`, ở **cả A lẫn B, cả hai cặp**:
  `[propext, Classical.choice, Quot.sound]`, tức nằm trong whitelist. Không `sorry`, `native_decide`, `bv_decide`.
- **Lưu ý trung thực**: cả hai cặp là cấm × cấm, nên "không xung đột" đúng ngay theo `Incompatible` — khẳng định
  đúng một cách tầm thường về mặt pháp lý. Chi phí vẫn thật vì `Internal.conflictsAt` xét `act`, rồi `applies` của
  norm thứ nhất (và của norm thứ hai khi norm thứ nhất áp dụng) **trước** khi xét modality, và vì `cands` lập
  toàn bộ tích. Cặp đối nghịch thật sẽ tốn cùng công đánh giá cộng một so sánh modality.

### 4. Số đo

Máy: Windows 11, một máy, `lake env lean <file>`. **Wall-clock lạnh mỗi lượt** (mỗi lượt là một tiến trình mới;
ba lượt mỗi file; bảng dưới là **trung vị**, "ròng" = trừ trung vị của `baseline.lean` = **0,70 giây**, thời
gian nạp thư viện). Đây là file chỉ chứa **một** khẳng định (`*_one.lean`). Mọi lượt thô nằm trong `timings.csv`.

| Cặp | Điểm | A (giây, ròng) | B (giây, ròng) | B/A | ms/điểm A | ms/điểm B |
|---|---|---|---|---|---|---|
| (b) | 128 | 0,40 | 0,44 | 1,10 | 3,1 | 3,4 |
| (b)+1 atom | 256 | 0,68 | 0,74 | 1,09 | 2,7 | 2,9 |
| (b)+2 atom | 512 | 1,24 | 1,31 | 1,06 | 2,4 | 2,6 |
| **(a)** | **1 536** | 4,71 | 4,90 | 1,04 | 3,1 | 3,2 |
| (a)+1 atom | 3 072 | 9,74 | 10,92 | 1,12 | 3,2 | 3,6 |
| (a)+2 atom | 6 144 | 19,76 | 21,23 | 1,07 | 3,2 | 3,5 |

("+k atom" = thêm k atom Bool mà không norm nào đọc, nhân số điểm lên 2^k; dùng để kiểm tuyến tính.)

Phân tách bằng `set_option profiler true` (một lượt, cặp (a), `*_one_prof.lean`): **kernel type checking
4,45 giây (A) và 4,74 giây (B)**; phần còn lại của thời gian ròng (khoảng 0,25 giây) là elaboration các
structure, instance và bảng. Tỉ lệ kernel B/A = **1,07**, khớp tỉ lệ wall-clock.

Lần đo đầu (hai khẳng định trong file: `search` cộng hệ quả `strong`) cho gần gấp đôi: A 10,7 và B 9,4 giây
ròng ở cặp (a), có vẻ vì chứng minh `strong` kích hoạt thêm một lượt kernel (cơ chế chưa kiểm). Không dùng cho bảng trên. Dãy đó
còn có 12 288 điểm: A 83,5 giây, B 86,6 giây ròng. Một lượt A (A_a_x1, lượt 3) mất 67,7 giây thay vì 18,2 giây
— nhiễu của máy; trung vị loại nó, nó vẫn nằm trong `timings.csv`.

#### Tuyến tính?

- Trong một cặp, thời gian ròng tăng **×1,94 đến ×2,23 mỗi lần nhân đôi số điểm**. Số mũ ước từ 1 536 đến 6 144
  điểm: **A ≈ 1,04, B ≈ 1,06** — tuyến tính, nghiêng nhẹ về phía siêu tuyến tính (≤ 6%), không "rõ ràng
  siêu tuyến tính".
- Giữa hai cặp: chi phí mỗi điểm **không đồng nhất** — khoảng 2,2–2,3 ms/điểm ở cặp (b) (độ dốc từ 128 đến 512)
  so với 3,3–3,5 ms/điểm ở cặp (a). Cặp (a) có 10 atom và norm lớn hơn, cặp (b) có 6 atom. Nên "tuyến tính theo số
  điểm" đúng trong từng cặp, nhưng hệ số phụ thuộc kích thước norm và số atom (khoảng ×1,5 giữa hai cặp này;
  hai điểm dữ liệu không đủ để nói hàm của số atom là gì).
- Hằng số cố định mỗi cặp ≈ 0,12–0,15 giây (giao điểm trục tung của độ dốc ở cặp (b)).

### 5. Ngoại suy sang cả 75 cặp (biến thể mặc định)

Từ eval/scaling: 75 cặp cùng act, **Σ điểm = 3 832**, cặp lớn nhất 1 536 điểm, cặp lớn thứ nhì 768 điểm; số atom
trung bình theo trọng số điểm ≈ 7,9 (nằm giữa cặp (b), 6 atom, và cặp (a), 10 atom).

**Giả định** (chưa kiểm hết): (i) mỗi cặp là **một module riêng** kiểm bằng `analyze` hiện có trên miền của
chính nó (miền = tích các atom hai norm đọc) — chính là "lối đi thứ hai" ở scaling-analysis 4.1, không phải bộ
kiểm chiếu A4/A5; (ii) chi phí mỗi điểm nằm giữa độ dốc cặp (b) (cận dưới) và độ dốc cặp (a) (cận trên) — (a) là
cặp có norm lớn nhất lát cắt nên là cận trên hợp lý nhưng chưa được kiểm trên cặp thứ ba; (iii) cộng 75 hằng số
mỗi cặp; (iv) một khẳng định mỗi cặp. Công thức: T = 75 × c₀ + 3 832 × c₁.

| | c₀ (giây) | c₁ (ms/điểm) | Tổng (giây) |
|---|---|---|---|
| **B**, cận dưới (độ dốc cặp (b)) | 0,15 | 2,3 | **≈ 20** |
| **B**, cận trên (độ dốc cặp (a)) | 0,15 | 3,54 | **≈ 25** |
| A, cận dưới | 0,12 | 2,2 | ≈ 17 |
| A, cận trên | 0,12 | 3,27 | ≈ 22 |
| B, cận trên, **không** tính hằng số mỗi cặp | 0 | 3,54 | ≈ 14 |
| B, cận trên, **có** hệ quả `strong` (thêm một lượt kernel mỗi cặp) | 0,15 | 7,1 | ≈ 38 |

Để B vượt ngưỡng 60 giây cần chi phí mỗi điểm khoảng **12,7 ms**, tức khoảng **3,6 lần** độ dốc đo được ở cặp
(a) (với c₀ = 0,15). Ngoại suy tuyến tính cho thấy B nằm cách ngưỡng ít nhất 1,6 lần ở trường hợp xấu nhất tôi đo
được (có hệ quả `strong`, cận trên), và 2,4 lần ở trường hợp một khẳng định.

### 6. Kết luận theo tiêu chí đã cố định

- Tiêu chí (i): tổng dự đoán cho **B** là khoảng **20–25 giây** (một khẳng định) và tối đa khoảng **38 giây**
  (kèm hệ quả) — **không vượt 60 giây**.
- Tiêu chí (ii): thời gian **không** rõ ràng siêu tuyến tính (số mũ ≈ 1,06; ×1,94–2,23 mỗi lần nhân đôi).
- Do đó, theo đúng các tiêu chí đã chốt: **V-lite được ỦNG HỘ** ở phạm vi này (hai cặp; mô-đun theo cặp;
  `analyze` hiện có).

Tỉ lệ B/A (kernel và wall-clock) đo được **≈ 1,07 (khoảng 1,04–1,12)**, so với dự đoán **≈ 4 (2 đến 10)**:
**dự đoán sai**. Chi phí của bảng tra hầu như không thấy được so với phần còn lại.

#### Dự đoán đối chiếu với đo

| Dự đoán (Mục 2) | Đo | Nhận xét |
|---|---|---|
| B/A ≈ 4 (2–10) | ≈ 1,07 (1,04–1,12) | **Sai**, thấp hơn nhiều: bộ đọc không phải phần đắt |
| Cặp (a): A ≈ 1 giây, B ≈ 4 giây | A 5,4 giây (ròng 4,7), B 5,6 giây (ròng 4,9) | **Sai**: A đắt hơn dự đoán khoảng 5,4 lần, B khoảng 1,4 lần |
| Tổng B 75 cặp ≈ 10 giây (3–40) | ≈ 20–25 giây (14–38 tùy giả định) | Nằm **trong** khoảng, nhưng gấp đôi ước điểm giữa |
| Gần tuyến tính | Đúng (số mũ ≈ 1,06) | Đúng |

Lý do tỉ lệ A/B gần 1 mà tôi **chưa kiểm**: chi phí đo được (~3 ms/điểm) lớn hơn nhiều so với một phép tra danh sách
ngắn, nên khả năng cao nằm ở phần chung của hai mã hóa (`cands` lập toàn bộ tích cặp × tham số × tình huống rồi
lọc; `find?`; `isConflictAt`). Đó là suy đoán, chưa có thí nghiệm cô lập.

### 7. Điều tôi không xác minh được

- **Chỉ một máy, ba lượt, Windows**; có một lượt nhiễu 67 giây (đã ghi). Chưa chạy trên Linux/CI.
- **Chỉ hai cặp**, cả hai cấm × cấm, cả hai act nhỏ. Chi phí mỗi điểm khác nhau ×1,5 giữa hai cặp; ngoại suy sang
  73 cặp còn lại là nội suy giữa hai điểm, chưa kiểm trên cặp thứ ba (ví dụ cặp có nghĩa vụ × cấm, hay cặp 768 điểm).
- **Ngoại suy giả định mô-đun mỗi cặp** và `analyze` hiện có. Nó **không** đo bộ kiểm chiếu theo cặp (A4/A5), vốn
  không lập tích `cands` và có thể rẻ hơn mỗi điểm — hay đắt hơn do thêm bước nâng nhân chứng; chưa viết nên chưa đo.
- **Thí nghiệm đo bảng tra, không đo toàn bộ V-lite**: B ở đây là bảng + `Val` + instance `Finite` chung + bộ
  đọc tra danh sách. Tôi **không** chứng minh `card = tích` hay bổ đề nâng phép gán một phần (T4 của experiments.md#situation-model), không
  dựng IC, và `Scope` vẫn dùng `Finite.card` qua `enum` (khả thi ở 1 536 điểm, không ở 2^34).
- Chưa đo tình huống chung toàn tài liệu (2^33,6): thí nghiệm không nói gì về nó; ngưỡng 60 giây áp cho tổng của
  các cặp theo mô-đun.
- Thời gian ròng trừ baseline 0,70 giây (nạp thư viện); số "ròng" gồm cả elaboration (≈ 0,25 giây ở cặp (a)).
- `decide +kernel` thay `decide` thường vì thường thất bại ở cặp (a) do độ sâu đệ quy; nếu dự án muốn `decide`
  thường, cần `maxRecDepth` (chưa thử giá trị nào).
- Phép tương đương A–B kiểm bằng đếm điểm, không bằng chứng minh.

<a id="scaling-analysis"></a>

## Phân tích quy mô cho lát cắt 1 — Luật 44/2019/QH14

> **Cập nhật 2026-10-30 — số đo quy mô.** Các số kiểu "2^12 ≈ 1 s … 2^16 ≈ 50 s" trong tài liệu này đến từ phép đo **đại diện** (`(List.range N).all`), thấp hơn chi phí thật khoảng 5–8 lần. Chi phí đo bằng `analyze` thật là **2,3 đến 3,5 ms mỗi điểm** (N8 trong [requirements.md](requirements.md), [experiments.md#situation-model-experiment](experiments.md#situation-model-experiment)). Phần còn lại của tài liệu giữ nguyên.

> ## ⚠ PHÂN TÍCH TRÊN GIẤY, DO AI SOẠN — CHƯA CHẠY GÌ TRONG LEAN
>
> Không có dòng Lean nào được viết hay đề xuất ở đây, và **chưa có bộ kiểm nào
> được chạy** trên các norm của lát cắt. Mọi con số đến từ một **mô hình tôi tự
> dựng bằng tay** (Phụ lục A) từ từ vựng đề xuất ở
> [`slice1-notes.md`](slice1-notes.md) (mục B1, B2, C). Mô hình là cách *tôi*
> đọc từng khoản, không phải luật. Các ước lượng công sức chứng minh đều ghi
> **"chưa kiểm"**.
>
> Tài liệu **không trả lời** G1, G4, G7, G12 của `slice1-notes.md`. Chỗ nào kết
> quả phụ thuộc vào chúng, tôi giữ **cả hai phương án**.

**Nguồn đã đọc (chỉ đọc)**: `CLAUDE.md`, `docs/slice1-notes.md`,
`docs/decisions.md` (đặc biệt ADR-0003, 0006, 0009, 0010, 0020, 0021),
`LexProof/Core/Norm.lean`, `LexProof/Core/Finite.lean`,
`LexProof/Verify/Conflict.lean`, `LexProof/Verify/Validate.lean`.

### Các biến thể được giữ song song

| Quyết định | Phương án | Cách tôi mô hình hóa |
|---|---|---|
| **G1** — phạm vi Điều 12 | **a** | Các khoản của Điều 12 áp dụng cho **mọi** dải độ cồn; Điều 13 chỉ thêm lệnh cấm riêng |
| | **b** | Các khoản của Điều 12 chỉ áp dụng dải dưới 5,5 độ; Điều 13 **mở rộng** bằng cách **nhân bản** các khoản đó cho dải từ 5,5 độ (hậu tố `'`) |
| **G4** — ngoại lệ hay cho phép | **ngoại lệ** | Ngoại lệ "trừ …" nằm trong `exceptions` của chính norm cấm (10.6, 19.6, 12.3.c, 13.2) |
| | **cho phép** | Mỗi ngoại lệ được viết **thêm** thành một norm *cho phép* cùng act (hậu tố `P`), norm cấm mất ngoại lệ |
| **G7** — độ mịn của act | **mịn** | Đúng bảng act ở mục C của `slice1-notes.md` |
| | **thô** | Gộp "bán / cung cấp / khuyến mại / dùng làm quà / bán bằng máy" thành một act, và **mọi** act quảng cáo (trừ "Chính phủ quy định") thành một act |
| **G12** — một S chung hay nhiều mô-đun | một S chung · mô-đun theo chủ đề (uống / bán / khuyến mại / quảng cáo) · mô-đun theo act | Chỉ ảnh hưởng cột "thiết kế hiện tại" ở mục 1.5; **không** ảnh hưởng phép đo theo cặp |

Tám tổ hợp G1 × G4 × G7 đều được tính. **Biến thể trình bày chi tiết** (Phụ lục B)
là *(G1 a, ngoại lệ, mịn)* — đó là lựa chọn trình bày, **không phải** quyết định.

---

### 0. Tóm tắt kết quả

1. **Chiếu theo cặp đưa mọi cặp về dưới 2^12 điểm** (nhiều nhất **10,58 bit** ở biến thể
   chi tiết, **11,58 bit** ở biến thể tệ nhất), ở **cả tám** tổ hợp. Dư địa còn
   lại đến 2^14 là 3,4 bit, đến 2^16 là 5,4 bit.
2. **Thiết kế hiện tại không đạt được điều đó**, bất kể G12: một S chung cho
   2^46,6 điểm mỗi cặp; mô-đun theo chủ đề cho 2^15 (`uong`) và 2^18,6
   (`quang cao`) ở hai mô-đun lớn; mô-đun theo act cho 2^2,6 đến 2^15 với act
   mịn, 2^18,6 với act thô. Chỉ khoảng **18% đến 72%** số cặp cùng act lọt dưới
   2^14 tùy biến thể và tùy G12 (bảng ở mục 1.5).
3. **Tổng số điểm phải duyệt** theo cặp là 2^11,9 đến 2^15,7 (3,8 nghìn đến 54
   nghìn) so với 2^20,4 đến 2^26,7 của mô-đun và 2^56,5 đến 2^57,2 của một S chung.
4. `check` hiện tại duyệt **mọi cặp** của danh sách (946 đến 1 596 cặp), **không
   chỉ cặp cùng act**: lọc cặp theo act *trước* khi liệt kê miền đã là một
   thay đổi nhỏ có giá trị riêng (mục 2.6).
5. **Chi phí ngoài vòng tìm kiếm cũng tỷ lệ với toàn miền** (`scopeOf`,
   `coApplyPoint?`, `Finite.card`) và với S chung 2^33,6 phần tử thì **không thể
   dựng được cả danh sách `enum`** (mục 1.6). Đây là chướng ngại độc lập với
   việc chiếu.
6. Với bốn ràng buộc toàn vẹn tôi có thể biện minh từ chữ, **không cặp nào đổi
   kết quả** khi bỏ chúng. Khi tôi *giả định thêm* một ràng buộc "một quảng cáo
   chỉ nằm trên một phương tiện", việc **bỏ hẳn `valid` mờ** sinh thêm tới **14**
   cặp báo động giả trong 156, còn **chiếu từng ràng buộc** (đòi ràng buộc là
   cây cú pháp) khớp kết quả chính xác ở mọi ca thử.
7. **Kết quả kỳ vọng**: ở các biến thể **(ngoại lệ, mịn)** có **0** cặp đối
   nghịch modality, nên `analyze` sạch nhiều khả năng trả `consistentOn` —
   nhưng đó là kết quả **rỗng về xung đột modality**. Ở **(ngoại lệ, thô)** có
   **35 đến 42** cặp báo động giả; ở **(cho phép, mịn)** có **24 đến 27** cặp
   "chéo" cần người duyệt.
8. **Khuyến nghị** (độ tin cậy ở mục 4): lọc cặp theo act → (b) ràng buộc là cây
   cú pháp → (a) chiếu theo cặp; (c) làm hướng dẫn mô hình hóa ngay, chưa cần
   mã. Thí nghiệm nhỏ nhất: chứng minh bổ đề "chỉ phụ thuộc atom đã đọc", và
   chạy **một** cặp tệ nhất qua bộ kiểm hiện tại.

---

### 1. Đo trên giấy

#### 1.1 Cách đo

Với mỗi biến thể:

1. **Dựng danh sách norm** (Phụ lục A) từ từ vựng B1, B2: mỗi khoản sinh một hay
   vài norm, mỗi norm có **tập fact/tham số mà điều kiện hoặc ngoại lệ đọc**.
2. **Tự kiểm bảng**: một script (không thuộc kho mã) chạy từng norm trên toàn bộ
   miền của chính nó và xác nhận (i) norm **không đọc** fact nào chưa khai báo,
   (ii) **mỗi fact khai báo thật sự ảnh hưởng** tới việc norm áp dụng hay không.
   Cả hai đều đạt ở cả bốn bảng norm (G1 × G4; G7 chỉ đổi cách gom act).
3. **Cặp** = hai norm **khác nhau, cùng chuỗi act** (đúng điều kiện `Conflict`
   đòi), tính một lần cho mỗi cặp không thứ tự. Norm có act đơn lẻ không thuộc
   cặp nào.
4. **F của cặp** = hợp tập fact/tham số mà một trong hai norm đọc. **Số bit** =
   Σ log₂(số giá trị) trên F (fact Bool = 1 bit, enum 3 giá trị = 1,585 bit, enum
   4 giá trị = 2 bit). **Miền** = tích số giá trị.
5. **Ràng buộc toàn vẹn chạm vào cặp** = các IC có chung fact với F. "**Bit nếu
   giữ IC**" = số bit của F cộng mọi fact của các IC đó (bao đóng bắc cầu).
6. **Cặp đối nghịch** (mục 3): modality khắc nhau theo bảng `Incompatible` hiện
   có. "Cùng áp dụng được" được kiểm **bằng cách duyệt hết miền của chính cặp
   đó** và tính `applies` của cả hai norm.

Fact và tham số **tính như nhau về bit** (mỗi cái nhân miền lên theo số giá trị
của nó), nên quyết định G6 (cái nào là S, cái nào là P) **không** đổi các con số
ở đây; nó chỉ đổi cách báo cáo.

#### 1.2 Ràng buộc toàn vẹn dùng trong mô hình

Bốn IC này là **đề xuất của tôi**, rút từ chữ của từng khoản; **không có bản
duyệt**. Rất có thể còn thiếu.

| IC | Ràng buộc (đề xuất của tôi) | Fact | Lấy từ chữ nào |
|---|---|---|---|
| IC1 | S31 → S24 ∧ S27 | S24, S27, S31 | 12.3.c: quảng cáo có sẵn trong chương trình thể thao tiếp sóng thì nằm trên báo nói/báo hình và trong một chương trình thể thao |
| IC2 | S28 → S25 | S25, S28 | 13.2: biển hiệu là một phương tiện quảng cáo ngoài trời |
| IC3 | S29 → S24 | S24, S29 | 12.3.c: "ngay trước, trong và ngay sau chương trình" chỉ có nghĩa với phát sóng |
| IC4 | S06 ∧ S22 → S07 ∈ {trong giờ, nghỉ giữa giờ} | S06, S07, S22 | 5.5 và 10.6: người thuộc nhóm 5.5 đang trong thời gian làm việc thì thời điểm uống không thể là "ngoài giờ" |

Hai tập IC **giả định thêm** chỉ dùng cho phép thử độ nhạy ở mục 1.7 và 2.4:
`IC_B` (B15 → B55, chỉ cần khi ngưỡng độ cồn là hai Bool rời) và `ICX` ("một
quảng cáo nằm trên nhiều nhất một trong bốn phương tiện S23–S26"). **ICX là giả
định của tôi, không phải điều văn bản nói.**

#### 1.3 Kết quả theo cặp

**Biểu đồ số cặp theo số bit, biến thể trình bày chi tiết** *(G1 a, ngoại lệ,
mịn)* — 44 norm, 75 cặp cùng act:

| Số bit của F | ≤ 12 | ≤ 14 | ≤ 16 | ≤ 20 | > 20 |
|---|---|---|---|---|---|
| Số cặp | **75** | 0 | 0 | 0 | 0 |
| … nếu giữ cả IC | **75** | 0 | 0 | 0 | 0 |

Cặp lớn nhất là **12.3.c × 13.2** (10,58 bit, 1 536 điểm). Cặp lớn thứ hai là
12.3.c × 13.1 (9,58 bit). Cả hai đều có 12.3.c — norm có nhiều điều kiện và một
ngoại lệ mở nhất lát cắt (6 bit một mình).

**Ma trận tám biến thể**:

| G1 | G4 | G7 | Norm | Cặp cùng act | Cặp `check` hiện tại duyệt | Chiếu theo cặp (≤12 / ≤14 / ≤16 / ≤20 / >20) | … khi giữ IC | Bit lớn nhất | Σ điểm (chiếu) |
|---|---|---|---|---|---|---|---|---|---|
| a | ngoại lệ | mịn | 44 | 75 | 946 | 75 / 0 / 0 / 0 / 0 | 75 / 0 / 0 / 0 / 0 | 10,58 | 3.83e+03 |
| a | ngoại lệ | thô | 44 | 180 | 946 | 180 / 0 / 0 / 0 / 0 | 180 / 0 / 0 / 0 / 0 | 10,58 | 6.81e+03 |
| a | cho phép | mịn | 48 | 104 | 1128 | 104 / 0 / 0 / 0 / 0 | 104 / 0 / 0 / 0 / 0 | 10,58 | 5.83e+03 |
| a | cho phép | thô | 48 | 228 | 1128 | 228 / 0 / 0 / 0 / 0 | 228 / 0 / 0 / 0 / 0 | 10,58 | 9.46e+03 |
| b | ngoại lệ | mịn | 52 | 112 | 1326 | 112 / 0 / 0 / 0 / 0 | 109 / 3 / 0 / 0 / 0 | 10,58 | 1.69e+04 |
| b | ngoại lệ | thô | 52 | 312 | 1326 | 312 / 0 / 0 / 0 / 0 | 306 / 6 / 0 / 0 / 0 | 11,58 | 4.19e+04 |
| b | cho phép | mịn | 57 | 161 | 1596 | 161 / 0 / 0 / 0 / 0 | 158 / 3 / 0 / 0 / 0 | 10,58 | 2.41e+04 |
| b | cho phép | thô | 57 | 399 | 1596 | 399 / 0 / 0 / 0 / 0 | 393 / 6 / 0 / 0 / 0 | 11,58 | 5.44e+04 |

Nhận xét:

- **Không biến thể nào có cặp trên 12 bit** khi chiếu. Khi giữ cả IC, tối đa 6
  cặp (trong biến thể G1 b) cần 12 đến 14 bit.
- G1 b làm tăng số cặp (112 đến 399) vì nhân bản norm của Điều 12; G7 "thô" làm
  tăng số cặp (180 đến 399) vì gộp act; G4 "cho phép" thêm 4 đến 5 norm.
- **Σ điểm** (cột cuối) là tổng chi phí liệt kê nếu *mọi* cặp được kiểm: từ
  3,8 nghìn đến 54 nghìn điểm.

**Tóm tắt theo act** (biến thể chi tiết):

| Act | Norm | Cặp | Bit nhỏ nhất | Trung vị | Bit lớn nhất | Cặp lớn nhất |
|---|---|---|---|---|---|---|
| `qc_o_noi` | 6 | 15 | 2,00 | 5,58 | 10,58 | 12.3c × 13.2 |
| `uong` | 9 | 36 | 2,00 | 3,00 | 7,00 | 5.5 × 10.6 |
| `qc_noi_dung_cam` | 2 | 1 | 5,00 | 5,00 | 5,00 | 12.2a × 12.2b |
| `ban` | 7 | 21 | 2,00 | 2,00 | 3,00 | 5.3a × 19.6 |
| `khuyen_mai` | 2 | 1 | 2,58 | 2,58 | 2,58 | 5.3c × 5.9a |
| `tuan_thu` | 2 | 1 | 2,58 | 2,58 | 2,58 | 12.1 × 13.0 |

#### 1.4 Cách tôi biết số này không bị "gian lận"

Số nhỏ đến mức đáng ngờ, nên ghi rõ **vì sao nó nhỏ**: mỗi norm đọc rất ít fact
(trung vị **1 bit**, trung bình 1,65 bit; 25 trong 44 norm đọc không quá 1 bit; 7 norm
không đọc fact nào; nhiều nhất là 12.3.c với 6 bit), và hai norm chỉ chung vài fact. Bảng chiếu **không** nhỏ
vì tôi bỏ fact: bước tự kiểm ở 1.1 (ii) xác nhận mọi fact khai báo thật sự đổi
được kết quả `applies`. Điều có thể sai là **từ vựng** (xem 1.7), không phải
phép chiếu.

#### 1.5 So với thiết kế hiện tại

`check` hiện tại (`Internal.check` trong `LexProof/Verify/Conflict.lean`) duyệt
**mọi cặp không thứ tự của cả danh sách**, và với mỗi cặp duyệt **toàn bộ** miền
`|P| × |S|` của S, P được truyền vào, rồi mới lọc theo act và `valid`
(`Internal.cands`). Chi phí do đó là `C(n,2) × |S| × |P|`, trong đó S, P là kiểu
của **mô-đun** — đúng nội dung G12.

**Các mô-đun theo chủ đề** (biến thể chi tiết):

| Mô-đun | Norm | Bit của S và P của mô-đun | Cặp mà `check` duyệt | Cặp cùng act |
|---|---|---|---|---|
| `M_uong` | 9 | 15,00 | 36 | 36 |
| `M_ban` | 7 | 8,00 | 21 | 21 |
| `M_km` | 2 | 2,58 | 1 | 1 |
| `M_qc` | 13 | 18,58 | 78 | 17 |

Cột "Cặp mà `check` duyệt" lớn hơn "Cặp cùng act" ở `M_qc` (78 so với 17): bộ
kiểm hiện tại **tốn công cho 61 cặp mà `Conflict` không bao giờ đúng**, vì khác
act.

**So sánh ba cách đặt S, tám biến thể** (số trong ô: số cặp cùng act rơi vào mỗi
mức bit của miền *của mô-đun chứa nó*, theo đúng thứ tự ≤12 / ≤14 / ≤16 / ≤20 / >20;
"2^x" là tổng điểm `check` phải duyệt):

| G1 | G4 | G7 | Một S chung (bit/cặp · cặp duyệt · tổng điểm) | Mô-đun theo chủ đề (biểu đồ trên cặp cùng act · tổng điểm) | Mô-đun theo act (biểu đồ · tổng điểm) | Chiếu theo cặp (tổng điểm) |
|---|---|---|---|---|---|---|
| a | ngoại lệ | mịn | 46,58 b · 946 · 2^56.5 | 22 / 0 / 36 / 17 / 0 · 2^24.9 | 24 / 15 / 36 / 0 / 0 · 2^20.4 | 2^11.9 |
| a | ngoại lệ | thô | 46,58 b · 946 · 2^56.5 | 66 / 0 / 36 / 78 / 0 · 2^24.9 | 66 / 0 / 36 / 78 / 0 · 2^24.9 | 2^12.7 |
| a | cho phép | mịn | 46,58 b · 1128 · 2^56.7 | 29 / 0 / 45 / 30 / 0 · 2^25.4 | 31 / 28 / 45 / 0 / 0 · 2^20.8 | 2^12.5 |
| a | cho phép | thô | 46,58 b · 1128 · 2^56.7 | 78 / 0 / 45 / 105 / 0 · 2^25.4 | 78 / 0 / 45 / 105 / 0 · 2^25.4 | 2^13.2 |
| b | ngoại lệ | mịn | 46,58 b · 1326 · 2^57.0 | 22 / 0 / 36 / 54 / 0 · 2^26.3 | 31 / 45 / 36 / 0 / 0 · 2^20.7 | 2^14.0 |
| b | ngoại lệ | thô | 46,58 b · 1326 · 2^57.0 | 66 / 0 / 36 / 210 / 0 · 2^26.3 | 66 / 0 / 36 / 210 / 0 · 2^26.3 | 2^15.4 |
| b | cho phép | mịn | 46,58 b · 1596 · 2^57.2 | 29 / 0 / 45 / 87 / 0 · 2^26.7 | 38 / 78 / 45 / 0 / 0 · 2^21.2 | 2^14.6 |
| b | cho phép | thô | 46,58 b · 1596 · 2^57.2 | 78 / 0 / 45 / 276 / 0 · 2^26.7 | 78 / 0 / 45 / 276 / 0 · 2^26.7 | 2^15.7 |

Đọc bảng:

- **Một S chung**: 46,58 bit mỗi cặp — mọi cặp ở mức > 20. Không dùng được.
- **Mô-đun theo chủ đề**: chỉ **18% đến 37%** số cặp cùng act lọt dưới 2^14; mô-đun
  quảng cáo (18,58 bit) vượt ngưỡng 2^18 đã đo là thất bại (bằng vị từ rẻ,
  **chưa** bằng `check`).
- **Mô-đun theo act**: **52% đến 72%** lọt dưới 2^14 với act mịn, nhưng chỉ **20% đến
  37%** với act thô (khi đó mô-đun theo act trùng mô-đun theo chủ đề). Mô-đun `uong`
  luôn 15 bit cho cả 36 hoặc 45 cặp (≈ 1,2 đến 1,5 triệu điểm).
- **Chiếu theo cặp**: **100%**, tổng 2^11,9 đến 2^15,7.

**Trả lời "phần lớn cặp có dưới 2^14 không?"**: theo cặp thì **có, tất cả**
(tối đa 2^11,6). Theo thiết kế hiện tại thì **không** trong phần lớn các tổ hợp
G12 × G1 × G7 (chỉ có mô-đun theo act với G7 mịn cho 52% đến 72%). Về **tổng**:
trần kế hoạch 2^14 (N8) đạt ở bốn trong tám biến thể (các biến thể G1 a), vượt nhẹ
ở bốn biến thể G1 b (2^14,0 đến 2^15,7, vẫn dưới mức 2^16 đã đo ≈ 50 giây cho
một vị từ rẻ).

#### 1.6 Chi phí nằm ngoài vòng tìm kiếm

Đây là phát hiện từ đọc code, **chưa đo**:

| Chỗ | Làm gì | Chi phí |
|---|---|---|
| `Finite.card` (`Core/Finite.lean`) | Độ dài của `enum` | Phải **dựng danh sách `enum` của S**. Với S chung, 12 884 901 888 phần tử: không thể |
| `validPoints` | Danh sách mọi cặp `(π, s)` | `\|S\| × \|P\|` phần tử |
| `validExcludedOf`, `excludedPoints` | Đếm hoặc liệt kê điểm bị `valid` loại | quét hết `validPoints` |
| `scopeOf` | Điền `validExcluded`, `validTotal`, `situations`, `params` | các lần quét trên, **một lần mỗi kết quả** |
| `coApplyPoint?` (qua `resolutionOf?`, `auditOf`) | Tìm điểm cả hai norm cùng áp dụng | quét `validPoints` **cho mỗi cặp cùng act có modality khắc nhau** |
| `Internal.cands` | Sinh danh sách ứng viên | tích đầy đủ rồi mới lọc: **bộ nhớ tỷ lệ với số điểm**, không chỉ thời gian |

Hệ quả: **chiếu theo cặp một mình không cứu được `Scope`**. `Scope.situations`,
`params`, `validExcluded`, `validTotal` và `Audit.resolutions` hiện đều cần quét
toàn miền; nếu giữ nguyên thì báo cáo đắt bằng chính phép kiểm mà ta vừa rút
gọn. Điều này tác động vào các định lý (d) (`scopeOf_spec`, `analyze_scope`) và
D23 (`resolution_has_witness`) — xem 2.1.

#### 1.7 Nơi tôi có thể sai

1. **Từ vựng**. Nếu người duyệt thêm fact cho một norm, bit của cặp tăng đúng
   bằng số bit thêm. Dư địa của cặp tệ nhất (10,58 bit): thêm **3 Bool** vẫn dưới 2^14,
   thêm **4** thì vượt; thêm **5** vẫn dưới 2^16, thêm **6** thì vượt.
2. **Cách đọc điều kiện**. Ví dụ 12.3.c: tôi đọc ngoại lệ gắn vào cả hai nhánh;
   nếu chỉ gắn vào nhánh "18 giờ đến 21 giờ" thì F không đổi nhưng
   `applies` đổi. Các ambiguity ở `slice1-notes.md` mục "đa nghĩa" đều có thể
   đổi F.
3. **Bốn IC có thể thiếu**. Phép thử ICX ở dưới cho thấy một IC *khả dĩ* thay
   đổi tới 14 trong 156 cặp đối nghịch; người duyệt có thể biết nhiều hơn tôi.
4. **Mọi cặp được tính độc lập**. Đo theo cặp bỏ qua chi phí của phần còn lại
   của báo cáo (1.6).
5. **Tôi chưa chạy bộ kiểm**. Số liệu 2^12 ≈ 1 giây … 2^16 ≈ 50 giây đo bằng
   `(List.range N).all`; một điểm của `check` thật còn phải tính `applies` của
   hai norm (`Cond.eval` trả `Option`, tra bảng theo chỉ số) nên **có thể đắt hơn
   nhiều lần** — chưa kiểm.
6. **Số norm** phụ thuộc cách tách khoản thành norm (ví dụ 5.3 thành 3 norm). Tôi
   đã chọn tách theo từng động từ liệt kê.

**Phép thử độ nhạy 1 — ngưỡng độ cồn là hai Bool rời thay vì một enum** (đối
tượng của (c); `valid` mờ nghĩa là không có `IC_B`):

| G1 | G4 | G7 | Đối nghịch | Chính xác | Bỏ mọi IC (`valid` mờ) | Cặp giả | Bit lớn nhất (Bool rời) | Bit lớn nhất (enum) |
|---|---|---|---|---|---|---|---|---|
| a | ngoại lệ | thô | 36 | 35 | 35 | 0 | 11,00 | 10,58 |
| a | cho phép | mịn | 28 | 28 | 28 | 0 | 11,00 | 10,58 |
| a | cho phép | thô | 75 | 73 | 73 | 0 | 11,00 | 10,58 |
| b | ngoại lệ | thô | 90 | 42 | 45 | 3 | 12,00 | 11,58 |
| b | cho phép | mịn | 46 | 32 | 32 | 0 | 11,00 | 10,58 |
| b | cho phép | thô | 156 | 85 | 89 | 4 | 12,00 | 11,58 |

Số bit chỉ tăng **0,42** (11,00 so với 10,58). Nhưng khi `valid` bị bỏ, bộ kiểm
thấy cả "B15 đúng và B55 sai", nên **3 đến 4 cặp** co-applicable giả xuất hiện
(ví dụ 5.7 × 12.1, 5.7 × 12.4, 5.7 × 12.5 ở G1 b thô). Enum không có vấn đề này.

**Phép thử độ nhạy 2 — thêm ràng buộc ICX** (giả định của tôi), bốn cách đối xử
với `valid`:

| G1 | G4 | G7 | Đối nghịch | Chính xác (giữ IC + hoàn tất) | Chiếu từng IC (∃ ngoài F) | Bỏ IC không nằm hẳn trong F | Bỏ mọi IC (`valid` mờ) |
|---|---|---|---|---|---|---|---|
| a | ngoại lệ | thô | 36 | 31 | 31 | 35 | 35 |
| a | cho phép | mịn | 28 | 23 | 23 | 28 | 28 |
| a | cho phép | thô | 75 | 64 | 64 | 73 | 73 |
| b | ngoại lệ | thô | 90 | 35 | 35 | 42 | 42 |
| b | cho phép | mịn | 46 | 25 | 25 | 32 | 32 |
| b | cho phép | thô | 156 | 71 | 71 | 85 | 85 |

- **Chính xác**: giữ nguyên mọi IC, hoàn tất bằng cách duyệt cả các fact ngoài F.
- **Chiếu từng IC**: mỗi IC được ép dưới dạng "tồn tại giá trị cho fact ngoài F
  để IC thỏa". **Khớp "chính xác" ở mọi ca thử.** Cần biết IC đọc những fact nào.
- **Bỏ IC không nằm hẳn trong F** và **bỏ mọi IC (`valid` mờ)**: báo động giả
  thêm 4 đến 14 cặp.

Giới hạn: "khớp ở mọi ca thử" đúng cho **các IC tôi đã đưa ra** (phép kéo theo và
"nhiều nhất một"), không phải định lý. Với ràng buộc kiểu khác, hợp các phép
chiếu từng IC chỉ là xấp xỉ **trên** của chiếu cả hội (vẫn an toàn, kém chính xác).

---

### 2. Đánh giá thiết kế (trên giấy)

#### 2.0 Hiện trạng cần nhớ

- `Atoms` có `sit`, `param` (bảng đọc Bool từ S, P) và `valid : P → S → Bool` — một
  **hàm mờ**. `Cond` đọc atom theo chỉ số.
- `Conflict A n₁ n₂ π s` đòi: cùng act, cả hai `applies`, modality khắc nhau,
  `resolved = false`. **Chỉ hai vế `applies` phụ thuộc `(π, s)`**, và mỗi vế chỉ
  qua các atom mà điều kiện/ngoại lệ của norm đó nhắc tới. Đây là cơ sở của (a).
- Định lý (b) hiện tại: `consistentOn` ⇒ với mọi cặp, mọi `(π, s)` **valid**,
  không `Conflict`. Chứng minh dùng `Finite.complete` (qua `mem_cands`).

**Bốn điều kiện mọi thay đổi phải giữ**: (I1) `consistentOn` chỉ nói về norm đã
mã hóa; (I2) mọi `conflict` có một điểm cụ thể mà kernel kiểm được; (I3) axiom
trong whitelist, không `native_decide`; (I4) không bỏ im lặng cặp nào.

#### 2.1 (a) Chiếu theo cặp lên fact mà hai norm đọc

**Ý tưởng** (không phải mã): với mỗi cặp cùng act có modality khắc nhau, chỉ
liệt kê các **giá trị của tập F** (không liệt kê S, P đầy đủ), kiểm xem có giá
trị nào làm cả hai norm cùng áp dụng. Các ràng buộc toàn vẹn **bị bỏ hoặc được
chiếu theo hướng an toàn** (đủ rộng, không bao giờ hẹp hơn thật).

**Cần chứng minh** (mỗi dòng là một mảnh; số dòng là **ước lượng, chưa kiểm**):

| # | Mảnh | Dòng ước lượng |
|---|---|---|
| A1 | **Bổ đề "chỉ phụ thuộc atom đã đọc"**: `Cond.eval` (và `evalAny`, `applies`, rồi `Conflict`) cho cùng kết quả ở hai điểm cùng giá trị trên các atom điều kiện nhắc tới. Cần một cách liệt kê atom của một `Cond` | 100 đến 120 |
| A2 | Một **cách biểu diễn "gán trị cho tập atom"** và bộ đánh giá điều kiện trên gán trị, kèm bổ đề: đánh giá trên gán trị rút từ điểm thật bằng đánh giá trực tiếp | 70 đến 100 |
| A3 | **Liệt kê đầy đủ mọi gán trị** trên tập atom (như `forall_of_all` nhưng cho gán trị) | 60 đến 90 |
| A4 | **Bộ kiểm theo cặp** và định lý chính (b′): không cặp nào có gán trị làm cả hai norm áp dụng ⇒ không `Conflict` ở bất kỳ điểm nào | 100 đến 150 |
| A5 | **Nâng nhân chứng** thành điểm cụ thể (mục "extra check" bên dưới); hình dạng `Result` mới; đối chiếu `conflict_of_witness` (a)+(c) | 70 đến 100 |
| A6 | Giữ (e): nhãn `.conflict` ("mọi `π` valid ở tình huống đó") cần duyệt cả `P` **tại điểm đã nâng**, không phải tại gán trị | 20 đến 50 |
| A7 | `scopeOf` và `Audit.resolutions` **không dùng `Finite S`** (xem 1.6): đếm bằng phép nhân thay vì `enum.length`, `coApplyPoint?` viết lại trên gán trị. Đây là chỗ tác động đến (d) và D23 | 120 đến 200 |
| A8 | Phát biểu lại (a)–(f) cho `Result` mới | 120 đến 180 |
| A9 | Cập nhật `Smoke`, `Tests` | 50 đến 80 |
| | **Tổng** | **≈ 710 đến 1 070** |

A7 là mảnh dễ bị đánh giá thấp nhất (nó chạm vào định lý (d) và D23, không chỉ vào
bộ tìm kiếm). Tất cả các con số **chưa kiểm**.

**`consistentOn` có còn đúng không?** Có, **với điều kiện** phép chiếu là xấp xỉ
**trên**: nó liệt kê *mọi* gán trị của F (A3) và chỉ **bỏ hoặc nới** ràng buộc,
không bao giờ siết. Khi đó, nếu mọi gán trị đều không làm cả hai norm áp dụng thì
càng không có điểm thật nào làm vậy. Hai hệ quả:

- (b′) **mạnh hơn** (b): nó đúng ở *mọi* điểm, không cần giả thiết `valid`, nếu
  bỏ hẳn IC. `consistentOn` khi đó **không còn phụ thuộc vào `valid`**.
- Nhưng nó **kém chính xác**: một cặp chỉ xung đột ở gán trị *vi phạm* IC sẽ bị
  báo ứng viên. Đo ở 1.7: 0 cặp với bốn IC của tôi; 4 đến 14 cặp với ICX nếu bỏ
  hẳn IC; 0 nếu chiếu từng IC.

Cách an toàn là coi một ứng viên chưa nâng được là **`unknown`**, không phải
`consistentOn` (fail-closed).

**Nhân chứng cần kiểm thêm gì để là xung đột thật?** (1) một **điểm đầy đủ**
`(π, s)` thực hiện gán trị đó; (2) `valid π s = true`; (3) `Conflict` đúng tại
điểm đó — ba điều này kernel kiểm được **bằng một lần tính ở một điểm**. Việc
**tìm** điểm là không tin cậy (hợp với ADR-0020), nhưng nó đòi hỏi **dựng được
`s` từ giá trị của các fact**: điều đó chỉ tự nhiên khi S là **tích các trường
độc lập**. Nếu các atom là hàm tùy ý của S thì không có cách dựng tổng quát ngoài
quét `enum S` — đúng thứ ta muốn tránh.

**Trust base**: không thêm định nghĩa nào cần tin nếu A1 đến A8 được chứng minh.
Thêm một **quy ước** (S là tích các trường) cho `Laws`. `valid` vẫn nằm trong
trust base nhưng **chỉ ở bước nâng nhân chứng và bước loại ứng viên**, không còn
ở chính khẳng định `consistentOn` — nếu chọn bỏ hẳn IC.

#### 2.2 (b) `valid` thành danh sách ràng buộc dạng cây `Cond`

**Ý tưởng**: thay hàm mờ bằng một **danh sách** ràng buộc, mỗi cái là một cây
cú pháp với danh sách atom riêng; "điểm valid" nghĩa là mọi ràng buộc đúng.

**Cần chứng minh** (chưa kiểm):

| # | Mảnh | Dòng ước lượng |
|---|---|---|
| B1 | Định nghĩa `valid` từ danh sách; bổ đề `valid π s = true ↔ mọi ràng buộc đúng` | 15 đến 30 |
| B2 | Thêm vào validator: chỉ số atom trong ràng buộc phải hợp lệ; chứng minh `eval` không trả `none` sau validator (tái dùng `Cond.eval_isSome_of_wf`) | 40 đến 70 |
| B3 | Đổi các nơi dựng `Atoms` (`Smoke`, `Tests`) | 20 đến 40 |
| B4 | Hiển thị danh sách ràng buộc trong báo cáo thay cho (hoặc ngoài) con số `validExcluded` | 15 đến 30 |
| | **Lõi** | **≈ 90 đến 170** |
| B5 | *(tùy chọn)* đếm điểm bị loại **không cần liệt kê**, bằng cách tách các ràng buộc thành thành phần liên thông qua atom chung và nhân số đếm | 200 đến 350 |

Các định lý (a)–(f) hiện nay đều phát biểu qua `A.valid π s = true`, nên **giữ
nguyên** nếu `valid` vẫn là một hàm dẫn xuất từ danh sách. Đó là lý do công sức
lõi nhỏ.

**`consistentOn` giữ nguyên** (không đổi phát biểu). **Nhân chứng**: không cần
kiểm thêm gì ngoài hiện tại.

**Trust base** — thay đổi có nghĩa: `valid` từ "**bất kỳ hàm Bool nào**" thành "**một
danh sách hữu hạn các công thức đọc được, in ra được, có kiểm hợp lệ chỉ số**".
Người duyệt **đọc từng dòng** ràng buộc thay vì phải tin một hàm; báo cáo có thể
**liệt kê ràng buộc nào đã loại một ứng viên**. Điều còn lại: **bộ đọc** (`S →
Bool`) vẫn được tin; và một danh sách ràng buộc **quá mạnh vẫn che xung đột thật**
(ADR-0021) — chỉ là nay nhìn thấy được. Kernel **không** kiểm ràng buộc có đúng
với thực tế không.

Điều (b) **mở khóa** cho (a): chiếu từng IC (1.7) cần biết IC đọc fact nào, và
điều đó chỉ có khi IC là cây cú pháp có danh sách atom.

#### 2.3 (c) Nhóm ngưỡng thành enum với dải rời nhau

**Ý tưởng**: một trường enum cho mỗi nhóm ngưỡng (độ cồn, tuổi, giờ) thay vì
nhiều Bool.

**Cần chứng minh**: **không có gì** về tính đúng — đây là cách khai báo S của
mô-đun `Laws`, dùng kiểu hiện có. Loại trừ nhau và phủ kín **đúng theo cấu
trúc** (hàm tạo của một kiểu quy nạp rời nhau), không cần ràng buộc.

**Đo ở lát cắt này** (mục 1.7, phép thử 1):

- **Độ cồn**: enum 3 dải thay hai Bool: tiết kiệm **0,42 bit** mỗi cặp đọc dải;
  tránh **một IC** (B15 → B55); và tránh **3 đến 4 cặp co-applicable giả** khi
  `valid` mờ bị bỏ.
- **Tuổi**: mỗi vai chỉ có **một** ngưỡng (18), enum hai giá trị = Bool → **không
  thay đổi gì**. "Trẻ em", "thanh niên" không có ngưỡng trong văn bản.
- **Giờ**: S07 đã là enum 4 dải; S29 và S30 là **hai chiều khác nhau** (so với
  chương trình, so với giờ đồng hồ), không phải một nhóm ngưỡng.

Nghĩa là trong từ vựng đã đề xuất, **(c) đã được áp dụng** ở chỗ có ích (S02,
S07). Giá trị còn lại của (c) là **khi (a) được dùng**: nếu phép chiếu liệt kê
**atom Bool** thì các atom suy từ cùng một trường enum sẽ được liệt kê như độc
lập → thêm gán trị không thể xảy ra. **An toàn** (xấp xỉ trên) nhưng **kém chính
xác**, trừ khi (i) phép chiếu **biết "trường"** (thêm khoảng 100 đến 200 dòng,
chưa kiểm) hoặc (ii) có ràng buộc "đúng một" (rẻ nếu đã có (b)).

**Trust base**: bớt ràng buộc cần tin; **vẫn tin** biên của dải (≥ hay >), và việc
rượu/bia loại trừ nhau.

#### 2.4 Nếu `valid` vẫn là hàm mờ, (a) hỏng ở đâu

1. **Không chiếu được `valid`**: không biết nó đọc fact nào → buộc phải **bỏ hẳn**.
   Đo: tới **14** cặp báo động giả trong 156 (ICX) và 3 đến 4 cặp khi ngưỡng là
   Bool rời. Với bốn IC chắc chắn của tôi thì **0**.
2. **Không có bổ đề phụ thuộc cục bộ cho `valid`** (A1 chỉ chứng minh được cho
   `Cond`). Do đó `valid` không thể đánh giá trên gán trị một phần.
3. **Nâng nhân chứng đắt**: tìm một hoàn tất hợp lệ cho gán trị là tìm kiếm trên
   hộp đen — trường hợp xấu nhất quét `S × P`. Nếu `valid` loại hầu hết điểm thì
   thật sự xấu.
4. **`Scope` không sửa được**: `validExcludedOf`, `excludedPoints` buộc quét
   toàn miền (1.6). Ngoài việc bỏ con số, không có lối thoát.
5. **D23** (`coApplyPoint?`) vẫn quét toàn miền; phải viết lại trên gán trị mà
   không dùng được `valid`.
6. **`Finite S`** vẫn bị đòi bởi `scopeOf` và nâng nhân chứng; với S chung 2^33,6
   thì không dựng được.

Tóm lại: (a) **làm được** với `valid` mờ chỉ khi chấp nhận (i) bỏ hẳn IC, (ii)
bỏ các con số `Scope` dựa trên quét, (iii) không nâng nhân chứng bằng tìm kiếm.
Đó là một phiên bản **yếu hơn rất nhiều**.

#### 2.5 Bảng tóm tắt

| | (a) chiếu theo cặp | (b) IC là cây cú pháp | (c) enum dải |
|---|---|---|---|
| **Chứng minh thêm** | A1–A9 | B1–B4 (+B5 tùy chọn) | không (nếu (a) biết "trường": + ≈ 100–200) |
| **Dòng ước lượng (chưa kiểm)** | ≈ 710–1 070 | ≈ 90–170 (+ 200–350) | 0 |
| **`consistentOn` còn đúng?** | **Có**, nếu xấp xỉ trên; mạnh hơn nhưng kém chính xác | **Có**, giữ nguyên | **Có** (lựa chọn mô hình hóa) |
| **Nhân chứng cần thêm** | điểm đầy đủ valid + `Conflict` tại điểm | không | không |
| **Trust base** | không thêm định nghĩa; thêm quy ước "S là tích trường"; `valid` rút khỏi `consistentOn` nếu bỏ IC | `valid` thành danh sách đọc được; vẫn tin bộ đọc và độ đủ của IC | bớt IC; vẫn tin biên dải |
| **Rủi ro chính** | A7 (`Scope`, D23) lớn hơn dự kiến; nâng nhân chứng | quá mạnh vẫn che xung đột (nhưng nhìn thấy) | không có |
| **Giải quyết ngay chướng ngại chính?** | **Có**: mọi cặp ≤ 2^11,6 | **Không** (chỉ mở đường) | **Một phần**: −0,42 bit, bớt cặp giả |

#### 2.6 Một thay đổi nhỏ nằm ngoài ba cái trên

**Lọc cặp theo act trước khi liệt kê miền.** Hiện `check` duyệt **mọi** cặp
(946 đến 1 596) trong khi chỉ 75 đến 399 cặp cùng act. Đây là thay đổi nhỏ trong
`cands` (ước lượng 30 đến 80 dòng, **chưa kiểm**, chủ yếu sửa `mem_cands` và
`mem_of_mem_cands`). Nó giảm số cặp từ 4,0 đến 12,6 lần (trên toàn danh sách) **nhưng không đổi chi phí
mỗi cặp**, nên **một mình không đủ** (1.5).

---

### 3. Kết quả kỳ vọng trên luật này

#### 3.1 Đếm cặp đối nghịch modality

"Đối nghịch" theo `Incompatible` hiện có: nghĩa vụ × cấm, cho phép × cấm, cùng act.
Ba lớp (do tôi định nghĩa để phân loại, **không phải khái niệm của Core**):

- **có sẵn do xây dựng**: norm *cho phép* sinh ra từ chính ngoại lệ của norm *cấm* mà
  nó đứng cạnh (chỉ có ở G4 "cho phép"). Một khai báo ưu tiên một chiều sẽ giải
  quyết đúng cặp này; nó **không** là xung đột pháp lý.
- **hình thức hoặc dẫn chiếu × cấm**: nghĩa vụ "phải có cảnh báo" (12.4), "phải
  có hệ thống chặn lọc" (12.5), "phải tuân thủ" (12.1, 13.0) đặt cạnh một lệnh
  cấm quảng cáo. **Chỉ có thể là báo động giả**: các nghĩa vụ đó không buộc ai
  phải quảng cáo (E1 trong `slice1-notes.md`).
- **chéo**: norm *cho phép* (sinh từ một ngoại lệ) × một norm *cấm* **khác** trên
  cùng act.

| G1 | G4 | G7 | Cặp đối nghịch modality | … cùng áp dụng được | có sẵn do xây dựng | hình thức hoặc dẫn chiếu × cấm | chéo (cho phép × cấm khác) | Không thể cùng áp dụng |
|---|---|---|---|---|---|---|---|---|
| a | ngoại lệ | mịn | 0 | 0 | 0 | 0 | 0 | 0 |
| a | ngoại lệ | thô | 36 | 35 | 0 | 35 | 0 | 1 |
| a | cho phép | mịn | 28 | 28 | 4 | 0 | 24 | 0 |
| a | cho phép | thô | 75 | 73 | 4 | 35 | 34 | 2 |
| b | ngoại lệ | mịn | 0 | 0 | 0 | 0 | 0 | 0 |
| b | ngoại lệ | thô | 90 | 42 | 0 | 42 | 0 | 48 |
| b | cho phép | mịn | 46 | 32 | 5 | 0 | 27 | 14 |
| b | cho phép | thô | 156 | 85 | 5 | 42 | 38 | 71 |

Đọc bảng:

- **G7 mịn × G4 ngoại lệ**: **0** cặp đối nghịch — theo bảng act ở mục C, không act
  nào có cả nghĩa vụ lẫn cấm. Đúng cả hai G1.
- **G7 thô × G4 ngoại lệ**: **35** (G1 a) hoặc **42** (G1 b) cặp co-applicable,
  **tất cả là báo động giả** (hình thức × cấm). 1 cặp (G1 a) hoặc 48 cặp (G1 b)
  không thể co-applicable vì khác dải độ cồn (ví dụ 13.0 × 5.7).
- **G7 mịn × G4 cho phép**: **28** (G1 a) hoặc **46** (G1 b) cặp, trong đó **4 đến 5
  có sẵn do xây dựng**, còn lại là **chéo**: **24** (G1 a), hoặc **27** co-applicable
  và 14 không (G1 b).
- **G7 thô × G4 cho phép**: lẫn cả hai (75 hoặc 156 cặp).

Danh sách đầy đủ ở Phụ lục C (hai biến thể G1 a).

#### 3.2 24 cặp "chéo" (G1 a, cho phép, mịn) theo chiều của chồng lấn

Những cặp này **chỉ tồn tại nếu người mã hóa chọn viết ngoại lệ thành cho
phép** (G4). Tôi nhóm theo chiều chung của điều kiện:

| Chiều | Cặp | Số | Nhận định (ứng viên, chưa kiểm chứng) |
|---|---|---|---|
| **Địa điểm / thời gian** | 10.6P × {5.5, 10.1, 10.2, 10.3, 10.4, 10.5, 10.7}; 19.6P × {19.1, 19.2, 19.3, 19.4, 19.5} | 12 | **Căng thẳng ngữ nghĩa có thể thật**: nơi làm việc của đơn vị sự nghiệp công lập rất thường **đồng thời** là cơ sở y tế, giáo dục… (10.1–10.5, 10.7; 19.1–19.5), mà các khoản đó **không có** ngoại lệ "trừ địa điểm được phép kinh doanh". Nếu đọc ngoại lệ ở 10.6, 19.6 như một quyền thì nó **va chạm** với các khoản đó; nếu đọc như phạm vi thì ngoại lệ **vô hiệu** ở những nơi chồng lấn |
| **Tuổi** | 10.6P × 5.2; 19.6P × 5.3a | 2 | **Có vẻ là sản phẩm của mô hình**: lệnh cấm theo tuổi độc lập với ngoại lệ về địa điểm. Ngoại lệ không "cho phép" người dưới 18 uống |
| **Phương tiện quảng cáo** | 12.3cP × {12.3a, 12.3b, 12.3d, 13.1, 13.2}; 13.2P × {12.3a, 12.3b, 12.3c, 12.3d, 13.1} | 10 | **Phụ thuộc IC**: các cặp chỉ co-applicable nếu một quảng cáo có thể đồng thời nằm trên hai phương tiện. Với ICX ("một phương tiện") **5 trong 10** biến mất (cặp mà hai norm đều đọc hai fact trong S23–S26) |

Nghĩa là: ngay cả khi G4 chọn "cho phép", **một nửa** các cặp "chéo" là hệ quả của
mô hình một-tình-huống chứ không phải của luật.

#### 3.3 `analyze` sạch có trả `consistentOn` không?

**Có khả năng ở các biến thể (ngoại lệ, mịn)** — với điều kiện validator im lặng:
id duy nhất (kể cả các bản nhân bản G1 b), chỉ số atom hợp lệ, **mọi tham chiếu
đã nêu trong `references` có trong catalog** (các dẫn chiếu tới "pháp luật về
quảng cáo", "luật định", "quy định của Chính phủ" không phải điều khoản của luật
này: nếu ghi vào `references` mà không có trong catalog thì `.invalid`; nếu không
ghi thì phải ghi nhận ở chỗ khác là chưa mã hóa), không dùng ưu tiên nên không có
chu trình, và `Atoms` đã qua `Finite`.

**Ở các biến thể khác** kết quả sẽ là `conflict` hoặc `conditionalConflict`:
- (thô, ngoại lệ): xung đột **giả** (35 đến 42 cặp) — `check` chỉ báo **một nhân
  chứng mỗi lần chạy** (`find?`), nên người duyệt phải xử lý lần lượt, trừ khi
  tách act hay khai báo ưu tiên.
- (mịn, cho phép): ít nhất một trong 4 đến 5 cặp "có sẵn do xây dựng", rồi các cặp
  chéo ở 3.2.

**Một `consistentOn` ở (mịn, ngoại lệ) cho thấy**:

- Với 44 đến 52 norm đã mã hóa, **không có cặp cùng act nào** có hai modality khắc
  nhau cùng áp dụng được trên điểm valid (định lý (b), kernel kiểm).
- Không norm nào không đánh giá được (`Audit.unevaluable` rỗng); không chu trình
  ưu tiên (D40).
- Quy mô: các con số ở mục 1 là cỡ phép kiểm.

**Và không cho thấy**:

- **Nó rỗng về xung đột modality.** Ở biến thể này lát cắt chỉ có cấm và nghĩa vụ
  hình thức trên **act khác nhau**; `Conflict` không thể đúng cho **bất kỳ** tập
  lệnh cấm nào. Kết quả này sẽ y hệt nếu thay mọi điều kiện bằng điều kiện khác.
- Luật **nhất quán** (faithfulness): hoàn toàn chưa nói.
- Độ phủ: các khoản chưa mã hóa (5.13, 12.6, các khe ủy quyền, Điều 2) không được
  nhắc đến.
- Đúng/sai của các **biên dải**, của **`valid`**, của **việc gom act**.

#### 3.4 Các loại lỗi khác mà bộ kiểm hiện tại không bắt

Bộ kiểm hiện tại (Level 1) chỉ bắt: cùng act, modality khắc nhau, cùng áp dụng,
không có ưu tiên một chiều. Validator chỉ bắt lỗi **cấu trúc** (id trùng, chỉ số
atom, tham chiếu treo, chu trình ưu tiên, lẫn `docId`). Những loại sau, mà luật
này có thể chứa, **không được phát hiện**:

1. **Hở hoặc chồng giữa các dải ngưỡng**: Điều 5.7 (từ 15), 12.t (dưới 5,5), 13.t
   (5,5 đến dưới 15 với rượu, từ 5,5 với bia). Dải của rượu **phủ kín và không
   chồng**; của bia chỉ có hai dải nhưng 5.7 **không** nói "bia" nên bia từ 15
   độ chỉ bị hạn chế, không bị cấm. Biên (≥ hay >) và cận dưới của "có cồn" là chỗ
   người mã hóa có thể sai mà không ai thấy.
2. **Ngoại lệ vô hiệu hoặc bị vô hiệu bởi điều khác**: ngoại lệ 12.3.c (thể thao
   tiếp sóng nước ngoài) so với lệnh cấm 13.1 cho dải từ 5,5 độ; ngoại lệ 10.6 và
   19.6 ở những nơi cũng thuộc 10.1–10.5, 10.7 / 19.1–19.5 (3.2).
3. **Bất đối xứng giữa điều song song**: 10 so với 19 (khung thời gian ở 10.2,
   10.6; không có tương ứng cho 10.7).
4. **Norm không bao giờ áp dụng** (mục Should của validator, chưa làm).
5. **Trùng lặp**: 5.2 và 10.3; 5.5 với 10.2, 10.6; 5.4 và 32.3.
6. **Khác biệt thuật ngữ**: "độ cồn" (2.4) so với "nồng độ cồn" (5.6, chưa định
   nghĩa); "bán" so với "cung cấp"; ranh giới "rượu"/"bia".
7. **Phụ thuộc ngầm không được nêu**: 5.11 → Điều 15; 5.9 ↔ Điều 11; 5.12 → Điều 20.
8. **Chưa hoàn tất do ủy quyền**: 10.7, 12.3.c, 12.3.d/12.4/12.5 (qua 12.6).
9. **Cùng modality, khác chế tài** (Điều 28): hai lệnh cấm trùng nhưng hậu quả
   khác nhau — Core không mô hình chế tài.
10. **Soạn thảo không nhất quán**: "và" so với "hoặc" (5.5, 5.10, 5.12, 12.3.c);
    tiêu đề Điều 12 so với nội dung.
11. **Nhầm vai**: ai bị ràng buộc (người bán hay người mua) — Core không có chủ
    thể.
12. **Điều khoản chuyển tiếp/hiệu lực theo thời gian** (Điều 36).
13. **Xung đột với luật khác** (Level 2, ngoài phạm vi).
14. **Cùng khái niệm mở dùng khác nghĩa** ("dành cho" ở 10.3, 12.2.b, 12.3.a).

---

### 4. Khuyến nghị

#### 4.1 Thứ tự thay đổi

Mỗi bước giúp **cả hai** phương án G12 (và độc lập với G1, G4, G7), nên thứ tự
không phụ thuộc vào các quyết định đó. Độ tin cậy là **đánh giá chủ quan** của
tôi, ghi để bạn cân.

| # | Thay đổi | Vì sao đứng ở đây | Độ tin cậy |
|---|---|---|---|
| 0 | **Lọc cặp theo act trước khi liệt kê miền**; không quét `S × P` để dựng `Scope` | Nhỏ, độc lập, giảm số cặp 4,0 đến 12,6 lần; là tiền đề cho các bước sau | **Cao** (~90%) rằng cần; **trung bình** (~60%) rằng ước lượng 30–80 dòng đúng |
| 1 | **(b) IC là cây cú pháp** | Lõi nhỏ (90–170 dòng); biến `valid` thành thứ đọc được; mở khóa chiếu từng IC; không đổi định lý nào | **Trung bình đến cao** (~75%) |
| 2 | **(a) chiếu theo cặp** | **Giải quyết chướng ngại chính**: mọi cặp ≤ 2^11,6, tổng 2^11,9 đến 2^15,7 | **Cao** (~85%) rằng nó đưa lát cắt này vào ngân sách *nếu từ vựng không phình quá +3 bit trên cặp tệ nhất*; **thấp** (~35%) rằng ước lượng 710–1 070 dòng đúng (A7 là phần tôi chưa kiểm) |
| 3 | **(c) làm hướng dẫn mô hình hóa ngay** (độ cồn, các nhóm giờ); chỉ làm phép chiếu biết "trường" nếu (a) đã làm mà báo động giả vì atom Bool còn nhiều | Không tốn mã; tránh 3–4 cặp giả | **Cao** (~85%) |

**Lối đi thứ hai không sửa Core** (chỉ để cân nhắc): sinh **một mô-đun nhỏ cho mỗi
cặp** bằng pipeline và kiểm từng cái bằng `analyze` hiện có. Mỗi cặp ≤ 2^11,6 nên
bộ kiểm hiện tại đủ sức. **Cái giá**: (i) việc đánh lại chỉ số atom cho mô-đun
cặp do pipeline không tin cậy thực hiện; (ii) phải có một mảnh Lean chứng minh
rằng tập mô-đun **phủ mọi cặp cùng act** — nếu thiếu thì chính là "bỏ im lặng một
cặp" (I4); (iii) kết luận `consistentOn` **cho từng cặp** không tự suy ra kết luận
cho cả tài liệu nếu không có bổ đề nối (A1). Tôi **không khuyến nghị** lối này
như đích cuối, nhưng nó là **cách rẻ nhất để kiểm chứng giả thiết**.

**Liên hệ ADR-0020**: ADR đó kết luận rằng tìm kiếm biên dịch **không giúp gì** cho
khẳng định `consistentOn` vì nó là mệnh đề phổ quát cần kernel quét toàn miền.
Kết luận đó **đúng với toàn miền** nhưng với chiếu theo cặp thì phép quét của
kernel chỉ còn **2^11,9 đến 2^15,7 điểm** — nằm trong phạm vi đã đo (2^12 ≈ 1 giây
đến 2^16 ≈ 50 giây với vị từ rẻ). Nếu (a) được làm, nhận định "không được lợi
gì" nên được xem lại cho lát cắt này.

#### 4.2 Thí nghiệm nhỏ nhất để xác nhận hoặc bác bỏ

Giả thiết cần kiểm: **(H) phép chiếu theo cặp làm được và rẻ, và thiết kế hiện
tại không làm được cho miền mô-đun**.

1. **Rẻ nhất — chứng minh bổ đề A1 trong Lean** (khoảng 100 dòng, chưa kiểm). Nếu
   *không* chứng minh được gọn (ví dụ vì bộ đọc của `Atoms` cho phép phụ thuộc
   ngầm), (a) **thiết kế như trên là bác bỏ**. Đây là phép thử rẻ nhất vì nó
   quyết định tính khả thi trước khi viết 700 dòng.
2. **Một cặp qua bộ kiểm hiện tại** — **12.3.c × 13.2** (10,58 bit, 1 536 điểm) làm
   mô-đun hai norm với S, P riêng chỉ gồm 10 fact của nó, đo thời gian `analyze`
   qua `decide`. **Dự đoán** (từ ADR-0010, vị từ rẻ): ≈ 1 giây; nếu ≫ 7 giây thì
   chi phí mỗi điểm cao hơn tôi giả định và ngân sách ở 1.5 phải nhân lên. Đây là
   phép đo **chưa từng làm** trên `check` thật.
3. **Phản chứng cho thiết kế hiện tại** — cùng bộ kiểm trên một mô-đun có 15 bit
   (kích thước của nhóm `uong`) với 9 norm giả; dự đoán là vượt xa 50 giây (36
   cặp × 2^15). Nếu chạy được trong vài chục giây thì kết luận ở 1.5 về "không
   làm được" phải nhẹ đi.

Cả ba **không cần sửa kho mã**: thí nghiệm 1 là một file chứng minh ngoài thư
viện, 2 và 3 là file thử bỏ đi, như đã làm với negative test của audit.

#### 4.3 Điều tôi không xác minh được

- **Không chạy gì trong Lean.** Mọi chi phí thực là dự đoán từ số đo thô ở ADR-0010
  và ADR-0020.
- **Mô hình norm do tôi viết tay**; sai ở cách đọc khoản sẽ đổi F. Bảng tự kiểm
  chỉ bảo đảm nhất quán nội bộ (không đọc ngầm, không fact thừa), **không** bảo
  đảm đúng với luật.
- **Bốn IC** là của tôi và có thể thiếu; ICX là **giả định**, không phải suy ra từ
  văn bản.
- **Ước lượng số dòng chứng minh** (A1–A9, B1–B5, 2.6) **chưa kiểm**; lớn
  nhất là A7, vốn không có trong ước lượng ban đầu của tôi.
- **Văn bản của Chính phủ** và các luật được dẫn chiếu: chưa đọc.
- **"Tự tin x%"** ở 4.1 là cảm nhận chủ quan, không phải xác suất đã hiệu chỉnh.
- Tôi **không tính** tới việc `Finite` cho S trong mô-đun nhỏ có thể tự nó đắt
  trong kernel (chưa kiểm cách `decide` rút gọn các instance tích lồng nhau).

#### 4.4 Quyết định cần bạn

Không trả lời G1, G4, G7, G12; chỉ nêu **điều gì đổi** nhờ phân tích này.

1. **G12** (một S chung hay nhiều mô-đun): nếu (a) được làm thì chi phí tìm xung
   đột **không còn phụ thuộc** vào cách chia mô-đun. G12 vẫn đổi cách `Scope`
   và `Audit` được tính (1.6) và việc `Finite S` có dựng được không.
2. **G7** (độ mịn act): là nhân tố quyết định số cặp báo động giả (0 so với 35–42)
   và số cặp phải xử lý. Độ mịn **thô** buộc phải có cách khai báo ưu tiên hoặc
   tách act.
3. **G4** (ngoại lệ hay cho phép): quyết định có tồn tại cặp "chéo" ở 3.2 hay
   không. Dù chọn gì, **12 cặp địa điểm/thời gian** ở 3.2 nêu một câu hỏi pháp lý
   có thật về hiệu lực của ngoại lệ ở 10.6, 19.6 mà nên có người duyệt đọc.
4. **G1** (phạm vi Điều 12): quyết định có nhân bản norm (số cặp 75 hay 112 trở
   lên) và có nhân đôi báo động giả hay không.
5. **Có đồng ý thứ tự ở 4.1** và có chạy thí nghiệm 1 trước khi viết A2–A9 không.
6. **Có chấp nhận `consistentOn` "không phụ thuộc `valid`"** (bỏ hẳn IC, an toàn
   nhưng kém chính xác) hay muốn IC tham gia (đòi (b) trước).
7. **Có làm thêm "báo cáo mọi cặp xung đột"** thay vì chỉ nhân chứng đầu tiên —
   cần cho việc xử lý hàng chục cặp ở 3.3.

---

### Phụ lục A — Bảng norm dùng trong mô hình (G1 a, ngoại lệ, mịn)

44 norm. "Fact/tham số đọc" gồm cả điều kiện lẫn ngoại lệ. Các biến thể khác sinh
thêm: **bản nhân bản** (`'`, G1 b: gắn điều kiện dải cho dải từ 5,5 độ) và **norm
cho phép** (`P`, G4 "cho phép": ngoại lệ thành một norm cho phép cùng act, norm cấm mất
ngoại lệ).

| # | Khoản | Loại | Act (mịn) | Fact/tham số đọc (điều kiện + ngoại lệ) | Bit |
|---|---|---|---|---|---|
| 1 | 5.1 | cấm | `xui_giuc` | — | 0,00 |
| 2 | 5.2 | cấm | `uong` | S03 | 1,00 |
| 3 | 5.3 | cấm | `ban` | S04 | 1,00 |
| 4 | 5.3 | cấm | `cung_cap` | S04 | 1,00 |
| 5 | 5.3 | cấm | `khuyen_mai` | S04 | 1,00 |
| 6 | 5.4 | cấm | `lao_dong` | S05, P02 | 2,00 |
| 7 | 5.5 | cấm | `uong` | S06, S07, P01 | 4,00 |
| 8 | 5.6 | cấm | `dieu_khien` | S08, S09 | 2,00 |
| 9 | 5.7 | cấm | `qc_15` | S01, S02 | 2,58 |
| 10 | 5.8 | cấm | `tin_sai` | P03 | 1,00 |
| 11 | 5.9 | cấm | `khuyen_mai` | S02 | 1,58 |
| 12 | 5.9 | cấm | `dung_lam_qua` | S02 | 1,58 |
| 13 | 5.10 | cấm | `nguyen_lieu` | P04, P05, P06 | 3,00 |
| 14 | 5.11 | cấm | `kd_khong_phep` | S01, S10, S11 | 3,00 |
| 15 | 5.11 | cấm | `ban_may` | — | 0,00 |
| 16 | 5.12 | cấm | `kd_hang_cam` | S12, S13, P04, P05 | 4,00 |
| 17 | 5.12 | cấm | `nhap_lau` | — | 0,00 |
| 18 | 5.13 | cấm | `cam_khac` | — | 0,00 |
| 19 | 10.1 | cấm | `uong` | S14 | 1,00 |
| 20 | 10.2 | cấm | `uong` | S15, S21 | 2,00 |
| 21 | 10.3 | cấm | `uong` | S16 | 1,00 |
| 22 | 10.4 | cấm | `uong` | S17 | 1,00 |
| 23 | 10.5 | cấm | `uong` | S18 | 1,00 |
| 24 | 10.7 | cấm | `uong` | P07 | 1,00 |
| 25 | 10.6 | cấm | `uong` | S19, S20, S22 | 3,00 |
| 26 | 19.1 | cấm | `ban` | S14 | 1,00 |
| 27 | 19.2 | cấm | `ban` | S15 | 1,00 |
| 28 | 19.3 | cấm | `ban` | S16 | 1,00 |
| 29 | 19.4 | cấm | `ban` | S17 | 1,00 |
| 30 | 19.5 | cấm | `ban` | S18 | 1,00 |
| 31 | 19.6 | cấm | `ban` | S19, S20 | 2,00 |
| 32 | 12.1 | nghĩa vụ | `tuan_thu` | — | 0,00 |
| 33 | 12.2 | cấm | `qc_noi_dung_cam` | P08, P09, P10 | 3,00 |
| 34 | 12.2 | cấm | `qc_noi_dung_cam` | S32, P11 | 2,00 |
| 35 | 12.3 | cấm | `qc_o_noi` | P11 | 1,00 |
| 36 | 12.3 | cấm | `qc_o_noi` | S23 | 1,00 |
| 37 | 12.3c | cấm | `qc_o_noi` | S24, S29, S30, S31, P11, P13 | 6,00 |
| 38 | 12.3 | cấm | `qc_o_noi` | S25, P12 | 2,00 |
| 39 | 12.4 | nghĩa vụ | `canh_bao` | — | 0,00 |
| 40 | 12.5 | nghĩa vụ | `chan_loc` | S26 | 1,00 |
| 41 | 12.6 | nghĩa vụ | `chinh_phu` | — | 0,00 |
| 42 | 13 | nghĩa vụ | `tuan_thu` | S01, S02 | 2,58 |
| 43 | 13.1 | cấm | `qc_o_noi` | S01, S02, S27 | 3,58 |
| 44 | 13.2 | cấm | `qc_o_noi` | S01, S02, S25, S28 | 4,58 |

### Phụ lục B — 75 cặp cùng act (G1 a, ngoại lệ, mịn)

Cột "Loại": chữ cái đầu của modality của hai norm (c = cấm, n = nghĩa vụ; biến thể
này không có norm cho phép). "Miền" = tích số giá trị của F. "Bit nếu giữ IC" gồm cả fact của
các IC chạm vào F.

| # | Cặp | Act | Loại | Fact/tham số trong F | Bit | Miền | IC chạm | Bit nếu giữ IC |
|---|---|---|---|---|---|---|---|---|
| 1 | 5.3a × 19.6 | `ban` | c/c | S04, S19, S20 | 3,00 | 8 | — | 3,00 |
| 2 | 19.1 × 19.6 | `ban` | c/c | S14, S19, S20 | 3,00 | 8 | — | 3,00 |
| 3 | 19.2 × 19.6 | `ban` | c/c | S15, S19, S20 | 3,00 | 8 | — | 3,00 |
| 4 | 19.3 × 19.6 | `ban` | c/c | S16, S19, S20 | 3,00 | 8 | — | 3,00 |
| 5 | 19.4 × 19.6 | `ban` | c/c | S17, S19, S20 | 3,00 | 8 | — | 3,00 |
| 6 | 19.5 × 19.6 | `ban` | c/c | S18, S19, S20 | 3,00 | 8 | — | 3,00 |
| 7 | 5.3a × 19.1 | `ban` | c/c | S04, S14 | 2,00 | 4 | — | 2,00 |
| 8 | 5.3a × 19.2 | `ban` | c/c | S04, S15 | 2,00 | 4 | — | 2,00 |
| 9 | 5.3a × 19.3 | `ban` | c/c | S04, S16 | 2,00 | 4 | — | 2,00 |
| 10 | 5.3a × 19.4 | `ban` | c/c | S04, S17 | 2,00 | 4 | — | 2,00 |
| 11 | 5.3a × 19.5 | `ban` | c/c | S04, S18 | 2,00 | 4 | — | 2,00 |
| 12 | 19.1 × 19.2 | `ban` | c/c | S14, S15 | 2,00 | 4 | — | 2,00 |
| 13 | 19.1 × 19.3 | `ban` | c/c | S14, S16 | 2,00 | 4 | — | 2,00 |
| 14 | 19.1 × 19.4 | `ban` | c/c | S14, S17 | 2,00 | 4 | — | 2,00 |
| 15 | 19.1 × 19.5 | `ban` | c/c | S14, S18 | 2,00 | 4 | — | 2,00 |
| 16 | 19.2 × 19.3 | `ban` | c/c | S15, S16 | 2,00 | 4 | — | 2,00 |
| 17 | 19.2 × 19.4 | `ban` | c/c | S15, S17 | 2,00 | 4 | — | 2,00 |
| 18 | 19.2 × 19.5 | `ban` | c/c | S15, S18 | 2,00 | 4 | — | 2,00 |
| 19 | 19.3 × 19.4 | `ban` | c/c | S16, S17 | 2,00 | 4 | — | 2,00 |
| 20 | 19.3 × 19.5 | `ban` | c/c | S16, S18 | 2,00 | 4 | — | 2,00 |
| 21 | 19.4 × 19.5 | `ban` | c/c | S17, S18 | 2,00 | 4 | — | 2,00 |
| 22 | 5.3c × 5.9a | `khuyen_mai` | c/c | S02, S04 | 2,58 | 6 | — | 2,58 |
| 23 | 12.2a × 12.2b | `qc_noi_dung_cam` | c/c | S32, P08, P09, P10, P11 | 5,00 | 32 | — | 5,00 |
| 24 | 12.3c × 13.2 | `qc_o_noi` | c/c | S01, S02, S24, S25, S28, S29, S30, S31, P11, P13 | 10,58 | 1536 | IC1, IC2, IC3 | 11,58 |
| 25 | 12.3c × 13.1 | `qc_o_noi` | c/c | S01, S02, S24, S27, S29, S30, S31, P11, P13 | 9,58 | 768 | IC1, IC3 | 9,58 |
| 26 | 12.3c × 12.3d | `qc_o_noi` | c/c | S24, S25, S29, S30, S31, P11, P12, P13 | 8,00 | 256 | IC1, IC2, IC3 | 10,00 |
| 27 | 12.3b × 12.3c | `qc_o_noi` | c/c | S23, S24, S29, S30, S31, P11, P13 | 7,00 | 128 | IC1, IC3 | 8,00 |
| 28 | 12.3a × 12.3c | `qc_o_noi` | c/c | S24, S29, S30, S31, P11, P13 | 6,00 | 64 | IC1, IC3 | 7,00 |
| 29 | 12.3a × 13.2 | `qc_o_noi` | c/c | S01, S02, S25, S28, P11 | 5,58 | 48 | IC2 | 5,58 |
| 30 | 12.3b × 13.2 | `qc_o_noi` | c/c | S01, S02, S23, S25, S28 | 5,58 | 48 | IC2 | 5,58 |
| 31 | 12.3d × 13.1 | `qc_o_noi` | c/c | S01, S02, S25, S27, P12 | 5,58 | 48 | IC1, IC2 | 9,58 |
| 32 | 12.3d × 13.2 | `qc_o_noi` | c/c | S01, S02, S25, S28, P12 | 5,58 | 48 | IC2 | 5,58 |
| 33 | 13.1 × 13.2 | `qc_o_noi` | c/c | S01, S02, S25, S27, S28 | 5,58 | 48 | IC1, IC2 | 8,58 |
| 34 | 12.3a × 13.1 | `qc_o_noi` | c/c | S01, S02, S27, P11 | 4,58 | 24 | IC1 | 7,58 |
| 35 | 12.3b × 13.1 | `qc_o_noi` | c/c | S01, S02, S23, S27 | 4,58 | 24 | IC1 | 7,58 |
| 36 | 12.3a × 12.3d | `qc_o_noi` | c/c | S25, P11, P12 | 3,00 | 8 | IC2 | 4,00 |
| 37 | 12.3b × 12.3d | `qc_o_noi` | c/c | S23, S25, P12 | 3,00 | 8 | IC2 | 4,00 |
| 38 | 12.3a × 12.3b | `qc_o_noi` | c/c | S23, P11 | 2,00 | 4 | — | 2,00 |
| 39 | 12.1 × 13.0 | `tuan_thu` | n/n | S01, S02 | 2,58 | 6 | — | 2,58 |
| 40 | 5.5 × 10.6 | `uong` | c/c | S06, S07, S19, S20, S22, P01 | 7,00 | 128 | IC4 | 7,00 |
| 41 | 5.5 × 10.2 | `uong` | c/c | S06, S07, S15, S21, P01 | 6,00 | 64 | IC4 | 7,00 |
| 42 | 5.2 × 5.5 | `uong` | c/c | S03, S06, S07, P01 | 5,00 | 32 | IC4 | 6,00 |
| 43 | 5.5 × 10.1 | `uong` | c/c | S06, S07, S14, P01 | 5,00 | 32 | IC4 | 6,00 |
| 44 | 5.5 × 10.3 | `uong` | c/c | S06, S07, S16, P01 | 5,00 | 32 | IC4 | 6,00 |
| 45 | 5.5 × 10.4 | `uong` | c/c | S06, S07, S17, P01 | 5,00 | 32 | IC4 | 6,00 |
| 46 | 5.5 × 10.5 | `uong` | c/c | S06, S07, S18, P01 | 5,00 | 32 | IC4 | 6,00 |
| 47 | 5.5 × 10.7 | `uong` | c/c | S06, S07, P01, P07 | 5,00 | 32 | IC4 | 6,00 |
| 48 | 10.2 × 10.6 | `uong` | c/c | S15, S19, S20, S21, S22 | 5,00 | 32 | IC4 | 8,00 |
| 49 | 5.2 × 10.6 | `uong` | c/c | S03, S19, S20, S22 | 4,00 | 16 | IC4 | 7,00 |
| 50 | 10.1 × 10.6 | `uong` | c/c | S14, S19, S20, S22 | 4,00 | 16 | IC4 | 7,00 |
| 51 | 10.3 × 10.6 | `uong` | c/c | S16, S19, S20, S22 | 4,00 | 16 | IC4 | 7,00 |
| 52 | 10.4 × 10.6 | `uong` | c/c | S17, S19, S20, S22 | 4,00 | 16 | IC4 | 7,00 |
| 53 | 10.5 × 10.6 | `uong` | c/c | S18, S19, S20, S22 | 4,00 | 16 | IC4 | 7,00 |
| 54 | 10.7 × 10.6 | `uong` | c/c | S19, S20, S22, P07 | 4,00 | 16 | IC4 | 7,00 |
| 55 | 5.2 × 10.2 | `uong` | c/c | S03, S15, S21 | 3,00 | 8 | — | 3,00 |
| 56 | 10.1 × 10.2 | `uong` | c/c | S14, S15, S21 | 3,00 | 8 | — | 3,00 |
| 57 | 10.2 × 10.3 | `uong` | c/c | S15, S16, S21 | 3,00 | 8 | — | 3,00 |
| 58 | 10.2 × 10.4 | `uong` | c/c | S15, S17, S21 | 3,00 | 8 | — | 3,00 |
| 59 | 10.2 × 10.5 | `uong` | c/c | S15, S18, S21 | 3,00 | 8 | — | 3,00 |
| 60 | 10.2 × 10.7 | `uong` | c/c | S15, S21, P07 | 3,00 | 8 | — | 3,00 |
| 61 | 5.2 × 10.1 | `uong` | c/c | S03, S14 | 2,00 | 4 | — | 2,00 |
| 62 | 5.2 × 10.3 | `uong` | c/c | S03, S16 | 2,00 | 4 | — | 2,00 |
| 63 | 5.2 × 10.4 | `uong` | c/c | S03, S17 | 2,00 | 4 | — | 2,00 |
| 64 | 5.2 × 10.5 | `uong` | c/c | S03, S18 | 2,00 | 4 | — | 2,00 |
| 65 | 5.2 × 10.7 | `uong` | c/c | S03, P07 | 2,00 | 4 | — | 2,00 |
| 66 | 10.1 × 10.3 | `uong` | c/c | S14, S16 | 2,00 | 4 | — | 2,00 |
| 67 | 10.1 × 10.4 | `uong` | c/c | S14, S17 | 2,00 | 4 | — | 2,00 |
| 68 | 10.1 × 10.5 | `uong` | c/c | S14, S18 | 2,00 | 4 | — | 2,00 |
| 69 | 10.1 × 10.7 | `uong` | c/c | S14, P07 | 2,00 | 4 | — | 2,00 |
| 70 | 10.3 × 10.4 | `uong` | c/c | S16, S17 | 2,00 | 4 | — | 2,00 |
| 71 | 10.3 × 10.5 | `uong` | c/c | S16, S18 | 2,00 | 4 | — | 2,00 |
| 72 | 10.3 × 10.7 | `uong` | c/c | S16, P07 | 2,00 | 4 | — | 2,00 |
| 73 | 10.4 × 10.5 | `uong` | c/c | S17, S18 | 2,00 | 4 | — | 2,00 |
| 74 | 10.4 × 10.7 | `uong` | c/c | S17, P07 | 2,00 | 4 | — | 2,00 |
| 75 | 10.5 × 10.7 | `uong` | c/c | S18, P07 | 2,00 | 4 | — | 2,00 |

### Phụ lục C — Cặp đối nghịch

#### C.1 G1 a · ngoại lệ · thô (36 cặp, 35 co-applicable)

| Cặp | Act | Lớp | Cùng áp dụng được | Fact chung của hai norm |
|---|---|---|---|---|
| 12.1 (nghĩa vụ) × 12.2a (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 12.2b (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 12.3a (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 12.3b (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 12.3c (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 12.3d (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 13.1 (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.1 (nghĩa vụ) × 13.2 (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.2a (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.2a (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.2a (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.2b (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.2b (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.2b (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3a (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3a (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3a (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3b (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3b (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3b (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3c (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3c (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3c (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3d (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3d (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.3d (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 12.4 (nghĩa vụ) × 13.1 (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.4 (nghĩa vụ) × 13.2 (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.5 (nghĩa vụ) × 13.1 (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 12.5 (nghĩa vụ) × 13.2 (cấm) | `quang_cao` | hình thức × cấm | có | không có |
| 13.0 (nghĩa vụ) × 13.1 (cấm) | `quang_cao` | hình thức × cấm | có | S01, S02 |
| 13.0 (nghĩa vụ) × 13.2 (cấm) | `quang_cao` | hình thức × cấm | có | S01, S02 |
| 5.7 (cấm) × 12.1 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 5.7 (cấm) × 12.4 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 5.7 (cấm) × 12.5 (nghĩa vụ) | `quang_cao` | hình thức × cấm | có | không có |
| 5.7 (cấm) × 13.0 (nghĩa vụ) | `quang_cao` | hình thức × cấm | không | S01, S02 |

#### C.2 G1 a · cho phép · mịn (28 cặp, 28 co-applicable)

| Cặp | Act | Lớp | Cùng áp dụng được | Fact chung của hai norm |
|---|---|---|---|---|
| 10.6 (cấm) × 10.6P (cho phép) | `uong` | có sẵn do xây dựng | có | S19, S22 |
| 12.3c (cấm) × 12.3cP (cho phép) | `qc_o_noi` | có sẵn do xây dựng | có | P11, S24, S29, S30 |
| 13.2 (cấm) × 13.2P (cho phép) | `qc_o_noi` | có sẵn do xây dựng | có | S01, S02, S25 |
| 19.6 (cấm) × 19.6P (cho phép) | `ban` | có sẵn do xây dựng | có | S19 |
| 10.1 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 10.2 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 10.3 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 10.4 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 10.5 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 10.7 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 12.3a (cấm) × 12.3cP (cho phép) | `qc_o_noi` | chéo | có | P11 |
| 12.3a (cấm) × 13.2P (cho phép) | `qc_o_noi` | chéo | có | không có |
| 12.3b (cấm) × 12.3cP (cho phép) | `qc_o_noi` | chéo | có | không có |
| 12.3b (cấm) × 13.2P (cho phép) | `qc_o_noi` | chéo | có | không có |
| 12.3c (cấm) × 13.2P (cho phép) | `qc_o_noi` | chéo | có | không có |
| 12.3cP (cho phép) × 12.3d (cấm) | `qc_o_noi` | chéo | có | không có |
| 12.3cP (cho phép) × 13.1 (cấm) | `qc_o_noi` | chéo | có | không có |
| 12.3cP (cho phép) × 13.2 (cấm) | `qc_o_noi` | chéo | có | không có |
| 12.3d (cấm) × 13.2P (cho phép) | `qc_o_noi` | chéo | có | S25 |
| 13.1 (cấm) × 13.2P (cho phép) | `qc_o_noi` | chéo | có | S01, S02 |
| 19.1 (cấm) × 19.6P (cho phép) | `ban` | chéo | có | không có |
| 19.2 (cấm) × 19.6P (cho phép) | `ban` | chéo | có | không có |
| 19.3 (cấm) × 19.6P (cho phép) | `ban` | chéo | có | không có |
| 19.4 (cấm) × 19.6P (cho phép) | `ban` | chéo | có | không có |
| 19.5 (cấm) × 19.6P (cho phép) | `ban` | chéo | có | không có |
| 5.2 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |
| 5.3a (cấm) × 19.6P (cho phép) | `ban` | chéo | có | không có |
| 5.5 (cấm) × 10.6P (cho phép) | `uong` | chéo | có | không có |

<a id="mutation-experiment"></a>

## Thí nghiệm đột biến trên bản nháp mã hóa nhóm «bán / cung cấp / khuyến mại rượu, bia»

**Ngày chốt tài liệu này: 2026-10-31. Hạt giống ngẫu nhiên: `20261031`.** Tài liệu này được viết **trước khi chạy bất kỳ
đột biến nào** và **không được sửa** sau đó (kết quả đi vào `eval/mutation/results.md`). Nếu cần đổi một toán tử, một kỳ vọng
hay một chỉ số, phải thêm ghi chú *cuối* tài liệu, không viết đè.

### 0. Cái thí nghiệm này KHÔNG đo

* `conflicts_complete` (W4) đã bảo đảm: mọi cặp norm cùng act thật sự xung đột ở một điểm của miền đầy đủ **đều được liệt kê**.
  Nên «độ phủ so với định nghĩa xung đột của chính bộ kiểm» là **100% theo xây dựng** và **không** được trình bày như bằng chứng
  rằng bộ kiểm phát hiện lỗi pháp lý.
* Các đột biến là **tổng hợp** (do toán tử sinh ra, không phải lỗi thật của người mã hóa thật). Mọi con số chỉ nói về *các toán tử này
  trên bản mã hóa này*; **không nói gì** về tần suất lỗi thật trong luật thật. Không có «tỉ lệ phát hiện» tổng hợp nào được báo như tiêu đề.

Thí nghiệm chỉ đo những gì định lý **không** bao phủ:

* **(A)** lỗi *cấu trúc*: `validate`, `tableFindings`, `readerFindings` bắt được bao nhiêu và bỏ sót gì;
* **(B)** *điểm mù mô hình hóa*: lỗi người mã hóa có thể gây ra mà bộ kiểm không thấy;
* **(C)** *báo động giả do thiếu ràng buộc toàn vẹn*: xung đột được báo ở một tình huống người mã hóa coi là không thể xảy ra;
* cộng với **kiểm hồi quy**: mọi xung đột hình thức đều được tìm thấy (kỳ vọng 100%) và không có xung đột nào được báo mà kiểm toàn miền
  không xác nhận (kỳ vọng 0).

### 1. Ba bản mã hóa gốc

| Gốc | Nội dung | Kỳ vọng ở gốc |
|---|---|---|
| **B0** | `LexProof/Laws/AlcoholSale.lean` nguyên trạng: 12 norm, đều là *cấm* | `consistentOn`, 22 cặp cùng act đã kiểm, không finding |
| **B1** | B0 + một norm **tổng hợp** `SYN-P`: *cho phép*, act `khuyen_mai_ruou_bia`, điều kiện «S02 = dưới 15 độ **và** S04 = từ đủ 18 tuổi». Không có trong luật (nguồn ghi «(tổng hợp, không có trong luật)»). Điều kiện rời với 5.3-khuyen-mai (tuổi) và 5.9-i (độ cồn) | `consistentOn` (cho phép × cấm có modality khắc nhau nhưng dải rời nhau) |
| **B2** | B1 với điều kiện `SYN-P` nới thành «S04 = từ đủ 18 tuổi» (bỏ dải độ cồn) | **một** cặp xung đột hình thức: `SYN-P` × `5.9-i`, ở các điểm «đủ 18 tuổi và từ 15 độ trở lên» |

Lý do có B1 và B2: B0 chỉ gồm lệnh cấm nên mọi đột biến ngữ nghĩa trên B0 đều vô hình với mọi bộ kiểm modality (xem phiếu duyệt, mục 8). B1
cho phép đột biến dải/act tạo ra hoặc không tạo ra xung đột; B2 cho phép đo việc đột biến **che** một xung đột đã có.

### 2. Ràng buộc toàn vẹn dùng cho (C) — «ràng buộc còn thiếu»

Chỉ **một** ràng buộc, do người soạn đề xuất, chưa ai duyệt:

> **IC-A**: nếu tham số **P14** («địa điểm *dành cho* người chưa đủ 18 tuổi») đúng thì **S16** (loại cơ sở/khu vực chăm sóc, nuôi dưỡng,
> vui chơi, giải trí) phải đúng. Tức tổ hợp `P14 ∧ ¬S16` **không thể xảy ra**: «dành cho» chỉ bổ nghĩa cho một cơ sở/khu vực ở 19.3.

`valid π s = ¬P14(π) ∨ S16(s)`. Bộ kiểm hiện tại **không** dùng ràng buộc (`analyzeP` ghi `constraintsUsed = false`); ràng buộc chỉ được áp
dụng ở ground truth (a) và (b) bên dưới để tách «xung đột chỉ nằm ở tình huống bất khả thi».

### 3. Toán tử đột biến (mức dữ liệu) và kỳ vọng

Nhãn kết cục cho từng mutant (định nghĩa chính xác ở mục 5):
**detected** = bộ kiểm báo ra một kết quả khác kết quả của gốc, đúng loại và nêu tên đối tượng; **missed-invisible** = kết quả y hệt gốc;
**missed-hiding** = gốc có xung đột mà mutant không còn báo (đột biến che xung đột); **false alarm** và **unconstrained-only**: mục 5.

Mỗi toán tử lấy tối đa **6** ứng viên mỗi gốc (M2: 10), chọn ngẫu nhiên có seed từ danh sách ứng viên đã liệt kê đầy đủ; M10 liệt kê hết
(trên B0). «Ngẫu nhiên» luôn là `random.Random("20261031-<mã toán tử>-<gốc>")`.

#### Nhóm A — lỗi cấu trúc (kỳ vọng: bắt được)

| Mã | Đột biến | Kỳ vọng | Lý do |
|---|---|---|---|
| **M5** | đặt id của norm j trùng id của norm i | **detected**: `duplicateId <id>` | `validate` có `duplicateIds` |
| **M6a** | thêm `references := ["Điều 99"]` (không có trong danh mục Điều 1..36) cho một norm | **detected**: `danglingReference <norm> Điều 99` | `danglingFindings` |
| **M8b** | đặc tả bộ đọc: đổi chỉ số atom sang atom khác **trong** khoảng, nhưng giá trị vượt miền của atom mới | **detected**: `readerValueOutOfRange <bộ đọc>` | `readerFindings` |
| **M8c** | đặc tả bộ đọc: chỉ số atom **ngoài** khoảng | **detected**: `readerAtomOutOfRange <bộ đọc>` | `readerFindings` |
| **M8e** | `Cond.sit i`/`param i` trong một norm đổi sang chỉ số **ngoài** danh sách bộ đọc | **detected**: `atomIndexOutOfRange <norm>` | `malformedFindings` (`Norm.wf`) |
| **M9b** | hai norm đặt `overrides` lẫn nhau (chu trình hai đỉnh) | **detected**: `priorityCycle` cho cả hai | `cycleFindings` |
| **M9c** | `overrides` trỏ tới id không tồn tại | **detected**: `unknownOverride <norm> <đích>` | `unknownOverrideFindings` |
| **M11a** | bảng: hai atom trùng tên | **detected**: `duplicateAtomName` | `tableFindings` |
| **M11b** | bảng: một atom enum không có dải nào | **detected**: `emptyDomain <atom>` | `tableFindings` |
| **M11c** | bảng: chuỗi nguồn rỗng (atom hoặc dải) | **detected**: `emptyAtomSource`/`emptyBandSource` | `tableFindings` |
| **M11d** | bảng: hai dải cùng nhãn trong một atom | **detected**: `duplicateBandLabel` | `tableFindings` |

Phần kiểm này còn có hai kỳ vọng phụ: một finding **nêu đúng** đối tượng bị đột biến (không chỉ «có finding»), và **không** có finding
thừa nào ngoài những cái được dự đoán.

#### Nhóm B — điểm mù mô hình hóa (kỳ vọng: bộ kiểm không thấy, trừ khi nó tình cờ tạo ra xung đột hình thức)

| Mã | Đột biến | Kỳ vọng | Lý do |
|---|---|---|---|
| **M1** | đổi modality của một norm sang *nghĩa vụ* hoặc *cho phép* | **detected** nếu act của norm có norm cùng act, modality khắc nhau, không được giải quyết bằng ưu tiên, và điều kiện cùng đúng ở một điểm; ngược lại **missed-invisible** | xung đột hình thức chỉ cần cùng act + khắc nhau + cùng áp dụng. Norm một mình trên act (`cung_cap`, `dung_...lam_qua`, `bán bằng máy`) không bao giờ lộ ra |
| **M2** | thêm một norm modality **đối** (nghĩa vụ hoặc cho phép) trên một act có sẵn, điều kiện là một biểu thức ngẫu nhiên (1–2 bộ đọc lấy từ `rS`/`rP`, nối VÀ/HOẶC, có thể phủ định) | **detected** nếu điều kiện giao với điều kiện một norm cấm cùng act; ngược lại **missed-invisible** | như M1; điều kiện ngẫu nhiên thường giao nên phần lớn là detected, phần còn lại cho biết cỡ điểm mù |
| **M3** | bỏ ngoại lệ (chỉ 19.6 có ngoại lệ) | **missed-invisible** ở B0/B1; ở B2 cũng vậy | mọi norm trong nhóm là cấm; 19.6 không có đối tác khắc modality |
| **M4** | nới / đổi / thu hẹp tập dải mà một điều kiện kiểm: **nới** = bộ đọc dải → «dải HOẶC dải còn lại» (luôn đúng); **đổi** = sang dải còn lại (sai ranh giới); **thu hẹp** = bộ đọc dải → `ff` | B0: **missed-invisible** (không có đối tác). B1: **detected** với *nới* hoặc *đổi* nếu tạo giao với norm khắc modality (`SYN-P` ↔ 5.3-khuyen-mai, 5.9-i); *thu hẹp* **missed-invisible** (thu hẹp không thể tạo xung đột mới). B2: *thu hẹp*/*đổi* điều kiện của `SYN-P` có thể **missed-hiding** | ranh giới sai chỉ lộ ra nếu nó làm hai điều kiện giao nhau |
| **M7a** | đổi act của một norm sang một act **đã có** khác | B0: **missed-invisible** (đều là cấm). B1/B2: **detected** nếu norm (hoặc `SYN-P`) nay chung act với norm khắc modality có điều kiện giao | gộp act mịn → thô |
| **M7b** | đổi act của một norm sang một act **mới** | B0/B1: **missed-invisible**. B2: **missed-hiding** nếu norm đổi act là `SYN-P` hoặc `5.9-i` | tách act che xung đột; bộ kiểm không biết hai act «đáng ra giống nhau» (ADR-0004) |
| **M8a** | đặc tả bộ đọc: đổi chỉ số atom sang atom khác **trong** khoảng, giá trị cũng trong miền | **missed-invisible** (hoặc detected nếu tình cờ tạo xung đột hình thức) | bộ đọc đọc sai atom mà vẫn hợp lệ: bộ kiểm không biết nghĩa |
| **M8d** | `Cond.sit i` trong một norm đổi sang chỉ số bộ đọc khác **trong** khoảng | như M8a | như M8a |
| **M9a** | thêm một cạnh ưu tiên hợp lệ (norm A `overrides` norm B) | B0/B1: **missed-invisible** (không có xung đột để giải quyết). B2: **missed-hiding** nếu cặp (A,B) là cặp xung đột `SYN-P` × `5.9-i` | ưu tiên một chiều làm `resolved = true` nên cặp không còn bị báo (đúng theo thiết kế, ADR-0013); đo xem việc này lặng lẽ cỡ nào |

#### Nhóm C — báo động giả do thiếu ràng buộc

| Mã | Đột biến | Kỳ vọng | Lý do |
|---|---|---|---|
| **M10a** | thêm norm `Z` (cho phép hoặc nghĩa vụ) act `ban_ruou_bia`, điều kiện `P14 ∧ ¬S16 ∧ X` với `X` lần lượt là điều kiện của 19.1, 19.2, 19.4, 19.5, 19.6 | **detected** (xung đột hình thức) **và** mọi cặp được báo là **unconstrained-only**: mọi điểm xung đột đều vi phạm IC-A | `Z` chỉ áp dụng ở vùng `P14 ∧ ¬S16` mà IC-A loại. Toàn bộ xung đột của `Z` nằm ở tình huống bất khả thi |
| **M10b** | như M10a nhưng bỏ vế `P14 ∧ ¬S16` (điều kiện chỉ `X`) | **detected** và các cặp được báo có điểm xung đột **hợp lệ** theo IC-A (không phải unconstrained-only) | đối chứng: cùng cấu trúc, xung đột nằm ở tình huống có thể xảy ra |

#### Nhóm D — đối chứng lành (kỳ vọng: im lặng)

| Mã | Đột biến | Kỳ vọng |
|---|---|---|
| **C1** | đổi id của một norm sang một id **mới, duy nhất** | kết quả như gốc; mọi finding hay xung đột thừa là **false alarm** |
| **C2** | thêm `references := ["Điều 5"]` (có trong danh mục) | không finding; finding thừa là **false alarm** |
| **C3** | đảo thứ tự hai norm trong danh sách | kết quả như gốc (cùng tập cặp xung đột theo id) |

### 4. Ground truth — tính hai cách độc lập, so sánh trước khi tính bất kỳ tỉ lệ nào

* **(a) Lean, miền đầy đủ.** Với từng mutant, liệt kê **mọi** `(π, s)` của hai bảng bằng `Finite.enum` và gọi `Internal.isConflictAt` của bộ kiểm
  hiện có (cùng `analyze`) cho mọi cặp vị trí `i < j`; ghi tập cặp có ít nhất một điểm xung đột. Làm hai lần: `valid` mặc định (không ràng buộc) và
  `valid := IC-A`. Cũng ghi `analyze` (kết quả đầu tiên) và `validate`/`tableFindings`/`readerFindings`.
* **(b) Python, cài lại độc lập** từ định nghĩa trong `LexProof/Core/Norm.lean`, `Core/AtomTable.lean`, `Verify/Conflict.lean`, `Verify/Validate.lean`,
  `Verify/ProjectedCheck.lean` (không gọi Lean): `Cond.eval` ba trị (`none` khi chỉ số ngoài khoảng), `applies = cond ∧ ¬(∨ ngoại lệ)`,
  `Incompatible`, `resolved` là XOR, bộ đọc `s.vs.getD i 0 == v`, miền = tích các miền atom; cùng tập finding (khóa chuẩn hóa) và cùng tập cặp xung đột.
* **(c) `analyzeP`** (đã có định lý): tập cặp trong các hit và tập finding.

Mọi bất đồng giữa (a), (b), (c) — tập finding, tập cặp không ràng buộc, tập cặp có ràng buộc — là một **FINDING** và được báo **trước hết**, kèm mutant.
**Quy tắc dừng**: nếu bản Python không khớp được với Lean trên bản mã hóa **chưa đột biến** (B0, B1, B2), dừng và báo sự khác biệt.

### 5. Chỉ số (đếm, không có tỉ lệ tổng)

Với mỗi toán tử và mỗi nhóm (A, B, C, D), bảng gồm: **n**, **detected**, **missed-invisible**, **missed-hiding**, **false alarm**,
**unconstrained-only**, **bất đồng**, **kỳ vọng sai** (mutant mà kết cục thực khác kỳ vọng ở mục 3).

Định nghĩa chính xác:

* **detected** — Nhóm A: `analyzeP` trả `.invalid` và có finding đúng loại **nêu đúng đối tượng bị đột biến**. Nhóm B/C: `analyzeP` trả
  `.invalid` hoặc `.conflicts` mà tập cặp xung đột **có phần không có ở gốc** (xung đột mới).
* **missed-invisible** — kết quả của `analyzeP` giống hệt gốc (cùng tập finding rỗng, cùng tập cặp xung đột).
* **missed-hiding** — gốc có cặp xung đột mà mutant không còn (cặp biến mất mà `analyzeP` không có finding nào).
* **unconstrained-only** — số cặp xung đột `analyzeP` báo mà **mọi** điểm xung đột của cặp đều vi phạm IC-A (nghĩa là kiểm có ràng buộc không còn
  xung đột ở cặp đó). Tính trên mọi mutant có `.conflicts`, không chỉ M10.
* **false alarm** — (i) mutant ở nhóm D mà bộ kiểm báo finding/xung đột thừa; hoặc (ii) mutant mà **mọi** cặp xung đột `analyzeP` báo đều
  unconstrained-only.
* **bất đồng** — chênh lệch giữa (a), (b), (c) (mục 4).
* **kỳ vọng sai** — kết cục thực ≠ kỳ vọng ở mục 3 (tính theo luật kỳ vọng của từng toán tử; mutant «detected nếu điều kiện giao» được đối chiếu với
  ground truth (a)).

**Kiểm hồi quy** (mọi mutant không `.invalid`): (1) tập cặp trong hit của `analyzeP` = tập cặp xung đột không ràng buộc của (a) — kỳ vọng bằng nhau 100%;
(2) số cặp được báo mà (a) không xác nhận — kỳ vọng 0.

**Thời gian**: ms mỗi mutant của `analyzeP` (trung vị, lớn nhất), đo trong trình thông dịch Lean (`lake env lean --run`), **không** phải kernel —
chỉ để thấy cỡ; không so sánh được với số đo `decide +kernel`.

### 6. Quy trình và tệp

`eval/mutation/`: `gen_mutants.py` (sinh mutant từ seed, ghi `mutants.csv` và `Run.lean`), `reference.py` (bản Python (b)), `run_all.py`,
`results.csv`, `README.md`. Cách chạy: `python eval/mutation/run_all.py` (gọi `lake env lean --run eval/mutation/Run.lean`).
Các tệp Lean là tệp thử bỏ đi, **không** thuộc thư viện và không được `LexProof.lean` import.

### 7. Điều kỳ vọng sẽ lộ ra (đặt trước để khỏi chọn lọc sau)

* Nhóm A: tôi kỳ vọng **tất cả** detected và không có finding thừa; nếu không, đó là phát hiện.
* Nhóm B: tôi kỳ vọng phần lớn mutant ở B0 là **missed-invisible** (điểm mù lớn do mọi norm là cấm); ở B1/B2 một phần detected nhờ xung đột hình thức;
  M7b và M9a ở B2 là **missed-hiding**; M8a/M8d là điểm mù thuần túy.
* Nhóm C: M10a tất cả **unconstrained-only**; M10b không.
* Nhóm D: không false alarm.
* Không có bất đồng (a)/(b)/(c). Nếu có, đó là ưu tiên số một.

<a id="mutation-level2"></a>

## Thí nghiệm đột biến cho phần Level 2 (S1–S3)

**Ngày chốt: 2026-11-30.** Viết **trước khi chạy**; không sửa sau khi chạy. Kết quả ghi ở `docs/experiments.md#mutation-level2-results`.

### Câu hỏi

Phần Level 2 (`Core/Doc.lean`, `Verify/{Timeline,Delegation,Fill,Resolve,Standing}.lean`, các module `Laws/Level2*.lean`) chỉ mới được
kiểm bằng định lý về chính định nghĩa của nó và các ca thử do chính AI viết. Câu hỏi: nếu cố ý làm sai **mã** hoặc **dữ liệu**, bộ
định lý và ca thử hiện có có bắt được không? Mỗi đột biến «sống sót» là một chỗ chưa được kiểm.

### Cách làm

- Mỗi đột biến là **một** thay thế chuỗi chính xác trong **một** tệp (phải khớp đúng một lần, nếu không thì đột biến không hợp lệ).
- Sau khi thay: chạy `lake build` trên các mục tiêu ghi trong bảng. **Bị bắt** = build thất bại. Ghi tệp chứa lỗi đầu tiên:
  - lỗi trong chính tệp bị đột biến = **bị chứng minh bắt** (một chứng minh không còn đúng);
  - lỗi ở tệp khác = **bị ca thử/định lý bên dưới bắt**.
- Khôi phục tệp gốc sau mỗi đột biến (ghi lại nội dung gốc, không dùng git). Cuối thí nghiệm `git status` phải sạch.
- Không đổi đột biến, mục tiêu hay kỳ vọng sau khi chạy. Đột biến sống sót **không** được che bằng cách sửa ca thử trong lúc chạy;
  ca thử mới (nếu có) thêm sau, ở một commit riêng.

### Đột biến

Mục tiêu mặc định `T` = `LexProof.Verify.TimelineTests LexProof.Verify.DelegationTests LexProof.Verify.ResolveTests
LexProof.Laws.Level2Alcohol LexProof.Laws.Level2Delegation LexProof.Laws.Level2C24`.

| Mã | Tệp | Lỗi cố ý | Kỳ vọng của người soạn |
|---|---|---|---|
| C1 | `Core/Doc.lean` | ngày bắt đầu khoảng: `≤` thành `<` (lệch một ngày ở đầu) | bị bắt (`c24_first_day`) |
| C2 | `Core/Doc.lean` | ngày kết thúc khoảng: hết hiệu lực từ ngày `until` thành từ ngày sau đó | bị bắt (`c24_after`) |
| C3 | `Core/Doc.lean` | `covers` bỏ quan hệ «chứa»: tạm ngừng một điều không còn phủ các khoản | bị bắt (`sunset_back`) |
| C4 | `Core/Doc.lean` | `repeals` bỏ qua ngày: luôn chặn | bị bắt (`TimelineTests`) |
| C5 | `Core/Doc.lean` | `Date.valid` không kiểm ngày tối đa của tháng | bị bắt (`TimelineTests`, 29/02/2026) |
| C6 | `Verify/Resolve.lean` | M1 đảo chiều: bậc thấp hơn thắng | bị bắt |
| C7 | `Verify/Resolve.lean` | M2 đảo chiều: văn bản ban hành trước thắng | bị bắt |
| C8 | `Verify/Resolve.lean` | M4a bỏ kiểm lĩnh vực loại trừ | bị bắt (`ResolveTests`) |
| C9 | `Verify/Resolve.lean` | M4a bỏ kiểm cửa sổ thời gian của trao quyền | bị bắt (`ResolveTests`) |
| C10 | `Verify/Resolve.lean` | ưu tiên không căn cứ (M4b) tự quyết thay vì cho X4 | bị bắt |
| C11 | `Verify/Standing.lean` | bỏ kiểm «văn bản tác động có căn cứ là văn bản trao quyền» | bị bắt |
| C12 | `Verify/Standing.lean` | cách đọc `strict` cho quan hệ không được trao quyền có hiệu lực | bị bắt (`c24_table`) |
| C13 | `Verify/Delegation.lean` | đơn vị nhận không cần đang có hiệu lực | bị bắt (`timeline_eq`, 2020-01-01) |
| C14 | `Verify/Delegation.lean` | bỏ kiểm sai cơ quan ban hành (X6) | bị bắt (`DelegationTests`) |
| C15 | `Verify/Fill.lean` | phép thay atom không đi vào bên trong `not` | bị bắt (chứng minh `eval_subst`) |
| C16 | `Verify/Timeline.lean` | validator bỏ kiểm khoảng hiệu lực rỗng | bị bắt (`TimelineTests`) |
| D1 | `Laws/Level2Alcohol.lean` | Nghị quyết 66.18 hết hiệu lực từ 28/02/2027 thay vì 01/3/2027 (đọc sai «đến hết ngày») | bị bắt |
| D2 | `Laws/Level2Alcohol.lean` | tạm ngừng nhánh (ii) thay vì nhánh (i) của khoản 11 | bị bắt |
| D3 | `Laws/Level2Alcohol.lean` | Nghị quyết 66.18 ghi bậc 2 thay vì 5 | bị bắt (`c24_table`: hết khác biệt giữa các cách đọc) |
| D4 | `Laws/Level2C24.lean` | trao quyền cho «Thủ tướng Chính phủ» thay vì «Chính phủ» | bị bắt |
| D5 | `Laws/Level2C24.lean` | căn cứ ghi sai văn bản (Nghị quyết 66.18 căn cứ chính nó) | bị bắt |
| D6 | `Laws/Level2Delegation.lean` | chỗ giao Điều 12 khoản 6 thiếu atom cảnh báo | **không chắc** |
| D7 | `Laws/Level2Delegation.lean` | Nghị định 24/2020 có hiệu lực từ 01/01/2020 | bị bắt (`timeline_eq`) |
| D8 | `Laws/Level2Delegation.lean` | Điều 5 khoản 3 của nghị định đưa atom cảnh báo vào chỗ giao Điều 12 khoản 3 điểm c | bị bắt (X6 xuất hiện) |
| D9 | `Laws/Level2Fill.lean` | điều kiện điền ngoại lệ 18–21 giờ bỏ «phát sóng trực tiếp» | bị bắt (`cases_pass`, ca F1b); mục tiêu thêm `LexProof.Laws.Level2Fill` |

### Không đo

- Tỉ lệ phát hiện lỗi thật của người mã hóa: đột biến là tổng hợp, do người soạn chọn. Không báo một con số tổng làm kết luận.
- Độ trung thực của dữ liệu với văn bản: đó là việc của người duyệt (phiếu `data/level2/`).

<a id="mutation-level2-results"></a>

## Kết quả thí nghiệm đột biến Level 2

Kế hoạch: `docs/experiments.md#mutation-level2` (commit `9329741`, trước khi chạy). Script: `eval/mutation-level2/run.py`. Log từng đột biến:
`eval/mutation-level2/logs/`. Chạy 2026-11-30.

### Diễn biến (ghi đủ, kể cả lần hỏng)

1. **Lần chạy đầu** (`results.tsv`): 16 đột biến mã có kết quả bình thường; **9 đột biến dữ liệu D1–D9 ghi «bị bắt» trong 0 giây,
   không có tệp lỗi**. Một build sạch của module dữ liệu mất khoảng 50 giây, nên kết quả D1–D9 lần này **không hợp lệ**: lệnh build
   hỏng vì lý do khác, không do đột biến. Script lần đầu không lưu log nên không biết lý do.
2. Thêm việc lưu log vào script (danh sách đột biến và kỳ vọng không đổi). Lần thêm đầu có lỗi cú pháp do người soạn; không đột biến
   nào chạy, mọi tệp giữ nguyên. Sửa lỗi.
3. **Chạy lại có log**: C1, C2, C16, D1–D9 (`results-rerun1.tsv`), rồi C3–C15 (`results-rerun.tsv`). Mọi kết quả dưới đây lấy từ
   hai lần chạy lại này, mỗi dòng có log.
4. Sau mỗi lần, `git status` của `LexProof/` sạch.

### Kết quả: 25/25 đột biến bị bắt

| Cách bị bắt | Đột biến |
|---|---|
| ca thử chung (`*Tests.lean`) | C3, C4, C5, C8, C11, C12, C14, C16 |
| định lý đặc tả (L2-c, `mem_dangling_iff`, `withM4b_disagree`) gãy vì phát biểu không còn đúng | C6, C7, C10, C13 |
| định lý ghi kết quả cụ thể của module `Laws` | C15 (`Level2Fill`), D1–D9 |
| chỉ chứng minh gãy về hình thức (dạng biểu thức đổi, không phải định lý sai) | C1, C2 (`containsKey_congr`), C9 (`resolve_congr`) |

So với kỳ vọng đăng ký trước: mọi kỳ vọng «bị bắt» đều đúng; D6 (kỳ vọng «không chắc») bị bắt bởi `delegations_valid`/`timeline_eq`
của `Level2Delegation`.

### Kiểm tra phụ, ngoài kế hoạch: C1, C2, C9

Ba đột biến ở dòng cuối bảng bị bắt chỉ vì một chứng minh gãy về hình thức, nên build dừng trước khi ca thử chạy. Kiểm tra phụ: cài
đột biến, tạm thay chứng minh gãy bằng `sorry` (chỉ trong lúc kiểm, không vào kho, không qua audit), build các mục tiêu thử:

| Đột biến | Bị bắt bởi |
|---|---|
| C1 (đầu khoảng lệch một ngày) | `Level2Alcohol` `c24_first_day` (dòng 85) — **chỉ** một định lý dữ liệu, không có ca thử chung |
| C2 (cuối khoảng lệch một ngày) | `TimelineTests` (dòng 56) và `ResolveTests` (dòng 92) |
| C9 (bỏ kiểm thời hạn trao quyền) | `ResolveTests` (dòng 79, ca «trao quyền đã hết hạn») |

Việc tiếp theo, commit riêng: thêm ca thử chung cho ngày đầu và ngày cuối của khoảng (C1 hiện chỉ dựa vào dữ liệu C24).

### Thí nghiệm này KHÔNG cho thấy

- **Dữ liệu đúng với luật.** D1–D9 bị bắt vì module đã khóa kết quả hiện tại thành định lý: bắt được **thay đổi**, không bắt được **sai
  từ đầu**. Nếu một ngày hay một quan hệ đã sai khi nhập, định lý cũng khóa đúng cái sai đó. Độ trung thực chỉ kiểm được bằng người duyệt
  các phiếu `data/level2/`.
- **Tỉ lệ phát hiện lỗi thật.** 25 đột biến do chính người viết mã chọn, có biết ca thử nào tồn tại; không báo «100%» như một kết luận.
- **Lỗi cùng chiều ở cả định nghĩa và ca thử** (ví dụ cùng hiểu sai một quy tắc): ca thử do cùng một người viết nên không bắt được.
  Đó là việc của bộ ca có nhãn độc lập (`docs/review/phieu-level2-dot1.md`).

<a id="known-defects"></a>

## Bộ «mâu thuẫn đã biết»: kiểm LexProof bằng lỗi người khác đã chỉ ra

Lập 2026-12-11 (AI soạn, **chưa ai kiểm**). Mục đích: đo khả năng tìm lỗi của LexProof bằng một đáp án **độc lập** với người làm
repo: các chỗ mâu thuẫn trong **một** văn bản đã được công bố (bài tạp chí luật, báo cáo rà soát của cơ quan nhà nước, văn bản
sửa đổi nêu lý do). Kết quả trên Luật 44 hiện chỉ cho thấy «không có mâu thuẫn» trên phần gần như rỗng; mâu thuẫn tìm được
đến giờ đều là mâu thuẫn tự gieo (`eval/mutation/`, `eval/entailment/`).

### Cách làm

1. Thu thập ứng viên, mỗi ứng viên có: văn bản, các điều khoản bị nói là mâu thuẫn, câu trích của nguồn, đường dẫn, ngày.
2. Một người học luật kiểm từng ứng viên (nguồn có thật, đúng văn bản đang có hiệu lực khi nguồn viết, đúng điều khoản).
3. Phân loại theo mô hình của LexProof:
   - **D (deontic, Level 1):** hai quy định cấm / bắt buộc / cho phép cùng một việc trong cùng tình huống, không có ưu tiên.
     LexProof phải tìm ra: đây là phép đo chính (tỉ lệ tìm lại).
   - **R (dẫn chiếu, Level 1):** dẫn chiếu tới điều khoản không có hay sai. LexProof có kiểm dẫn chiếu treo.
   - **S (lỗi soạn thảo, FR14):** quy định không bao giờ áp dụng, quy định bị quy định khác che hết, ngoại lệ không bao giờ xảy ra.
   - **X (Level 2):** mâu thuẫn giữa hai văn bản. Để dành cho Level 2.
   - **N (ngoài mô hình):** định nghĩa không khớp, thang chế tài không hợp lý, chính sách. LexProof không nhằm tìm loại này;
     đếm để báo cáo tỉ lệ loại lỗi nằm ngoài mô hình (một kết quả trung thực, không phải thất bại).
4. Với mỗi ứng viên loại D, R, S: mã hóa đúng các điều khoản liên quan (qua quy trình thường: bảng thuật ngữ, dịch, duyệt), chạy
   LexProof, ghi «tìm thấy / không tìm thấy / không mã hóa được (lý do)». Không sửa mã hóa sau khi biết kết quả.

### Ứng viên đã thu (lượt tìm đầu, 2026-12-11)

| # | Văn bản | Điều khoản | Nguồn nói gì | Loại dự kiến | Nguồn |
|---|---|---|---|---|---|
| K1 | Bộ luật Hình sự 2015 | Điều 8 khoản 1 với Điều 9, 10, 11, 20 | Điều 8 nói tội phạm do người hoặc pháp nhân thương mại thực hiện; các điều về lỗi, phân loại chỉ nói về cá nhân | N | tapchitoaan.vn, «Vướng mắc trong xử lý trách nhiệm hình sự của pháp nhân thương mại phạm tội» |
| K2 | Bộ luật Hình sự 2015 | Điều 78 khoản 1 | «mâu thuẫn ngay trong nội tại của điều luật»: đình chỉ hoạt động khi gây thiệt hại tính mạng nhưng lại nói «có khả năng khắc phục» | N | như trên |
| K3 | Bộ luật Hình sự 2015 | Điều 80 với Điều 78 | hình phạt bổ sung (cấm kinh doanh) nặng hơn hình phạt chính (đình chỉ có thời hạn) | N | như trên |

Nhận xét sau lượt tìm đầu: báo chí và cơ quan nhà nước khẳng định có «quy định mâu thuẫn ngay trong cùng một văn bản» (ví dụ
phỏng vấn TS. Phan Chí Hiếu, Báo Pháp luật Việt Nam, 24/3/2025), nhưng **ví dụ cụ thể có ghi điều khoản thì hiếm**, và các ví dụ
tìm được đều thuộc loại N. Mâu thuẫn loại D có ghi điều khoản cần tìm có hệ thống hơn: Tạp chí Nghiên cứu lập pháp, Tạp chí
Tòa án nhân dân, Tạp chí Dân chủ và Pháp luật, báo cáo rà soát theo Nghị quyết 206/2025/QH15, và chính các nghị quyết 66.x
(nêu «vướng mắc» của từng điều luật). Việc này cần một người học luật; AI chỉ làm lượt lọc đầu.

### Lượt tìm có hệ thống và lần chạy đầu (2026-12-16)

Thêm 16 ứng viên K4–K19, có nguồn và số điều khoản; 9 ca loại D đã mã hóa và chạy: [eval/known/README.md](../eval/known/README.md) (quy
tắc mã hóa và dự đoán commit trước khi chạy; AI mã hóa, **chưa ai duyệt**, và không phải phép đo mù). Theo đúng chữ luật, Lean tìm lại
**1/8** ca (ca thứ chín không có đủ chữ luật). Sáu ca cần thêm một cách đọc mà luật không viết ra, và cả sáu đều bị đánh dấu «rỗng về xung
đột modality»; một ca (K6) chữ luật không mâu thuẫn vì có sẵn ngoại lệ mà người nêu không nhắc tới. K4 là ca mạnh nhất: báo nêu năm 2023,
Nghị định 111/2025 sửa đúng khoản đó.

### Nguồn nên tìm tiếp (lượt tìm thứ hai, 2026-12-11)

- **Báo cáo giải trình, tiếp thu, chỉnh lý dự thảo luật** (Ủy ban thường vụ Quốc hội, đoàn đại biểu Quốc hội, cơ quan soạn thảo):
  ghi thẳng ý kiến kiểu «khoản X không thống nhất với khoản Y Điều Z» và cách đã sửa. Vì cả **dự thảo** lẫn **bản thông qua** đều
  công khai, đây là đáp án có ghi điều khoản: chạy LexProof trên dự thảo và xem nó có tìm ra đúng chỗ người góp ý đã chỉ, rồi
  kiểm bản thông qua không còn chỗ đó. Ví dụ tìm được: báo cáo giải trình dự thảo Luật Viễn thông (sửa đổi), dự thảo Luật Nhà giáo;
  chưa đọc, chưa biết có ca loại D không.
- Tạp chí Nghiên cứu lập pháp (lapphap.vn), Tạp chí Tòa án nhân dân, Tạp chí Dân chủ và Pháp luật: bài «bất cập» thường trích
  điều khoản; phần lớn là loại N hoặc X, cần lọc.
- Báo cáo rà soát theo Nghị quyết 206/2025/QH15 và các nghị quyết 66.x: phần lớn là X (giữa văn bản), dành cho Level 2.

### Ứng viên AI tự nhận ra khi đọc (KHÔNG phải đáp án độc lập)

Ghi riêng để không lẫn với phần trên: đây là giả thuyết của người làm repo, dùng để thử công cụ, không dùng để đo.

| # | Văn bản | Điều khoản | Giả thuyết |
|---|---|---|---|
| A1 | Luật 91/2025/QH15 | Điều 4 khoản 5 với Điều 14 khoản 2 | bên kiểm soát «phải kịp thời thực hiện» yêu cầu của chủ thể, nhưng «không thực hiện» yêu cầu xóa, hủy trong các trường hợp Điều 19 |
| A2 | Nghị định 105/2017/NĐ-CP | Điều 5 khoản 1, 2 với Điều 17 khoản 1 | rượu phải được công bố hợp quy / phù hợp an toàn thực phẩm trước khi lưu thông (không có ngoại lệ ở Điều 5), nhưng người nấu rượu thủ công bán để chế biến lại «không bắt buộc phải công bố chất lượng» |
| A3 | Nghị định 105/2017/NĐ-CP | Điều 18 khoản 2 điểm b với Điều 30 khoản 1 | thương nhân phân phối được bán rượu cho phân phối, bán buôn, bán lẻ…; nhưng rượu bán thành phẩm nhập khẩu «chỉ được bán» cho doanh nghiệp sản xuất công nghiệp (có thể là quy định riêng thắng quy định chung) |

### Liên quan

Một sản phẩm trong nước (trợ lý ảo CLS, vjst.vn 23/6/2025) quảng bá khả năng so «giữa các điều khoản trong cùng một văn bản để
phát hiện mâu thuẫn nội tại», dùng AI; chưa thấy công bố phương pháp hay số đo. Cần ghi vào khảo sát liên quan (`research.md#related-work`).
