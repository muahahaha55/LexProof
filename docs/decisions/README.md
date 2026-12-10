# Quyết định kiến trúc (ADR)

Khuôn **MADR**. Mỗi tệp một quyết định, số tăng dần, không sửa nội dung cũ —
muốn đổi thì thêm ADR mới và đánh dấu cái cũ là superseded.

Mỗi ADR có hai trạng thái khác nhau, đừng lẫn:

- **Status** — trạng thái của *quyết định*: `Accepted`, `Proposed`,
  `Superseded`.
- **Trạng thái cài đặt** — trạng thái của *code*: `Implemented`, `Planned`,
  `Open`.

Một quyết định có thể `Accepted` mà vẫn `Planned`: đã chốt làm, chưa viết code.

## Đã cài (Implemented)

| ADR | Quyết định |
|---|---|
| [0001](0001-incompatible-modalities.md) | Cặp modality xung đột: obligation~prohibition và permission~prohibition; **không** obligation~permission |
| [0002](0002-cond-syntax-tree-option-eval.md) | `Cond` là cây cú pháp; `eval` trả `Option Bool`, `none` = dị dạng |
| [0003](0003-open-concepts-as-finite-parameters.md) | Khái niệm mở là tham số hữu hạn `P`, mỗi khái niệm một `Bool`, tính vào ngân sách |
| [0004](0004-act-as-opaque-glossary-id.md) | `act` là id mờ từ glossary, không có cấu trúc |
| [0005](0005-exceptions-vs-priority.md) | Ngoại lệ đổi *khi nào* áp dụng; ưu tiên giải quyết hai norm *cùng* áp dụng; không lex specialis ngầm |
| [0006](0006-defer-subject-and-time.md) | Hoãn chủ thể và thời gian; `S` do người gọi cung cấp |
| [0007](0007-keep-level2-fields-in-sourceid.md) | Giữ `docId`, `docType`, `effective` trong `SourceId` cho Level 2 |
| [0008](0008-report-conditional-conflicts.md) | Xung đột có điều kiện được báo riêng, kèm tên tham số |
| [0009](0009-own-finite-class-no-mathlib.md) | Miền hữu hạn, không Mathlib, tự viết lớp `Finite` |
| [0010](0010-axiom-whitelist-decide-only.md) | Axiom theo whitelist; chỉ `decide`; cấm `native_decide`, `bv_decide`, `sorryAx` |
| [0012](0012-scope-level1-now.md) | Chỉ Level 1; Level 2 về sau |
| [0013](0013-directional-priority-and-cycles.md) | `resolved` chỉ đúng khi **đúng một** norm override norm kia (XOR); override lẫn nhau là finding chu trình; `Audit.resolutions` ghi norm thắng |
| [0014](0014-compare-pairs-by-index.md) | So cặp **không thứ tự**, mỗi cặp một lần, bỏ cặp khác `act`; ID trùng là finding |
| [0015](0015-characterize-conflict-labels.md) | Ngữ nghĩa (a) cho hai nhãn, **có định lý đặc trưng**: `conflict_all_params`, `conditionalConflict_split` |
| [0017](0017-wellformedness-validator-first.md) | Validator chạy trước bộ kiểm; `unknown` chỉ còn là chốt fail-closed. `analyze` là điểm vào duy nhất; search nằm trong `LexProof.Internal` |
| [0021](0021-integrity-constraint-valid.md) | `Atoms.valid` loại các cặp `(π, s)` không thể xảy ra; mọi định lý nói rõ "trên phần valid"; `Scope` ghi số điểm bị loại trên tổng. **`valid` nằm trong trust base** |

## Đã cài một phần (Planned phần còn lại)

| ADR | Đã có | Còn thiếu |
|---|---|---|
| [0011](0011-trust-boundary-human-approval.md) | Tách `LexProof/` khỏi `pipeline/`; LLM sinh dữ liệu chứ không sinh mã | Cơ chế cưỡng chế phê duyệt; `Laws/` có một mô-đun **nháp chưa duyệt** (`AlcoholSale`), chỉ có docstring làm cờ |
| [0016](0016-reference-catalog-from-segmenter.md) | Danh mục tham chiếu đã là **tham số** của `validate`, và tham chiếu treo đã bị bắt | Danh mục chưa do segmenter sinh, chưa có bước duyệt, chưa ghi vào `Scope`; chưa phân biệt "treo" với "trỏ tới phần chưa mã hóa" |
| [0018](0018-scope-lists-parameter-names.md) | `Scope.validExcluded`/`validTotal` nói **bao nhiêu** điểm bị loại trên tổng; `Scope.docId` là `Option` và danh sách lẫn văn bản là finding | `Scope` chưa liệt kê **tên** tham số khái niệm mở, chưa nói *điểm nào* bị `valid` loại, chưa có trạng thái duyệt, chưa có danh sách điều khoản bỏ qua |
| [0022](0022-atom-table-valuation-situation.md) | Bảng atom + phép gán, finding của bảng, kiểm theo cặp không ràng buộc và `analyzeP` (tầng **bổ sung**, không sửa `Atoms`/`Finite`/`analyze`) | Chưa: ràng buộc trong bộ kiểm, `Scope` và D23 mới, bảng thật, thay hẳn `Atoms S P` (khẳng định rộng vẫn mở) |
| [0023](0023-report-command.md) | Báo cáo chỉ do lệnh sinh; mỗi kết quả chính nêu định lý kernel hoặc «chưa có định lý kernel cho kết quả này» |
| [0027](0027-glossary-shared-atoms.md) | Bảng thuật ngữ dùng chung cho act và atom (FR2), gộp theo id, chặn thuật ngữ chưa duyệt |
| [0028](0028-derived-norms.md) | Norm suy ra (cách đọc luật không viết thẳng), kiểm riêng một lần thứ hai, không đổi kết luận về chữ luật |
| [0029](0029-act-entailment-edges.md) | Cạnh kéo theo giữa các hành vi (suy ra trong Lean, có chứng minh), duyệt theo nhu cầu; module gộp `Law44`; phiếu không mất hiệu lực khi bảng thuật ngữ chỉ thêm mục |
| [0030](0030-drafting-defects.md) | Dấu hiệu lỗi soạn thảo (norm chết, norm thừa, ngoại lệ không kích hoạt) bằng chứng nhân do công cụ tìm, kernel kiểm; mở rộng phạm vi Level 1 ở mức Should |
| [0031](0031-scope-down-for-thesis.md) | Thu gọn yêu cầu cho bản đồ án: FR4 Won't; FR5 đạt ở mức bộ in tất định; N5, N8, N9 xuống Should |
| [0032](0032-open-level-2.md) | Mở Level 2 (thứ bậc, thời gian, dẫn chiếu chéo); thêm nghị định hướng dẫn Luật 44 và một luật khác lĩnh vực; kết quả Level 2 là ứng viên đến khi có định lý liên kết |
| [0033](0033-api-batch-translation.md) | Dịch theo lô qua API; ranh giới tin cậy và bước duyệt không đổi; ghi model, prompt, tham số để tái lập |
| [0034](0034-repair-scope.md) | Trọng tâm là kiểm chứng và đề xuất sửa: sửa bản mã hóa có chứng minh S1–S4 (mở lại FR4), đề xuất sửa văn bản có chứng minh (FR15); chatbot chỉ là giao diện, sau Level 2 |
| [0035](0035-level-2-definition.md) | Định nghĩa Level 2 (Accepted): câu hỏi tại thời điểm và tình huống, đầu vào có nguồn, quy tắc M1–M4, phát hiện X1–X7, ba định lý L2-a/b/c, điều kiện «Level 2 xong» |
| [0036](0036-level-2-core-design.md) | Thiết kế `Core` cho Level 2 (Accepted): lớp bọc `DocNorm` quanh `Norm` không đổi, khoảng hiệu lực theo đơn vị, quan hệ có nguồn (thêm `authorizesOverride`, ưu tiên có phạm vi), lát cắt thời gian, thứ tự M3 > M4a > M1 > M2, M4b → X4; bước S1–S4 |
| [0037](0037-partial-suspension.md) | Tạm ngừng một phần của đơn vị (Accepted): quan hệ `suspendsPart`, cách đọc là phép thay atom có duyệt; thiếu cách đọc ⇒ không biết |
| [0038](0038-repair-design.md) | Thiết kế sửa bản mã hóa (b) và đề xuất sửa văn bản (c), Level 1 (Proposed): so sánh phiên bản có chứng minh, kiểm tăng dần, S1–S4 thành một hàm kiểm có định lý, toán tử C1–C8 không xếp hạng |
| [0039](0039-local-web-system.md) | Hệ thống web chạy trên máy (Accepted): tải văn bản lên, tách, dịch (dán tay hoặc model mở qua Ollama), kiểm, Lean bản nháp, duyệt trên web; fine-tune để sau |
| [0040](0040-question-in-words.md) | Hỏi bằng lời qua Qwen3.5-9B trên web (Accepted): model chỉ đổi câu hỏi thành sự kiện trong bảng đã duyệt, người dùng xác nhận, câu trả lời tất định do kernel tính; trang đọc kết quả; thay phần «chatbot sau Level 2» của ADR-0034 |
| [0026](0026-promote-reviewed-translation.md) | Đưa bản dịch đã duyệt vào `Laws` qua phiếu ghim sha256; module có định lý kernel; build hỏng thì hoàn tác |
| [0025](0025-run-command-draft-path.md) | Một lệnh cho đường nháp: gộp bản dịch đã kiểm, chạy Lean, báo cáo nháp vào `eval/run/` |
| [0024](0024-translation-manual-paste.md) | Bước dịch dán tay: LLM trả JSON, `check` từ chối bịa trích dẫn và khoản bị bỏ, bản nháp Lean nằm ngoài `Laws` |

## Chưa quyết định (Open / Proposed)

| ADR | Câu hỏi |
|---|---|
| [0019](0019-back-translation-renderer.md) | Dịch ngược bằng LLM hay renderer tất định? Khuynh hướng: **tất định**, vì LLM có lỗi tương quan với bước dịch xuôi |
| [0020](0020-untrusted-search-kernel-certificate.md) | Cho phép phép tìm kiếm chạy đã biên dịch, nhưng mọi kết luận "đã kiểm chứng" phải có chứng chỉ kernel kiểm. Điểm cốt lõi: **chỉ khẳng định tồn tại có chứng chỉ nhỏ**; khẳng định nhất quán thì không, nên không được lợi gì |

## Thứ tự phụ thuộc giữa các việc còn lại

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
