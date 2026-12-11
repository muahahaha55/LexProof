# LexProof — Ma trận truy vết và bảng khẳng định

Tài liệu này trả lời hai câu hỏi: **mỗi yêu cầu được hiện thực ở đâu**, và
**mỗi khẳng định của hệ thống dựa trên bằng chứng gì** — kèm phần quan trọng
hơn: **bằng chứng đó *không* bao phủ cái gì**.

Nguồn: [requirements.md](requirements.md), [design-core.md](design-core.md),
[decisions/](decisions/README.md).

---

## 1. Ma trận truy vết

Cột **Lean** ghi khai báo thật trong code; `—` nghĩa là chưa có.

### 1.1 Yêu cầu chức năng

| YC | Phần tử thiết kế | Khai báo / định lý Lean | Test / eval | Trạng thái |
|---|---|---|---|---|
| FR1 | Tier 1 Segmenter | `pipeline/segment.py`; `Core/ClauseRef.lean` (tham chiếu có cấu trúc) | `pipeline/tests/test_segment.py` (S1, S2, S3, S5, bản hỏng); `ClauseRef.render_parse_allRefs` | **Partial** — một văn bản; chưa phân giải tham chiếu giữa các điều |
| FR2 | Tier 1 Glossary; [ADR-0004](decisions/0004-act-as-opaque-glossary-id.md) | `Act` (kiểu đích) | — | Planned |
| FR3 | Tier 2 Translator; lược đồ `Norm` | `Norm`, `Cond`, `SourceId` | `Smoke.normA`, `normB` | Planned *(lược đồ: Implemented)* |
| FR4 | Tier 2 Loop A | — | — | Planned |
| FR5 | Tier 2 Back-translator; [ADR-0019](decisions/0019-back-translation-renderer.md) | — | — | **Open** |
| FR6 | `Core` lược đồ chuẩn tắc | `Modality`, `Cond`, `Norm.exceptions`, `Norm.priority`, tham số `P`, `Norm.applies` | `smoke_conflict`, `smoke_consistent` | Implemented |
| FR7 | `Verify` bộ kiểm; `Result` **5 nhánh**: `conflict`, `conditionalConflict`, `consistentOn`, `unknown`, `invalid` | `Result`, `analyze` (điểm vào duy nhất), `Internal.check`, (a)+(c) `conflict_of_witness`, (b) `not_conflict_of_consistentOn`, (e) `conflict_all_params`, `conditionalConflict_split`, **`no_priority_cycle_of_*`** (mọi kết quả đã quét ⇒ không chu trình ưu tiên) | `Smoke.*` (7), `Tests.conditional_conflict_found`, `Tests.conditional_conflict_splits`, `Tests.fixed_has_no_priority_cycle` | Implemented |
| FR8 | Tier 2 Validator; [ADR-0017](decisions/0017-wellformedness-validator-first.md), [ADR-0021](decisions/0021-integrity-constraint-valid.md) | `Finding` (7 nhánh), `validate`, `inPriorityCycle` (closure tới điểm bất động), `duplicateIds`, `singleDocId?`, (f) `wf_of_validate_nil`, **`cycle_of_validate_finding` + `cycle_finding_of_reaches`** (hai chiều), **`nodup_ids_of_validate_nil`**, **`succsOf_eq_overrideIds_of_validate_nil`**, `singleDocId_isSome_of_validate_nil` | `Tests` ca 1–6, 10, 12 | **Implemented** *(chu trình: đúng và đủ; id trùng: có định lý; dangling và `unknownOverride` vẫn chỉ có test)* |
| FR9 | Tier 4 Phản ví dụ | `Counterexample` (+ `Repr`), `ceOf`, `Result.witness?`, (c) `counterexample_fields_correct` | `smoke_conflict`, `Tests.conflict_reported_with_bad_norm` | Partial *(báo cáo in id hai norm; chưa diễn đạt tình huống; dữ liệu: Implemented, và (c) chứng minh mọi trường khớp; render tiếng Việt: chưa có)* |
| FR10 | Tier 4 Báo cáo | `Scope`, `scopeOf`; `pipeline/report.py` + `eval/report/Dump.lean` | `smoke_consistent`; `pipeline/tests/test_report.py` (biểu ngữ, mục 6, quét cụm từ, ca lỗi được liệt kê, từ chối `reviewed`, tất định) | **Partial (công cụ, chưa duyệt)** |
| FR11 | `Cert` audit axiom | `Cert.allowedAxioms`, `Cert.auditedDecls`, lệnh `#audit_axioms` | Chạy trong `lake build` (3118 khai báo); negative test cố định trong CI: `ci/audit-negative.sh` + `ci/audit-negative/BadAxioms.lean` | **Implemented** (audit) + **Tested** (negative test, không phải kernel) |
| FR12 | Ca chuyên gia | `Verify/Cases.lean`, `CasesScoped.lean` | `eval/cases/`, `eval/law44-cases/`, `review/phieu-level2-dot1.md` | Partial *(chưa có nhãn độc lập)* |
| FR13 | Tier 4 Phiên bản | `SourceId.docId`, `.docType`, `.effective` | — | Planned |
| FR16 | Level 2 ([ADR-0035](decisions/0035-level-2-definition.md), [ADR-0036](decisions/0036-level-2-core-design.md)); bước S1 | `Doc`, `Interval`, `Relation`, `unitInForce`, `sliceAt`, **L2-a**: `sliceAt_congr`, `window_complete`, `checkWindow_sound`; S2: `delegFindings`, `mem_dangling_iff`, `mem_outsideScope_iff`, `delegFindings_congr`; S2b: `Cond.subst`, `eval_subst`, `conflict_substAll_iff`; S3: **L2-b** `crossConflict_iff_slice`, **L2-c** `resolve_m1`, `resolve_m2`, `resolve_winsCond`, `resolve_disagree`, `resolve_unresolved`, `resolve_congr`; cách đọc: `standing`, `sliceAtR_congr`, `unitInForceR_asStated`; báo cáo: `analyzeL2`, `consistentOn_window`; L2-c ngược: `resolve_of_m1/m2/m4a`; tạm ngừng một phần ([ADR-0037](decisions/0037-partial-suspension.md)): `sliceAtP_congr`, `applyParts_keeps`, `applyParts_isSome`, `applyParts_of_no_parts`; hết hạn (I2): `sunset_complete`, `change_iff_added/removed/changed`, `Level2Sunset.complete` | `Verify/TimelineTests.lean`, `Verify/DelegationTests.lean`; `Laws/Level2Alcohol.lean` (`c24_*`, `sunset_back`), `Laws/Level2Delegation.lean` (`timeline_eq`), `Laws/Level2Fill.lean` (`cases_pass`, `changed_never_conflict`), `Verify/ResolveTests.lean`, `Laws/Level2C24.lean` (`c24_table`) | Partial *(S1, S2, S2b bản nháp, S3 phần chung, C24 theo cách đọc; L2-b, L2-c chưa; dữ liệu `proposed`)* |

### 1.2 Yêu cầu phi chức năng

| YC | Phần tử thiết kế | Khai báo / định lý Lean | Test / eval | Trạng thái |
|---|---|---|---|---|
| N1 Soundness | [ADR-0010](decisions/0010-axiom-whitelist-decide-only.md) | `isConflictAt_eq_true_iff`, `conflict_of_witness`, `not_conflict_of_consistentOn` | `#print axioms` (đo: chỉ `propext`, `Quot.sound`) | Implemented *(audit thủ công)* |
| N2 Honest scope | `Result`, `Scope`; [ADR-0018](decisions/0018-scope-lists-parameter-names.md) | `Result.consistentOn` **bắt buộc** mang `Scope`; `not_conflict_of_consistentOn` chỉ kết luận trên `ns` | `smoke_consistent` | Implemented *(một phần: `Scope` chưa có trạng thái duyệt)* |
| N3 Fail-closed | [ADR-0002](decisions/0002-cond-syntax-tree-option-eval.md), [ADR-0017](decisions/0017-wellformedness-validator-first.md) | `Cond.eval : … → Option Bool`, `Norm.applies`, `validate`, `Audit.unevaluable`, `Result.invalid` | `Tests` ca 4, 5, 9 | Implemented *(trừ ngân sách: `outOfBudget` vẫn chưa có — N8)* |
| N4 Faithfulness | [ADR-0011](decisions/0011-trust-boundary-human-approval.md) | — *(không chứng minh được)* | — | Planned |
| N5 Evaluability | Tiêm xung đột | — | — | Planned *(không có AC — xem báo cáo)* |
| N6 Traceability | `SourceId` | `SourceId.article`, `Counterexample.sources`, `Scope.articles` | `smoke_conflict` chứa `srcA`, `srcB` | Implemented *(mức lược đồ)* |
| N7 Reproducibility | Ghim toolchain | — | `lean-toolchain` = `v4.35.0`; `lake-manifest.json` rỗng | Planned *(log LLM chưa có)* |
| N8 Scale | Ngân sách liệt kê | `Finite.card`, `Scope.situations`, `Scope.params` | Số đo bằng `analyze` thật: **2,3–3,5 ms mỗi điểm** ([situation-model-experiment.md](situation-model-experiment.md)); số cũ 2^12…2^18 là phép đo **đại diện** | Planned *(`outOfBudget` chưa có)* |
| N9 Maintainability | `Core` độc lập văn bản | `Norm` không mang tham số kiểu; `check` nhận `S`, `P` trừu tượng | — *(`Laws/` rỗng nên chưa kiểm được)* | Planned |
| N10 Usability | Tier 4 | `deriving Repr` | — | Planned |
| N11 Legal/ethical | Chính sách | — | — | Planned |
| N12 Build integrity | `LexProof.lean` import đủ 5 module | — | `lake build` trần: 20 jobs, biên dịch mọi module | Implemented *(build xanh **không** kiểm axiom — đó là FR11)* |

### 1.3 Yêu cầu không có phần tử Lean nào

FR1, FR2, FR4, FR5, FR11, FR12, N4, N5, N10, N11 hiện **không có** khai báo
Lean nào tương ứng. Với **FR11** (audit axiom tự động, `Cert/` rỗng) đây là rủi
ro trực tiếp cho G1: `lake build` nay biên dịch mọi module (N12 đã sửa), nhưng
build xanh không kiểm axiom, nên không có gì chặn một commit sau đưa
`native_decide` hay `sorryAx` vào mà CI vẫn xanh.

---

## 2. Bảng khẳng định: G1, G2, G3

Ba mục tiêu chất lượng của [architecture.md](architecture.md). Với mỗi cái:
bằng chứng hiện có, và **giới hạn** của bằng chứng đó.

### G1 — Soundness: kernel Lean chấp nhận chứng minh

**Bằng chứng**

| # | Bằng chứng | Trạng thái |
|---|---|---|
| G1.1 | `isConflictAt_eq_true_iff` — bộ kiểm dạng `Bool` **tương đương hai chiều** với `Conflict` dạng `Prop` | Implemented |
| G1.2 | `conflict_of_witness` (a) — báo xung đột ⇒ nhân chứng là `Conflict` thật giữa hai norm thuộc `ns`, tại điểm `valid` | Implemented |
| G1.2b | `counterexample_fields_correct` (c) — **mọi trường** được báo (id, modality, source) khớp norm thật | Implemented |
| G1.3 | `not_conflict_of_consistentOn` (b) — báo `consistentOn` ⇒ không `Conflict` nào tại **mọi** `π`, `s` **valid** | Implemented |
| G1.3b | `conflict_all_params`, `conditionalConflict_split` (e) — hai nhãn đúng nghĩa | Implemented |
| G1.3c | `scopeOf_spec`, `check_scope` (d) — scope nói đúng ids/articles/kích thước miền, và mọi kết quả đã quét đều báo scope đó | Implemented |
| G1.4 | `Finite.complete` + `mem_cands` + `mem_pairsOf` + `Conflict_comm` + `not_conflict_self` — phép liệt kê **chứng minh được** là không bỏ sót, dù chỉ quét mỗi cặp một lần | Implemented |
| G1.7 | `applies_isSome_of_validate_nil` (f) — validate sạch ⇒ `applies` không bao giờ `none`, ở **mọi** `(π, s)` | Implemented |
| G1.8 | `resolution_has_witness` — mọi resolution được báo là một clash **thật sự xảy ra** ở một điểm valid, không phải một cặp chưa bao giờ cùng áp dụng | Implemented |
| G1.9 | `cycle_of_validate_finding` — chu trình ưu tiên được báo là chu trình **thật** của quan hệ `overrides` (soundness; completeness thì không — mục 3) | Implemented |
| G1.10 | `singleDocId_isSome_of_validate_nil` — validate sạch ⇒ danh sách thuộc đúng một văn bản, nên `Scope.docId` là câu trả lời thật chứ không phải phỏng đoán | Implemented |
| G1.11 | `analyze` là điểm vào duy nhất; search nằm trong `LexProof.Internal`, nên không gọi được bộ kiểm mà bỏ qua validator | Implemented |
| G1.5 | `#audit_axioms` chạy trong **mỗi `lake build`**: 3118 khai báo, tất cả ⊆ `{propext, Classical.choice, Quot.sound}`; từ chối `sorryAx`, axiom do `native_decide`/`bv_decide` sinh, và mọi `axiom` tự khai. Danh sách khai báo đọc từ môi trường, không viết tay | **Implemented (tự động)** |
| G1.6 | `#audit_encapsulation` chạy trong mỗi `lake build`: không khai báo nào ngoài `Verify.{Conflict,Tests,Smoke}` nhắc tới `LexProof.Internal.*`, nên không thể gọi bộ kiểm mà bỏ qua validator | **Implemented (tự động)** |
| G1.12 | `cycle_of_validate_finding` **và** `cycle_finding_of_reaches` — validator báo chu trình ưu tiên cho một norm **đúng khi** norm đó thật nằm trên một chu trình. Hai chiều, không còn trust base | **Implemented** (định lý) |
| G1.13 | Negative test của audit trong CI (`ci/audit-negative.sh`): một file ngoài thư viện dùng `sorry`, `native_decide` và một `axiom`; CI đỏ nếu audit **không** từ chối cả ba | **Tested** (script + Lean, không phải kernel) |
| G1.14 | `no_priority_cycle_of_consistentOn` / `_conflict` / `_conditionalConflict` — **mọi** kết quả đã quét kèm bảo đảm không norm nào nằm trên chu trình `overrides`, nên hiểm họa XOR-theo-cặp không lọt qua `analyze` | **Implemented** (định lý) |
| G1.15 | `nodup_ids_of_validate_nil` — validate sạch ⇒ id các norm **đôi một khác nhau**; và `succsOf_eq_overrideIds_of_validate_nil` — khi đó bước của đồ thị ưu tiên **chính là** trường `overrides`, không có nhập nhằng tra cứu | **Implemented** (định lý) |
| G1.16 | `card_pos_of_tableFindings`, `readersOk_of_readerFindings` — bảng và bộ đọc không finding ⇒ không gian tình huống **không rỗng** và mọi bộ đọc đọc atom/giá trị có thật. (Phát hiện A0: không gian rỗng làm `analyze` trả `consistentOn` rỗng.) **Chưa nối vào `validate`/`analyze`** | **Implemented** (định lý) — *chưa dùng* |
| G1.17 | `not_conflict_of_projConsistentT` (B2) — kiểm theo cặp trên các atom cặp đó đọc **sound** ở miền đầy đủ; `exists_conflict_of_not_projConsistentT` (B3) — ứng viên **thành xung đột thật** khi miền khác rỗng và **không có ràng buộc**; `length_projVals` (B4) | **Implemented** (định lý) — *chưa dùng*, chỉ trường hợp không ràng buộc |
| G1.18 | `Valuation.nodup_enum`/`count_enum`, `Valuation.card_eq`/`card_eq_prod`, `PartialAssign.extend` (P1–P3 của `Core/AtomTable.lean`) | **Implemented** (định lý) |
| G1.19 | `silent_of_not_invalid` (W1), `not_conflict_of_consistentOnP` (W2) — `analyzeP` trả `.consistentOn` ⇒ không `Conflict` giữa hai norm nào của danh sách ở `(π, s)` nào của miền đầy đủ (cả cặp khác act và `(n, n)`); mọi finding im lặng trước khi tìm kiếm | **Implemented** (định lý) — *chỉ trường hợp không ràng buộc; chưa là cửa vào công khai duy nhất* |
| G1.20 | `conflicts_sound` (W3/W4) — mỗi cặp được liệt kê là một xung đột thật ở một điểm của miền đầy đủ, mang đúng id/modality/nguồn; **một xung đột báo khi không dùng ràng buộc có thể nằm ở một tình huống không thể xảy ra trong thực tế** | **Implemented** (định lý) |
| G1.21 | `conflicts_complete` (W4) — mọi cặp cùng act thật sự xung đột đều được liệt kê (tương đối với `Conflict` không ràng buộc) | **Implemented** (định lý) |
| G1.22 | `not_conflict_of_noClashAct`, `not_conflict_of_noModalityClash`, `analyzeP_not_conflicts_of_noClash` (D47) — nếu không act nào có hai modality khắc nhau thì không có `Conflict` giữa hai norm nào ở điểm nào, **bất kể điều kiện**; `analyzeReport` in cờ này để một `consistentOn` rỗng không bị đọc như bằng chứng nhất quán | **Implemented** (định lý) |
| G1.23 | `resolvedPairs_sound`, `resolvedPairs_complete` (D48) — các cặp cùng act, khắc modality mà ưu tiên giải quyết được liệt kê đúng và đủ, **ở mức cặp** (không xét đồng áp dụng tại một điểm, tức không phải D23) | **Implemented** (định lý) |
| G1.24 | `singleUseActs_sound`, `unusedCatalogActs_sound`, `actFindings_sound` (D49) — các danh sách dùng act so với danh mục do người gọi cung cấp là đúng (không chứng minh đầy đủ) | **Implemented** (định lý, chiều đúng) |
| G1.25 | `analyzeReport_core` — trường `core` của báo cáo bằng đúng `analyzeP` | **Implemented** (định lý) |

**G1 KHÔNG bao phủ**

- **Không** bao phủ việc `Conflict` có đúng là khái niệm xung đột pháp lý hay
  không. Đó là G2. Kernel kiểm *suy luận*, không kiểm *định nghĩa*.
- **Không** bao phủ tính đúng đắn của `danglingFindings` và
  `unknownOverrideFindings`: chỉ có ca kiểm thử, không có định lý.
  (`duplicateIds` **nay đã có** — `nodup_ids_of_validate_nil`, xem G1.15.)
- **Không** bao phủ tính **sắp xếp** của `sortStrings`: chỉ chứng minh *bảo toàn
  phần tử* (`mem_sortStrings`). Việc `docIdsOf` không phụ thuộc thứ tự đầu vào
  là **Tested một ví dụ** (`Tests.docIds_order_independent`), **không** phải
  định lý. Chấp nhận được vì sắp xếp chỉ để báo cáo ổn định, không dính tới tính
  đúng của kết luận.
- **Không** bao phủ **tính đầy đủ** của `Audit.resolutions`. Soundness đã có
  (`resolution_has_witness`: mọi resolution được báo là một clash thật sự xảy
  ra ở một điểm valid); không có định lý nói nó liệt kê **đủ** mọi clash đã
  được giải quyết.
- **Không** bao phủ khi nào `Result.unknown` xuất hiện; chỉ bảo đảm rằng sau một
  lần `validate` sạch thì `applies` không bao giờ `none` (G1.7).
- **Không** bao phủ ngân sách: `UnknownReason` vẫn **không có** `outOfBudget`,
  và không có cơ chế đo hay chặn (N8).
- **Lưu ý (G1.19–G1.21)**: một xung đột được báo **khi không dùng ràng buộc toàn vẹn có thể nằm ở một tình huống không thể xảy ra trong thực tế**; `consistentOn` thì không bị ảnh hưởng theo chiều đó. **Phép đo B5** (`eval/projected/`) dùng các atom thừa **nhân tạo** để nhân số điểm: lợi ích thật của việc chiếu theo cặp **chưa đo được** cho đến khi có một bảng thật của một văn bản.
- **Không** bao phủ khẳng định nhất quán trên bảng **có ràng buộc** theo kiểm từng cặp (G1.17 chỉ cho trường hợp `valid` mặc định), `Scope` mới theo `projPoints` và D23; và `tableFindings` chưa nằm trong `validate`.
- **Không** bao phủ `Atoms.valid`. Mọi định lý nói "trên phần `valid`"; một
  `valid` quá mạnh làm chúng đúng mà vô nghĩa. Xem mục 3.
- Việc audit **biết thất bại** nay có kiểm tự động, nhưng ở **CI** chứ không ở
  `lake build` (`ci/audit-negative.sh`, G1.13) — vì một ca như thế phải làm
  lệnh build đỏ. Hạng: **Tested**, không phải kernel. Nếu ai đó sửa cả
  `Cert/Audit.lean` **và** script CI thì vẫn qua được.
- **Không** bao phủ `Scope.docId` khi danh sách lẫn norm của hai văn bản: lấy từ
  `ns.head?` nên sẽ báo sai mà không ai phát hiện.
- **Không** bao phủ chính kernel Lean, `List`/`Option` của Lean core, và trình
  biên dịch.

### G2 — Faithfulness: bản mã hóa khớp với luật

**Bằng chứng**

| # | Bằng chứng | Trạng thái |
|---|---|---|
| G2.1 | Người duyệt phê duyệt là cổng **duy nhất** vào `Laws` ([ADR-0011](decisions/0011-trust-boundary-human-approval.md)) | Partial *(2026-12-10, B5: `pipeline/gate.py`, chạy trong CI qua `pipeline/tests/test_gate.py`: module nào ghi `.reviewed` phải liệt kê phiếu; bản dịch và phiếu phải tồn tại, đúng sha256 ghi trong module, qua `promote.sheet_problems`, cùng người duyệt. Module không ghi `.reviewed` là bản nháp, được liệt kê, không bị chặn. Chưa kiểm: norm trong tệp Lean đúng là norm phiếu chấp nhận; ai đánh dấu. Công cụ Python, ngoài biên tin cậy)* |
| G2.2 | Dịch ngược tiếng Việt để đối chiếu song song (FR5) | Partial *(2026-12-10: phiếu duyệt có mục «1a. Đọc lại từng norm bằng lời», câu ghép tất định từ norm và giải thích của bảng thuật ngữ, `promote.sentence`, hướng A của [ADR-0019](decisions/0019-back-translation-renderer.md); viết bằng Python, ngoài biên tin cậy; ADR-0019 vẫn Proposed)* |
| G2.3 | Ca kiểm thử chuyên gia, tỉ lệ đạt trước/sau duyệt (FR12, N4) | Partial *(bộ ca và phiếu mù đã có; chưa có nhãn độc lập)* |
| G2.4 | `Norm` là **dữ liệu**, in được và so sánh được, nên duyệt được bằng mắt ([ADR-0002](decisions/0002-cond-syntax-tree-option-eval.md)) | Implemented |
| G2.5 | Mọi norm giữ `source.article` (N6) | Implemented *(mức lược đồ)* |
| G2.6 | `Core/Render.lean` in `Norm` tất định từ dữ liệu Lean; phiếu [review/sale-group-review.md](review/sale-group-review.md) cho nhóm «bán / cung cấp / khuyến mại» (nguyên văn cắt tự động theo số dòng và đối chiếu bằng script) | **Implemented (công cụ)** — *chưa ai duyệt phiếu; không phải bằng chứng faithfulness* |
| G2.7 | `ReviewStatus` (D50): mọi `analyzeReport` mang trạng thái duyệt; `render` in «DRAFT, NOT HUMAN REVIEWED» cho bản nháp. **Không có định lý** (chỉ ví dụ `decide`); `reviewed` chỉ ghi tên và ngày, không được kiểm | **Tested (ví dụ)** — *không phải bằng chứng faithfulness* |
| G2.8 | `Verify/Cases.lean` + `Laws/AlcoholSaleCases.lean`: 37 ca thử viết từ chữ của khoản (ghi trước khi chạy, `eval/cases/RECORD.md`), đo bằng `runCase` (định nghĩa qua `Norm.applies`; `mem_applyingNorms`, `hasClash_iff_conflict`, `runCase_pass_sound`); kernel kiểm tập ca đạt (`pass_set`). Phiếu cho người: `docs/review/sale-group-cases.md` | **Implemented (công cụ)** — *chưa ai trả lời phiếu; ca và mã hóa cùng một nguồn, không phải bằng chứng faithfulness độc lập* |
| G2.9 | `Verify/CasesScoped.lean` (D51): `runCaseScoped`, `runCaseScoped_outOfScope`, `runCaseScoped_ran`, `outOfScope_not_pass`; `Core/NumericBands.lean` (D52): `tiles`, `bandOf`, `tiles_unique_band`, `tiles_bandOf_none`; `Laws/AlcoholSaleBands.lean`: `out_of_scope_set` (= ["C24"]), `scoped_pass_set`, `unmentioned_set`, `age_tiles`, `alcohol_tiles`, `age_labels`, `alcohol_labels`, `num_pass_all`, `num_out_of_range` | **Implemented (công cụ)** — *`outOfScope` không phải pass; kernel chỉ biết các dải nối liền, không biết số nghĩa là gì; cận 0, 150 tuổi, 1000 là giả định không có trong luật; so khớp điều khoản bằng chuỗi* |
| G2.10 | Phân đoạn tất định `pipeline/segment.py` (36 điều, 7 chương, 186 khoản/điểm; S1–S5 đạt) → `data/segmented/44-2019-QH14.json`. `Core/ClauseRef.lean` (`ClauseRef`, `parseRef`, `parseEntry`, `render`, `isAncestorOf`) + `Laws/AlcoholSaleRefs.lean` (`render_parse_allRefs`, `unparsable_none`, `notInCatalog_none`, `sameRef_c37`, `refOutOfScope_set`, `ref_c37_in_scope`, `runCaseRefScoped_heading`, `runCaseRefScoped_covered`). Sổ phủ: `docs/review/alcohol-coverage-ledger.md` | **Implemented (công cụ)** — *bộ tách là Python không tin cậy, kiểm bằng kiểm tra tự nhất quán; quy tắc phạm vi theo tham chiếu là quyết định thiết kế, không phải cách đọc luật; «encoded» trong sổ phủ = bản nháp chưa duyệt* |

**G2 KHÔNG bao phủ**

- **Không có bằng chứng máy nào, và sẽ không bao giờ có.** Kernel không thể
  kiểm một bản mã hóa có khớp với một văn bản tiếng Việt hay không. Mọi bằng
  chứng cho G2 là *của con người* và *theo mẫu*.
- `Laws/AlcoholSale.lean` là **bản nháp chưa duyệt**; các định lý `silent`/`consistent` của nó chỉ nói về phần đã mã hóa và đúng cả khi mọi điều kiện bị thay bằng điều kiện khác (mọi norm là cấm).
- Hiện tại **gần như trống**: G2.1 chưa cưỡng chế, G2.2 chưa quyết, G2.3 chưa
  có. Thực tế đang dựa vào G2.4 và G2.5, tức chỉ là *khả năng* duyệt được, chứ
  chưa phải *đã duyệt*.
- Bị chặn trên bởi chất lượng việc duyệt: người duyệt bỏ qua thì không còn lớp
  nào phía sau.
- Những sai sót mà G2 đặc biệt khó bắt: hai act đáng ra giống nhau bị gán hai id
  khác nhau ([ADR-0004](decisions/0004-act-as-opaque-glossary-id.md)); nhầm
  giữa ngoại lệ và ưu tiên ([ADR-0005](decisions/0005-exceptions-vs-priority.md));
  một khái niệm mở bị nhúng thành hằng thay vì thành tham số.
- Nếu dịch ngược dùng LLM cùng họ với dịch xuôi, G2.2 có **lỗi tương quan** và
  mất phần lớn giá trị ([ADR-0019](decisions/0019-back-translation-renderer.md)).
- `LexProof/Verify/Smoke.lean` **không** là bằng chứng G2: docstring của nó ghi
  rõ đó là norm bịa, không ai duyệt về faithfulness.

### G3 — Honest scope: không bao giờ khẳng định quá phần đã mã hóa và đã duyệt

**Bằng chứng**

| # | Bằng chứng | Trạng thái |
|---|---|---|
| G3.1 | `Result` **không có** constructor nào nghĩa là "văn bản đúng" | Implemented |
| G3.2 | `Result.consistentOn` **bắt buộc** mang `Scope`; không thể trả nhất quán mà không có scope | Implemented |
| G3.3 | `not_conflict_of_consistentOn` chỉ lượng hóa trên `ns` truyền vào, không trên văn bản | Implemented |
| G3.4 | `Scope` ghi `docId`, `normIds`, `articles`, `\|S\|`, `\|P\|` | Implemented |
| G3.5 | `unknown` tồn tại như một kết quả hạng nhất; dị dạng không thành "không áp dụng" | Implemented |
| G3.6 | Khái niệm mở là tham số, hệ thống không tự quyết ([ADR-0003](decisions/0003-open-concepts-as-finite-parameters.md)) | Implemented |
| G3.7 | `Scope` ghi tên tham số và trạng thái duyệt | **Planned** ([ADR-0018](decisions/0018-scope-lists-parameter-names.md)) |

**G3 KHÔNG bao phủ**

- `Scope` hiện **không** nói norm nào đã duyệt. Vì vậy N2 chỉ đạt *một phần*:
  có scope về cấu trúc, chưa có scope về mức độ tin cậy.
- `Scope.params : Nat` chỉ là **số lượng**, không phải tên; người đọc không biết
  kết luận đã lượng hóa trên những cách hiểu nào
  ([ADR-0018](decisions/0018-scope-lists-parameter-names.md) còn Planned).
- `Scope.validExcluded` / `validTotal` nói **bao nhiêu** điểm bị loại, không nói
  **điểm nào**. Người đọc chưa kiểm được `valid` từ báo cáo
  ([ADR-0021](decisions/0021-integrity-constraint-valid.md)).
- `Result.invalid` chỉ mang danh sách `Finding`, **không** mang `Scope`: khi có
  khuyết điểm cấu trúc thì báo cáo không nói gì về phạm vi đã xem. Hợp lý (chưa
  kiểm gì cả) nhưng tầng báo cáo phải xử lý nhánh này riêng.
- G3 là tính chất của **đầu ra Lean**. Khi Tier 4 viết báo cáo tiếng Việt, không
  có gì bảo đảm bản tiếng Việt giữ được sự dè dặt đó — đó là ràng buộc quy
  trình, không phải ràng buộc kiểu.

**Đã sửa** so với bản trước (nay có ca kiểm thử ghim lại):

- `check A []` nay là `.invalid [.emptyNormList]`, không còn là `consistentOn`
  trên không có gì — `Tests.empty_is_a_finding`.
- Một `conflict` không còn che norm chưa đánh giá được: `Audit.unevaluable` đi
  kèm **mọi** kết quả đã quét — `Tests.bad_norm_also_reported`.
- `validate` nêu **đúng** norm dị dạng, không nêu norm lành —
  `Tests.validator_names_the_bad_norm`.
- `Scope.docId` không còn lấy từ `ns.head?`: nó là `Option String` qua
  `singleDocId?`, và danh sách lẫn nhiều văn bản là một finding —
  `Tests.mixed_docids_found`, `Tests.mixed_docids_no_scope_docid`.
- `Audit.resolutions` không còn báo resolution cho cặp chưa bao giờ cùng áp
  dụng — `Tests.no_resolution_without_co_application`, và định lý
  `resolution_has_witness`.
- Không còn gọi được bộ kiểm mà bỏ qua validator: `analyze` là điểm vào duy
  nhất, search nằm trong `LexProof.Internal`.

---

## 3. Trust base — các định nghĩa được tin mà không được chứng minh

Kernel Lean **không phải** toàn bộ cơ sở tin cậy. Những mục sau nằm **cùng
kernel** trong trust base. Chúng là *tiên đề nội dung* của hệ thống: kernel kiểm
mọi suy luận *từ* chúng, nhưng **không có gì chứng minh chúng khớp với luật**.
Sai một trong số này thì mọi định lý vẫn đúng — và mọi kết luận vẫn vô giá
trị.

| Định nghĩa | Ở đâu | Điều được tin mà không chứng minh | Hỏng thì sao |
|---|---|---|---|
| `Conflict` | `Verify/Conflict.lean` | Rằng "cùng act + cả hai áp dụng + modality khắc nhau + không có ưu tiên" **chính là** xung đột pháp lý | Toàn bộ kết luận sai nghĩa. Mọi định lý vẫn qua kernel |
| `Norm.applies` | `Core/Norm.lean` | Rằng `condition && !(OR exceptions)` là cách đúng để ghép điều kiện với ngoại lệ | Norm áp dụng sai chỗ ⇒ cả xung đột lẫn nhất quán đều sai |
| `Norm.resolved` | `Core/Norm.lean` | Rằng ưu tiên tường minh là **cách duy nhất** giải quyết một clash | Nay là XOR, nên override lẫn nhau không còn bị coi là đã giải quyết ([ADR-0013](decisions/0013-directional-priority-and-cycles.md)); nhưng giả định "chỉ ưu tiên tường minh mới giải quyết được" vẫn là điều được tin, không được chứng minh |
| `Atoms.valid` | `Core/Norm.lean` | Rằng những cặp `(π, s)` nó loại bỏ **thật sự không thể xảy ra** | **Một `valid` quá mạnh che xung đột thật.** Mọi định lý đều có dạng "trên phần `valid`", nên không định lý nào phát hiện được việc này. Là bề mặt tin cậy dễ bị lạm dụng nhất: `valid := fun _ _ => false` làm mọi văn bản "nhất quán". Phải duyệt như duyệt một norm — [ADR-0021](decisions/0021-integrity-constraint-valid.md) |
*(Hàng "tính đầy đủ của phát hiện chu trình" đã được **bỏ khỏi trust base**: nay
có chứng minh cả hai chiều — `cycle_of_validate_finding` và
`cycle_finding_of_reaches`. Xem mục 4.)*
| `Incompatible` | `Core/Norm.lean` | Rằng đúng hai cặp modality đó xung đột, không hơn không kém | Báo nhiễu, hoặc bỏ sót im lặng ([ADR-0001](decisions/0001-incompatible-modalities.md)) |
| `Cond.eval` | `Core/Norm.lean` | Rằng `and`/`or`/`not` trên `Option Bool` khớp với cách luật ghép điều kiện | Điều kiện bị hiểu sai ⇒ phạm vi áp dụng sai |
| Cạnh kéo theo (`edges`) | `data/edges/*.json`, `Verify/Entail.lean` | Rằng mỗi cạnh đã duyệt «làm A thì nhất thiết làm B» đúng với luật. `derive_sound` và `conflict_derived_meaning` chỉ chứng minh phép suy ra **từ** cạnh | Cạnh sai tạo xung đột giả; cạnh thiếu che xung đột thật (ADR-0029). Chỉ dùng ở mục 5 của báo cáo `law44` và trong module riêng, không đổi kết luận về chữ luật |
| Chứng nhân lỗi soạn thảo | `Laws/Law44Drafting.lean`, `Verify/Drafting.lean` | Không có gì được tin thêm: mỗi chứng nhân được kernel kiểm. Điều được tin là **ý nghĩa**: «không thừa» chỉ nói có một tình huống norm A áp dụng mà B không, trên phần đã mã hóa | Mục «không biết» chỉ là dấu hiệu, không được báo là lỗi (FR14) |
| Dữ liệu Level 2: bậc, khoảng hiệu lực, quan hệ (gồm ủy quyền và đơn vị nhận) | `Laws/Level2Alcohol.lean`, `Laws/Level2Delegation.lean`; phiếu `data/level2/alcohol-s1.md`, `alcohol-s2.md` | Rằng ngày, bậc và phạm vi tạm ngừng khớp chữ văn bản, và quy ước «đến hết ngày D» = `until D + 1`. L2-a chỉ nói lát cắt đúng **theo** dữ liệu | Ngày sai làm norm có hiệu lực sai ngày; phạm vi tạm ngừng quá rộng che một điều cấm còn hiệu lực. Mọi kết quả Level 2 là ứng viên tới khi phiếu được duyệt |
| Nội dung điền và đồng nhất atom giữa văn bản | `Laws/Level2Fill.lean`; phiếu `data/level2/alcohol-s2b.md` | Rằng mỗi điều kiện điền đúng là nội dung nghị định giao cho atom mở, và các atom của `Law44` được dùng lại đúng là cùng khái niệm. `conflict_substAll_iff` chỉ nói bản đã điền là Luật 44 thu hẹp **theo** các liên kết đó | Điền sai làm quyết sai tình huống mà luật để mở; nối nhầm atom gộp hai khái niệm khác nhau |
| Cách đọc tạm ngừng một phần (`PartReading`) | `Laws/Level2Alcohol.lean` (`partReadings`); phiếu `data/level2/alcohol-s1.md` dòng A-III | Rằng phép thay atom cho đúng nghĩa của khoản khi bỏ cụm từ, và chỉ số atom đúng (không được kiểm với bảng bộ đọc) | Đọc sai làm norm trong khoảng tạm ngừng cấm hẹp hay rộng hơn văn bản |
| Nhãn phạm vi, ưu tiên tự khai báo, trao quyền điều chỉnh | `Relation.tags`, `declaresPriority`, `authorizesOverride` (chưa có dữ liệu thật) | Rằng nhãn của mỗi đơn vị, phạm vi ưu tiên và phạm vi được trao quyền khớp chữ văn bản. L2-c chỉ nói kết luận đúng **theo** dữ liệu đó; điều kiện ngoài văn bản của trao quyền không bao giờ được kiểm | Nhãn sai đổi M4a thành M1 hay ngược lại: một văn bản dưới «thắng» luật mà không có căn cứ, hoặc ngược lại |
| `Date.key` giữ thứ tự lịch | `Core/Doc.lean` | Đúng với ngày hợp lệ (tháng < 100, ngày < 100), không có định lý; `validateCorpus` loại ngày không hợp lệ | Thứ tự sai giữa hai ngày làm sai mốc |
| Danh sách norm của module gộp | `Laws/Law44.lean` | Rằng **điều kiện** của norm gộp khớp module từng điều. `covers_articles*` chỉ so id, modality, act, nguồn, tham chiếu, số ngoại lệ | Điều kiện bị đổi khi gộp sẽ không bị định lý bắt; chỉ test của công cụ bắt |

Ngoài những cái trên, trust base còn gồm: **kernel Lean 4.35.0**, **Lean core**
(`List`, `Option`, `Decidable`, và các bổ đề đã dùng), ba axiom trong whitelist,
và — với mọi dữ liệu trong `Laws` — **phán đoán của người duyệt**.

**Hệ quả thực tiễn**: cách duy nhất làm tăng niềm tin vào các định nghĩa này là
**ca kiểm thử của chuyên gia** (FR12) và **duyệt chéo** — chính là G2. Thêm
định lý không giúp gì, vì định lý nào cũng nằm *phía sau* chúng.

### Hậu quả của việc bỏ sót một chu trình ưu tiên — **đính chính**

Bản trước của tài liệu này nói rằng bỏ sót một finding chu trình là vô hại, vì
`resolved` là XOR nên clash vẫn được báo. **Điều đó chỉ đúng với chu trình hai
norm.**

`resolved` là XOR **theo từng cặp**. Trong một chu trình dài từ 3 trở lên, mỗi
cặp có **đúng một** chiều override, nên XOR ra `true` cho **mọi** cặp: mọi cặp
trông như đã được ưu tiên giải quyết, dù thực tế không có gì có quyền ưu tiên.

Đã kiểm bằng code, không phải suy đoán:

| Đầu vào | Kết quả | Định lý |
|---|---|---|
| Chu trình 2 norm, chạy bộ kiểm **không** qua validator | vẫn báo xung đột (XOR = false cho cặp đó) | `Tests.two_cycle_still_reports_conflict` |
| Chu trình 3 norm, chạy bộ kiểm **không** qua validator | báo **`consistentOn`** — bộ kiểm bị lừa | `Tests.three_cycle_hides_conflict_from_search` |
| Chu trình 3 norm qua `analyze` | `.invalid` kèm ba finding | `Tests.three_cycle_is_caught_by_validation` |

Vì vậy completeness của phát hiện chu trình **không phải chuyện hình thức**:
validator là thứ duy nhất ngăn một cấu trúc ưu tiên vòng tròn trở thành một
khẳng định "nhất quán" sai. Đây cũng là lý do nữa để `analyze` là điểm vào duy
nhất ([ADR-0017](decisions/0017-wellformedness-validator-first.md)) và để bộ
kiểm nằm trong `LexProof.Internal`, có audit chặn ở build.

## 4. Phát hiện chu trình: nay đã chứng minh cả hai chiều

Rủi ro ở mục 3 đã được đóng bằng chứng minh, không còn bằng kiểm thử.

Thuật toán đổi từ "lặp một số vòng cố định" sang **lặp tới điểm bất động**:
`closure` dừng khi một vòng không thêm gì, với `gnodes ns` (mọi id có thể xuất
hiện trong đồ thị) làm ngân sách vòng lặp. Đó là hình dạng cho phép chứng minh
*cả hai* chiều: tại điểm bất động tập đã đóng dưới `succsOf`, nên completeness
suy ra bằng quy nạp trên `Reaches` **không cần chặn độ dài đường đi** — tức
không cần lập luận pigeonhole, thứ đã làm hướng "chặn số vòng" quá đắt.

| Chiều | Định lý | Trạng thái |
|---|---|---|
| Báo ⇒ có chu trình thật | `cycle_of_validate_finding` (qua `closure_sound`) | **Implemented** (định lý) |
| Có chu trình thật ⇒ được báo | `cycle_finding_of_reaches` (qua `closure_closed`, `mem_reachableFrom_of_reaches`) | **Implemented** (định lý) |

Mắt khóa là `closure_closed`: ngân sách **không thể cạn trước khi tập đóng**, vì
mỗi vòng chưa đóng thêm ít nhất một id mới và tập luôn nằm trong `gnodes`. Chứng
minh dùng `List.Nodup.length_le_of_subset` của Lean core; `addAll` được viết tay
thay cho `List.eraseDups` vì core không có bổ đề `Nodup` cho `eraseDups` và các
bổ đề vòng lặp của nó là `private`.

### Kiểm thử vi phân cạn — nay là bằng chứng **dư**, không phải thay thế

Vẫn giữ lại vì nó bắt được lỗi ở chỗ chứng minh không với tới: sai sót trong
chính phát biểu, hoặc trong `succsOf`/`gnodes`. So `inPriorityCycle` với
`refInCycle` (tìm theo độ sâu, không tập đã thăm, không dedupe).

| Số đỉnh | Số đồ thị | Bằng chứng | Hạng |
|---|---|---|---|
| 1 | 2 | `Tests.cycle_check_agrees_n1` | **Tested** (kernel kiểm) |
| 2 | 16 | `Tests.cycle_check_agrees_n2` | **Tested** (kernel kiểm) |
| 3 | 512 | `#eval agreeAll 3` ⇒ `true` | **Evaluated** — chạy biên dịch, kernel **không** kiểm |
| 4 | 65536 | `#eval agreeAll 4` ⇒ `true` | **Evaluated** — chạy biên dịch, kernel **không** kiểm |

Hai dòng cuối thuộc trust base (kết quả của trình biên dịch, không của kernel),
đúng ranh giới mà [ADR-0020](decisions/0020-untrusted-search-kernel-certificate.md)
vạch ra. Đồ thị từ 5 đỉnh trở lên **chưa kiểm**.

n=3 trước đây là kernel kiểm; đã **hạ xuống `#eval`** vì nó tốn ~40s mỗi lần
build và vai của nó chỉ còn là bằng chứng dư — định lý completeness phủ **mọi**
kích thước đồ thị, nên không có gì phụ thuộc vào các lần chạy này. Build lạnh
nhờ đó về 30.7s.

### Mọi kết quả đã quét đều kèm bảo đảm không có chu trình ưu tiên

Hệ quả trực tiếp của completeness, không cần sửa `resolved`:

| Định lý | Khẳng định |
|---|---|
| `no_priority_cycle_of_validate_nil` | `validate = []` ⇒ không norm nào nằm trên chu trình |
| `no_priority_cycle_of_consistentOn` | `analyze = .consistentOn _ _` ⇒ không có chu trình |
| `no_priority_cycle_of_conflict` | `analyze = .conflict _ _ _` ⇒ không có chu trình |
| `no_priority_cycle_of_conditionalConflict` | `analyze = .conditionalConflict _ _ _ _` ⇒ không có chu trình |

**Chuỗi bổ đề mà bảo đảm này dựa vào** — đọc từ dưới lên:

```
mem_addAll, nodup_addAll, succsOf_subset_gnodes        (tính chất của addAll / gnodes)
        ↓
subset_closure, closure_subset_gnodes, closure_closed   (closure đạt điểm bất động và đã đóng)
        ↓
mem_reachableFrom_of_reaches                            (Reaches ⇒ được thu thập)
        ↓
inPriorityCycle_of_reaches                              (⇒ cờ Bool bật)
        ↓
cycle_finding_of_reaches                                (⇒ finding có trong validate)
        ↓
no_priority_cycle_of_validate_nil                       (phản đảo: validate = [] ⇒ không chu trình)
        ↓
validate_nil_of_consistentOn / _of_conflict / _of_conditionalConflict
        ↓
no_priority_cycle_of_consistentOn / _of_conflict / _of_conditionalConflict
```

Một mắt nữa khiến phát biểu **có nghĩa** chứ không chỉ đúng hình thức:
`succsOf_eq_overrideIds_of_validate_nil` (D42) — sau một lần validate sạch, các
bước của đồ thị `Reaches` đi qua **chính** trường `overrides` của norm. Thiếu nó,
`succsOf` về nguyên tắc có thể tra ra một norm khác trùng id, và "không có chu
trình" sẽ nói về một đồ thị khác với đồ thị người đọc nghĩ tới.

Nghĩa là hiểm họa "chu trình 3 norm làm mọi cặp trông như đã giải quyết" **không
thể lọt qua `analyze`**: nếu có chu trình thì kết quả là `.invalid`, không bao
giờ là một khẳng định về nhất quán hay xung đột. Ca kiểm:
`Tests.fixed_has_no_priority_cycle`.

| G2.11 | Lệnh báo cáo `pipeline/report.py` (D55–D57): chạy `lake build`, in JSON từ `eval/report/Dump.lean`, ghép với `data/segmented` và sổ phủ. Với mỗi kết quả chính báo cáo nêu **định lý kernel** (đọc phát biểu từ mã nguồn) và việc máy diễn giải có **khớp** phát biểu đó không; kết quả không có định lý ghi «chưa có định lý kernel cho kết quả này» (cờ `noModalityClash`, ưu tiên, finding về act, tổng sổ phủ, loại kết quả của ca FAIL). 31 test Python (11 bộ tách + 20 báo cáo), gồm các từ chối `reviewed` | **Tested** (Python, không tin cậy); không phải kernel |
| G2.12 | D54 (mức chi tiết nguồn của 5.11-ii, C22–C24) **đã gộp vào `main` 2026-11-13**: norm 5.11-ii, C22, C23 trích «nhánh (ii)», C24 trích «nhánh (i)»; chỉ `AlcoholSaleRefs.refOutOfScope_set` đổi (`["C23","C24"]` thành `["C24"]`). Người duyệt đã xác nhận lại; hai mã sha256 trong phiếu đã cập nhật. Xem `eval/cases/RECORD.md` | **Đã làm** (ghi nhận) |
| G2.13 | Hỏi một tình huống (FR17, B1): câu trả lời của `ask.py` là câu trả lời của bộ chạy ca có định lý; `--proof` viết tệp Lean kernel kiểm. Test `pipeline/tests/test_ask.py` (107 ca); cảnh báo «lần đầu dùng act ở khoản» trên phiếu duyệt (B3, `acts.py`, `test_acts.py`; đo post-hoc ở `mutation-posthoc-acts.md`) | **Tested** (Python, không tin cậy); câu trả lời dựa trên `runCase_pass_sound` |
