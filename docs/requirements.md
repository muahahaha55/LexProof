# LexProof — Yêu cầu và truy vết

Mục lục:

- [LexProof — Đặc tả yêu cầu](#requirements)
- [LexProof — Ma trận truy vết và bảng khẳng định](#traceability)

<a id="requirements"></a>

## LexProof — Đặc tả yêu cầu

Khuôn theo **ISO/IEC/IEEE 29148**: mỗi yêu cầu có ID duy nhất, một phát biểu
"phải" (shall), độ ưu tiên MoSCoW, tiêu chí chấp nhận (AC), phương pháp kiểm
chứng (Proof | Test | Review | Demo) và trạng thái.

**Trạng thái** chỉ nhận một trong ba giá trị:

| Trạng thái | Nghĩa |
|---|---|
| **Implemented** | Có **định lý** hoặc **ca kiểm thử kernel kiểm** chống lưng |
| **Tested** | Có ca kiểm thử chạy được, nhưng không phải kernel kiểm (script, CI), hoặc kernel kiểm nhưng chỉ **một ví dụ** chứ không phải mệnh đề tổng quát |
| **Evaluated** | Chỉ chạy bằng trình biên dịch (`#eval`); kernel **không** kiểm. Là chẩn đoán, không phải chứng minh |
| Planned | Đã quyết định, chưa có code |
| Open | Chưa quyết định xong |

Phân biệt này là có chủ ý: "Implemented" **không** được dùng cho thứ chỉ chạy
thử. Ví dụ: `docIdsOf` không phụ thuộc thứ tự đầu vào là **Tested một ví dụ**,
và phép so cạn trên đồ thị 4 đỉnh là **Evaluated**.

Phạm vi: **Level 1** — nhất quán *trong một* văn bản ([ADR-0012](decisions.md#adr-0012)).
Level 2 (giữa các văn bản, tại một thời điểm) đã mở ([ADR-0032](decisions.md#adr-0032)) và được
định nghĩa ở [ADR-0035](decisions.md#adr-0035); yêu cầu là FR16.

Chi tiết thiết kế: [design.md#design-core](design.md#design-core). Ma trận truy vết:
[requirements.md#traceability](requirements.md#traceability).

---

### 1. Yêu cầu chức năng

#### FR1 — Phân đoạn văn bản
- **Phát biểu**: Hệ thống phải phân đoạn văn bản thành phần/chương/điều/khoản/điểm,
  gán ID ổn định, và phân giải các tham chiếu nội bộ.
- **Ưu tiên**: Must
- **AC**: ID là duy nhất trong văn bản; mọi tham chiếu không phân giải được đều
  được báo cáo, không bị bỏ qua.
- **Kiểm chứng**: Test
- **Trạng thái**: **Implemented cho một văn bản** (2026-11-25). `pipeline/segment.py` tách Luật 44/2019/QH14 thành chương/điều/khoản/điểm, tất định, kèm kiểm tra S1–S5 và test; kết quả ở `data/segmented/`. Tham chiếu nội bộ: mọi module `Laws` dùng `ClauseRef` (`Core/ClauseRef.lean`) và có định lý `refs_parse`; tham chiếu treo bị bắt qua `catalog`. **Chưa có**: văn bản thứ hai, kiểm độc lập bộ tách.

#### FR2 — Glossary
- **Phát biểu**: Hệ thống phải có glossary ánh xạ thuật ngữ sang kiểu Lean và
  sang act id.
- **Ưu tiên**: Must
- **AC**: Thuật ngữ chưa có trong glossary bị chặn (không tự suy diễn) cho đến
  khi người duyệt thêm vào.
- **Kiểm chứng**: Test
- **Trạng thái**: **Implemented** (2026-11-25, ADR-0027). Bảng `data/glossary/44-2019-QH14.json`: 40 act, 90 atom; 128 mục đã duyệt qua 4 phiếu, 2 bị bác, 0 chờ. `promote.py` từ chối thuật ngữ chưa `approved`; phiếu duyệt bản dịch lập trên bảng cũ chỉ được dùng tiếp khi mọi thuật ngữ nó dùng giữ nguyên nghĩa (ADR-0029). **Ngoại lệ**: Điều 15 vẫn là bản dịch kiểu cũ, không theo bảng. Kiểu đích: `Act` là id chuỗi mờ ([ADR-0004](decisions.md#adr-0004)).

#### FR3 — Dịch điều khoản thành dữ liệu Lean
- **Phát biểu**: Hệ thống phải dịch mỗi điều khoản thành **dữ liệu** Lean
  (`Norm` với cây cú pháp `Cond`), không phải mã Lean tự do, kèm ID nguồn.
- **Ưu tiên**: Must
- **AC**: Mọi `Norm` truy được về đúng một điều khoản qua `Norm.source.article`.
- **Kiểm chứng**: Review + Test
- **Trạng thái**: **Tested** (bước dịch dán tay, ADR-0024: `pipeline/translate.py`, chưa chạy với LLM thật; tự động gọi API vẫn Planned). Lược đồ đích `Norm`/`Cond` đã
  **Implemented** — xem [design.md#design-core](design.md#design-core).

#### FR4 — Sửa lỗi có giới hạn
- **Phát biểu**: Hệ thống phải thử sửa lỗi dịch tối đa N vòng, sau đó đánh dấu
  điều khoản là "not encoded".
- **Ưu tiên**: ~~Must~~ ~~Won't (bản đồ án)~~ **Should (giai đoạn 2)**, [ADR-0031](decisions.md#adr-0031), mở lại bởi [ADR-0034](decisions.md#adr-0034)
- **AC**: Không điều khoản nào bị loại bỏ mà không có bản ghi lý do.
- **Kiểm chứng**: Test
- **AC bổ sung (ADR-0034)**: bản sửa chỉ tới người duyệt khi kernel đã chứng minh S1 hợp lệ, S2 đúng ca kích hoạt, S3 cục bộ ngoài vùng khai báo, S4 không lùi.
- **Trạng thái**: **Planned** (giai đoạn 2, sau ADR-0033 và nhãn chuyên gia). Trước đó: Won't (bản đồ án). Không có dịch tự động nên không có vòng sửa tự động; dịch lại khi người duyệt bác do người làm (Điều 32 lần 2, Điều 5 lần 3). AC vẫn đúng: khoản không mã hóa luôn có lý do (`notEncoded`, lý do bác ghi vào module).

#### FR5 — Dịch ngược để đối chiếu
- **Phát biểu**: Hệ thống phải diễn đạt lại mỗi `Norm` thành tiếng Việt để
  người duyệt đối chiếu song song với văn bản gốc.
- **Ưu tiên**: Must
- **AC**: Norm chưa được duyệt không bao giờ vào tập đã phê duyệt (`Laws`).
- **Kiểm chứng**: Review
- **Trạng thái**: **Implemented ở mức tối thiểu** (2026-11-25, [ADR-0031](decisions.md#adr-0031)). Bộ in tất định `promote.words` diễn đạt mỗi norm thành lời trên phiếu duyệt, cạnh câu trích của luật (hướng «tất định» của [ADR-0019](decisions.md#adr-0019)). Dịch vòng bằng LLM: chưa làm, để cho nghiên cứu sau. 2026-12-10 (B4): phiếu có thêm mục «1a» đọc lại mỗi norm thành một câu (tính chất, hành vi, điều kiện, ngoại lệ) dùng **giải thích** của bảng thuật ngữ thay cho id (`promote.sentence`, `promote.say`); vẫn tất định, không dùng LLM.

#### FR6 — Mô hình chuẩn tắc
- **Phát biểu**: Hệ thống phải biểu diễn obligation/permission/prohibition,
  điều kiện, ngoại lệ, ưu tiên tường minh, và khái niệm mở dưới dạng tham số.
- **Ưu tiên**: Must
- **AC**: Hệ thống không bao giờ tự quyết định giá trị của một khái niệm mở.
- **Kiểm chứng**: Review + Proof
- **Trạng thái**: **Implemented** — `Modality`, `Cond`, `Norm.exceptions`,
  `Norm.priority`, tham số `P`.

#### FR7 — Kiểm tra xung đột ba/bốn kết quả
- **Phát biểu**: Hệ thống phải kiểm tra xung đột và trả về đúng một trong **năm**
  kết quả: `conflict` / `conditionalConflict` / `consistentOn scope` / `unknown`
  / `invalid` (khuyết điểm cấu trúc — không kiểm gì cả).
- **Ưu tiên**: Must
- **AC**: Không bao giờ phát biểu "văn bản đúng" một cách vô điều kiện; mọi
  khẳng định nhất quán đều kèm scope.
- **Kiểm chứng**: Proof
- **Trạng thái**: **Implemented** — `analyze` là **điểm vào duy nhất** (validate
  trước, rồi mới tìm; bộ kiểm nằm trong `LexProof.Internal` nên không bỏ qua
  được validator). `Result` có năm nhánh như trên, kèm các định lý
  (a)+(c) `conflict_of_witness`, (b) `not_conflict_of_consistentOn`,
  (d) `scopeOf_spec`/`analyze_scope`, (e) `conflict_all_params`/
  `conditionalConflict_split`. Mọi nhánh đều có ca kiểm thử.

#### FR8 — Validator well-formedness
- **Phát biểu**: Hệ thống phải chạy validator trước khi kiểm tra xung đột, phát
  hiện: tham chiếu treo, ID trùng, chỉ số atom không hợp lệ, chu trình ưu tiên.
  Nên (Should) phát hiện thêm norm không bao giờ áp dụng được.
- **Ưu tiên**: Must (bốn mục đầu) / Should (mục cuối)
- **AC**: Có test trên văn bản đã cố tình tiêm lỗi, mỗi loại lỗi một ca.
- **Kiểm chứng**: Test
- **Trạng thái**: **Implemented** — `validate` trong `LexProof/Verify/Validate.lean`
  bắt sáu loại (chỉ số atom qua kiểm **tĩnh** `Cond.wf`, trùng id, tham chiếu
  treo đối chiếu catalog truyền vào, override tới id không tồn tại, chu trình ưu
  tiên, lẫn `docId`), mỗi finding nêu tên norm sai.
  **Phát hiện chu trình ưu tiên có chứng minh cả hai chiều**:
  `cycle_of_validate_finding` (báo ⇒ có chu trình) và `cycle_finding_of_reaches`
  (có chu trình ⇒ được báo). Thuật toán lặp tới **điểm bất động**, không phải
  một số vòng cố định — xem [requirements.md#traceability](requirements.md#traceability) mục 4.
  Hệ quả đã chứng minh: **mọi** kết quả đã quét của `analyze` kèm bảo đảm không
  norm nào nằm trên chu trình `overrides` (`no_priority_cycle_of_consistentOn`
  và hai bản cho `conflict`/`conditionalConflict`), nên cấu trúc ưu tiên vòng
  tròn không thể bị báo thành nhất quán.
  **Id trùng nay cũng có định lý**: `nodup_ids_of_validate_nil` — validate sạch
  ⇒ id các norm đôi một khác nhau. Kèm theo
  `succsOf_eq_overrideIds_of_validate_nil`: khi đó bước của đồ thị ưu tiên
  **chính là** trường `overrides` của norm, nên phát biểu "không có chu trình"
  nói về đúng đồ thị mà người đọc nghĩ tới, không phải một đồ thị bị nhập nhằng
  tra cứu id.
  *Ghi chú*: mục Should (norm không bao giờ áp dụng được) **chưa làm**.
  `danglingFindings` và `unknownOverrideFindings` có định lý hai chiều từ 2026-12-17
  (`mem_danglingFindings_iff`, `mem_unknownOverrideFindings_iff`) và hệ quả của validate sạch
  (`references_in_catalog_of_validate_nil`, `overrides_known_of_validate_nil`). Phép so cạn trên đồ thị 3 và 4 đỉnh ở hạng
  **Evaluated** (`#eval`), không phải kernel.

#### FR9 — Phản ví dụ phát lại được
- **Phát biểu**: Hệ thống phải xuất phản ví dụ phát lại được, kèm ID nguồn của
  cả hai norm, diễn đạt bằng tiếng Việt.
- **Ưu tiên**: Must
- **AC**: Từ phản ví dụ, người duyệt tái lập được tình huống mà không cần đọc Lean.
- **Kiểm chứng**: Demo + Review
- **Trạng thái**: **Implemented** (2026-11-25). `counterexampleLines` (`Verify/AnalyzeReport.lean`) in mỗi cặp xung
  đột kèm id, tính chất và nguồn của hai norm, và tình huống bằng lời: tên atom, nhãn giá trị, khoản nguồn; khái niệm mở
  in riêng; «mọi atom khác: giá trị bất kỳ». Có test `decide` trong Lean. Dùng ở `edges.py draft`, `readings.py`,
  `run.py`, module do `promote.py` và `edges.py module` viết, và mục 5 của báo cáo `law44` (ví dụ thật: Điều 32 khoản 4 ×
  Điều 5 khoản 12). Tình huống là cái `analyzeP` tìm thấy đầu tiên, không phải tình huống nhỏ nhất.
#### FR10 — Báo cáo tiếng Việt
- **Phát biểu**: Hệ thống phải sinh báo cáo tiếng Việt nêu rõ scope (đã mã hóa /
  đã duyệt / đã bỏ qua) và trích dẫn điều khoản.
- **Ưu tiên**: Must
- **AC**: Báo cáo luôn có mục scope; không có mục scope thì không phát hành.
- **Kiểm chứng**: Review
- **Trạng thái**: **Implemented** (2026-11-25). `pipeline/report.py --module alcohol-sale --status draft|reviewed` và `--module law44 --status draft` (module gộp 15 điều; 9 mục: kết luận, phạm vi luôn có, định lý kernel, duyệt, kiểm qua cạnh, dấu hiệu lỗi soạn thảo, điều không được chứng minh, đầu ra Lean, nguồn gốc). `reviewed` cho `law44` bị từ chối khi chưa có bộ ca (FR12). Test: `test_report.py`, `test_report_promoted.py`.
- **Ràng buộc cho tầng báo cáo (D33)**: `Result.invalid` **không** mang `Scope`,
  và sẽ không mang. Khi có khuyết điểm cấu trúc thì **chưa kiểm gì cả**, nên
  không có phạm vi nào để báo. Báo cáo phải hiển thị nhánh này thành
  **"không kiểm được do có khuyết điểm cấu trúc"** kèm danh sách `Finding`,
  **không** được hiển thị như một phạm vi rỗng hay một kết quả nhất quán.
- **Ràng buộc thứ hai**: khi `valid` loại bỏ điểm, báo cáo nên kèm
  `excludedPoints` (một **hàm**, không phải trường của `Scope`) để người duyệt
  xem được *điểm nào* bị loại, chứ không chỉ số lượng.

#### FR11 — Audit axiom
- **Phát biểu**: Hệ thống phải audit axiom theo whitelist
  `{propext, Classical.choice, Quot.sound}`, từ chối mọi thứ khác kể cả
  `sorryAx`, và chạy trong CI.
- **Ưu tiên**: Must
- **AC**: CI đỏ khi có bất kỳ axiom ngoài whitelist hoặc bất kỳ `sorryAx`.
- **Kiểm chứng**: Test (trong CI)
- **Trạng thái**: **Implemented** — `LexProof/Cert/Audit.lean` cung cấp lệnh
  `#audit_axioms`, chạy khi `LexProof.lean` import module đó, nên **`lake build`
  trần và CI đều chạy nó**. Audit lấy danh sách khai báo **từ môi trường**
  (mọi module `LexProof.*` cộng file đang elaborate), nên không có danh sách tên
  viết tay nào để mục ruỗng; lần chạy 2026-12-17 phủ **5464 khai báo**. Nó so
  **tập** axiom với whitelist, không khớp theo tên — điều này thiết yếu vì axiom
  do `native_decide` sinh được đặt tên theo định lý, không theo tiền tố cố định.
  Một `axiom` khai trong module của ta cũng bị từ chối.
  **Negative test cố định trong CI** (`ci/audit-negative.sh`, chạy
  `ci/audit-negative/BadAxioms.lean` — ngoài thư viện nên `lake build` không
  thấy): file dùng `sorry`, `native_decide` và một `axiom`; CI đỏ nếu audit
  **không** từ chối cả ba. Hạng của negative test là **Tested** (script +
  Lean), không phải kernel.
  *Còn thiếu*: negative test nằm ở CI chứ không ở `lake build`, vì một ca như
  thế phải làm lệnh build đỏ. Sửa cả audit **và** script thì vẫn lọt.

#### FR12 — Bộ ca kiểm thử của chuyên gia
- **Phát biểu**: Hệ thống nên chạy bộ ca do chuyên gia soạn trên phần đã mã hóa
  và báo tỉ lệ đạt.
- **Ưu tiên**: Should
- **AC**: Có tỉ lệ đạt tính được, tách riêng trước và sau khi duyệt.
- **Kiểm chứng**: Test
- **Trạng thái**: **Partial** (2026-12-08). Đã có: bộ chạy ca có định lý (`Verify/Cases.lean`); 37 ca nhóm «bán» (đáp án lấy theo
  bản nháp AI, không độc lập); 70 ca `Law44` (`eval/law44-cases/`) và 14 ca Level 2 kèm phiếu mù. Chưa có: nhãn độc lập, tỉ lệ đạt
  theo nhãn chuyên gia.

#### FR13 — Phiên bản văn bản
- **Phát biểu**: Hệ thống có thể quản lý nhiều phiên bản văn bản theo ngày hiệu lực.
- **Ưu tiên**: Could
- **AC**: Chọn đúng phiên bản có hiệu lực tại một ngày cho trước.
- **Kiểm chứng**: Test
- **Trạng thái**: **Planned**. Trường đã để sẵn: `SourceId.docId`,
  `SourceId.docType`, `SourceId.effective` ([ADR-0007](decisions.md#adr-0007)).

#### FR14 — Dấu hiệu lỗi soạn thảo trong một văn bản
- **Phát biểu**: Trên phần đã mã hóa của một văn bản, hệ thống chỉ ra norm không bao giờ áp dụng, norm bị một norm khác
  cùng hành vi và cùng tính chất bao trùm, và ngoại lệ không bao giờ kích hoạt. Kết quả báo riêng, không phải xung đột,
  không đổi kết luận nhất quán.
- **Ưu tiên**: Should
- **AC**: Mỗi mục «sạch» có định lý kernel từ một chứng nhân; mỗi mục không có chứng nhân được báo «không biết», không bao
  giờ «sạch» và không bao giờ «là lỗi»; một chứng nhân sai làm build thất bại.
- **Kiểm chứng**: Test (`Verify/DraftingTests.lean`, `pipeline/tests/test_drafting.py`) và định lý trên `Laws/Law44Drafting.lean`
- **Trạng thái**: **Implemented** (2026-11-25, [ADR-0030](decisions.md#adr-0030)). Trên `Law44` (bản 2026-12-16):
  86 norm sống, 610 cặp không bao trùm, 8 ngoại lệ có kích hoạt; 0 mục «không biết».

---

#### FR15 — Đề xuất sửa văn bản
- **Phát biểu**: Với một xung đột có chứng minh hoặc một dấu hiệu lỗi soạn thảo có chứng nhân, hệ thống sinh các phương án sửa
  văn bản từ một tập toán tử đóng (thêm ưu tiên, thêm ngoại lệ, thu hẹp điều kiện, sửa đích dẫn chiếu), mỗi phương án kèm chứng
  minh kernel rằng xung đột đó hết và không sinh xung đột mới trên phần đã mã hóa, cùng danh sách tình huống đổi kết quả.
- **Ưu tiên**: Should (giai đoạn 2)
- **AC**: Không phương án nào được báo mà thiếu chứng minh; công cụ không chọn và không xếp hạng phương án theo giá trị pháp lý;
  phương án không vào `Laws`; kết luận chỉ ở dạng «hết xung đột trên phần đã mã hóa».
- **Kiểm chứng**: Test trên xung đột gieo (`eval/mutation/`); người có chuyên môn luật đánh giá phương án
- **Trạng thái**: **Planned** ([ADR-0034](decisions.md#adr-0034)); cần ADR thiết kế trước khi viết mã.

#### FR16 — Nhất quán giữa các văn bản tại một thời điểm (Level 2)
- **Phát biểu**: Với một tập văn bản đã mã hóa kèm siêu dữ liệu đã duyệt (bậc hiệu lực, khoảng hiệu lực, quan hệ giữa văn bản,
  bảng đồng nhất atom), một tình huống `s` và một thời điểm `t`, hệ thống cho biết norm nào có hiệu lực và áp dụng, quy tắc xử lý
  xung đột M1–M4 có quyết được xung khắc không, và báo các phát hiện X1–X7; kết quả ba giá trị trong một cửa sổ thời gian W.
- **Ưu tiên**: Must (giai đoạn 2)
- **AC**: L2-a, L2-b, L2-c được kernel chứng minh, không `sorry`, `#audit_axioms` qua; trước đó mọi kết quả là «ứng viên», in
  riêng; X4 cho «không biết» kèm kết luận dưới từng cách đọc; công cụ không tuyên văn bản nào vô hiệu; kết quả Level 1 không đổi;
  đủ năm điều kiện «Level 2 xong» của ADR-0035 mục 7.
- **Kiểm chứng**: Proof (L2-a/b/c); Test trên bộ ca Level 2 có nhãn độc lập (như FR12)
- **Trạng thái**: **Partial** — bước S1 của [ADR-0036](decisions.md#adr-0036) (2026-11-29): lát cắt thời gian và
  **L2-a** có định lý (`sliceAt_congr`, `window_complete`, `checkWindow_sound`); ca C24 trên Luật 44 với Nghị quyết 66.18
  (`Laws/Level2Alcohol.lean`), dữ liệu `proposed`. Bước S2 (2026-11-29): X5, X6 trên giao diện ủy quyền Luật 44 với Nghị định
  24/2020 (`Laws/Level2Delegation.lean`), mỗi loại phát hiện có định lý đặc tả. Bước S2b (2026-11-29, bản nháp chưa duyệt): điền nội dung
  Nghị định 24/2020 vào 5 atom mở, có định lý về nghĩa của việc điền (`conflict_substAll_iff`). Bước S3 phần chung (2026-11-29): **L2-b**
  (`crossConflict_iff_slice`), **L2-c** (một định lý cho mỗi loại kết luận), xử lý xung đột M1, M2, M4a, M4b, phát hiện X1–X4, thử trên
  kho tổng hợp. Ca C24 (2026-11-30): tác động của Nghị quyết 66.18 lên Luật 44 tính theo ba
  cách đọc và ba giả định nhãn (`Laws/Level2C24.lean`), công cụ không chọn. Báo cáo Level 2 một cửa vào và L2-c chiều ngược cho M1, M2, M4a
  (2026-12-08, `Verify/ReportL2.lean`); tạm ngừng một phần (ADR-0037, Accepted; mục III Nghị quyết 66.18). Chưa có: nhãn đã duyệt (Q11, Q14, Q15), X7, `cites`, bộ ca
  Level 2 có nhãn độc lập. Kho văn bản:
  [corpus.md#corpus-level2](corpus.md#corpus-level2).

### 2. Yêu cầu phi chức năng

Nhóm theo đặc tính chất lượng **ISO/IEC 25010**.


#### FR17 — Hỏi một tình huống
- **Phát biểu**: Với một module đã duyệt, người dùng chọn một hành vi và các sự kiện (từ bảng atom đã duyệt, hoặc qua câu hỏi bằng
  lời mà model đọc thành sự kiện để người dùng xác nhận) và nhận câu trả lời của bản mã hóa: cấm, bắt buộc, được phép, xung đột,
  không norm nào áp dụng (kèm phạm vi), không biết (kèm sự kiện còn thiếu), ngoài phạm vi; kèm norm, nguồn, trạng thái duyệt.
- **Ưu tiên**: Should ([ADR-0040](decisions.md#adr-0040); B1, W4 trong `roadmap.md#plan`)
- **AC**: câu trả lời bằng câu trả lời của bộ chạy ca có định lý (`runCase_pass_sound`, `runCaseScoped`) trên mọi ca của hai bộ ca;
  không tự điền sự kiện; có thể xuất một tệp Lean mà kernel kiểm, chỉ dùng tiên đề cho phép; model không bao giờ đưa ra câu trả lời.
- **Kiểm chứng**: Test (`pipeline/tests/test_ask.py`: 37/37 ca nhóm «bán», 70/70 ca `Law44`; `test_askwords.py`); đo việc đọc câu
  hỏi ở `eval/askwords/`
- **Trạng thái**: **Implemented** (2026-12-10): `pipeline/ask.py`, `askwords.py`, trang `/ask` của `web.py`. Chất lượng đọc câu hỏi
  bằng lời mới đo trên bộ câu hỏi do AI soạn (không độc lập).
#### FR18 — Web vận hành được và an toàn dữ liệu
- **Phát biểu**: Web ([ADR-0039](decisions.md#adr-0039), [ADR-0040](decisions.md#adr-0040)) lưu trạng thái qua khởi động lại, giới hạn tải,
  không treo khi Lean hoặc model chậm, và khi mở cho nhiều người thì có tài khoản, vai trò, nhật ký thao tác và thời hạn giữ câu hỏi
  ([ADR-0041](decisions.md#adr-0041), [ADR-0042](decisions.md#adr-0042)).
- **Ưu tiên**: Should (giai đoạn 2; chưa phải đóng góp nghiên cứu)
- **AC**: việc dở khi máy chủ dừng là «bị ngắt», không bao giờ «xong»; Lean quá hạn cho «không biết», không cho câu trả lời; câu trả
  lời lấy từ bộ nhớ đệm chỉ khi mã băm mọi tệp Lean và câu hỏi trùng; người chưa đăng nhập không đọc được trang nào (trừ
  `/login`, `/reset` và `/healthz` rút gọn); tên người duyệt trên phiếu là tên tài khoản; câu hỏi chỉ chủ nhân và quản trị thấy, tự
  xóa sau 90 ngày; mật khẩu chỉ lưu dạng băm có muối.
- **Kiểm chứng**: Test (`test_store.py`, `test_web.py`, `test_auth.py`) và phép đo tải (`eval/load/results-2026-12-18.md`)
- **Trạng thái**: **Implemented cho một máy chủ** (2026-12-18). **Chưa có**: HTTPS (đặt sau reverse proxy), đặt lại mật khẩu tự phục
  vụ qua thư điện tử, xác thực hai bước, đóng gói Lean và model kèm theo, nhiều máy chủ dùng chung kho. Đo tải mới trên một máy
  dev (khoảng 27 câu hỏi mới mỗi phút, câu lặp lại dưới 1 giây).

#### 2.1 Functional suitability (đúng đắn chức năng)

##### N1 — Soundness
- **Phát biểu**: Mọi khẳng định về xung đột phải được chống lưng bởi một định lý
  mà kernel Lean chấp nhận, với axiom nằm trong whitelist.
- **Ưu tiên**: Must · **Mục tiêu**: 100%
- **AC**: `#print axioms` của mọi định lý kết luận ⊆ `{propext, Classical.choice, Quot.sound}`; không `sorryAx`.
- **Kiểm chứng**: Proof
- **Trạng thái**: **Implemented**. Đo được: mọi định lý chỉ dùng `propext`,
  `Classical.choice`, `Quot.sound`. Audit nay **tự động trong `lake build`**
  (FR11), nên khẳng định này được kiểm lại ở mỗi lần build thay vì mỗi lần ai đó
  nhớ chạy tay.

##### N2 — Honest scope (phạm vi trung thực)
- **Phát biểu**: Mọi khẳng định "nhất quán" phải nêu scope của nó, và không được
  phát biểu cho toàn văn bản khi còn norm chưa mã hóa hoặc chưa duyệt.
- **Ưu tiên**: Must · **Mục tiêu**: 100%
- **AC**: `Result.consistentOn` luôn mang `Scope`; không có API nào trả về
  "nhất quán" mà không có scope.
- **Kiểm chứng**: Proof + Review
- **Trạng thái**: **Implemented** ở mức kiểu dữ liệu — `consistentOn` bắt buộc
  mang `Scope`; `scopeOf_spec` và `analyze_scope` chứng minh scope nói đúng
  những gì đã kiểm; `not_conflict_of_consistentOn` chỉ kết luận trên `ns` truyền
  vào **và chỉ trên phần `valid`**; `Scope.validExcluded`/`validTotal` nói **bao
  nhiêu** điểm bị ràng buộc toàn vẹn loại bỏ trên tổng số
  ([ADR-0021](decisions.md#adr-0021)); `Scope.docId` là
  `Option String` qua `singleDocId?`, **không** phỏng đoán từ đầu danh sách, và
  danh sách lẫn nhiều văn bản là một finding. `Scope` vẫn chưa ghi **tên** tham
  số khái niệm mở, chưa nói *điểm nào* bị `valid` loại, và chưa ghi trạng thái
  duyệt ([ADR-0018](decisions.md#adr-0018)).

##### N3 — Fail-closed
- **Phát biểu**: Khi LLM lỗi, đầu vào dị dạng, hoặc vượt ngân sách tính toán, hệ
  thống phải trả `unknown` hoặc một finding; không được bỏ qua im lặng.
- **Ưu tiên**: Must
- **AC**: Mỗi đường lỗi có một ca test cho ra `unknown`, không ra `consistentOn`.
- **Kiểm chứng**: Test
- **Trạng thái**: **Implemented** trừ ngân sách. Đã có: `Cond.eval` trả
  `Option Bool` ([ADR-0002](decisions.md#adr-0002));
  `validate` chặn trước khi kiểm; danh sách rỗng là finding, **không bao giờ**
  `consistentOn`; `Audit.unevaluable` đi kèm **mọi** kết quả đã quét nên một
  `conflict` không che được norm chưa đánh giá được. Ca kiểm: `Tests` ca 4, 5, 9.
  **Chưa có**: phát hiện vượt ngân sách — `UnknownReason` vẫn chỉ có
  `malformedCondition`, không có `outOfBudget` (N8).

##### N4 — Faithfulness
- **Phát biểu**: Độ khớp giữa bản mã hóa và luật phải được đo trên bộ ca chuyên
  gia, trước và sau khi duyệt.
- **Ưu tiên**: Must · **Mục tiêu**: ≥95% sau khi duyệt *(giả định, cần hiệu chỉnh)*
- **AC**: Có số đo trên bộ ca; mọi ca trượt có bản ghi nguyên nhân.
- **Kiểm chứng**: Test + Review
- **Trạng thái**: **Partial**. Bằng chứng hiện có: phiếu duyệt từng norm của **một** người duyệt (Phong), có ghim sha256. Không đo được mục tiêu ≥95% khi chưa có người thứ hai hay bộ ca độc lập (FR12). Ghi thành giới hạn trong mọi báo cáo. Xem bảng G2 trong [requirements.md#traceability](requirements.md#traceability).

##### N6 — Traceability
- **Phát biểu**: Mọi kết luận phải truy được về điều khoản nguồn.
- **Ưu tiên**: Must · **Mục tiêu**: 100%
- **AC**: Mọi `Norm` có `source.article` khác rỗng; mọi phản ví dụ mang hai `SourceId`.
- **Kiểm chứng**: Review + Test
- **Trạng thái**: **Implemented** ở mức lược đồ (`SourceId.article` là trường bắt
  buộc, `Counterexample.sources` mang cả hai). Kiểm tra "khác rỗng" chưa có.

#### 2.2 Performance efficiency

##### N8 — Scale
- **Phát biểu**: Chi phí liệt kê là `|S| × |P| × số cặp norm`; hệ thống phải giữ
  trong ngân sách và trả `unknown` khi vượt.
- **Ưu tiên**: ~~Must~~ **Should** («đo và ghi giới hạn»), [ADR-0031](decisions.md#adr-0031)
- **Số đo theo chi phí mỗi điểm** (đo bằng `analyze` thật, `decide +kernel`, Windows, một máy; chi tiết và điều kiện:
  [experiments.md#situation-model-experiment](experiments.md#situation-model-experiment)): **2,3 đến 3,5 ms mỗi điểm** của miền
  `(tham số × tình huống)` của một module (2,3 ms ở cặp 5.5 × 10.6, 7 bit; 3,5 ms ở cặp 12.3.c × 13.2, 10,6 bit),
  cộng khoảng 0,12–0,15 giây mỗi module. Thời gian tuyến tính theo số điểm trong từng cặp (số mũ ≈ 1,06 từ 1 536
  đến 6 144 điểm). Quy ra:

  | Số điểm một module | Thời gian ước tính |
  |---|---|
  | 2^12 (4 096) | 9 đến 14 giây |
  | 2^14 (16 384) | 38 đến 57 giây |
  | 2^16 (65 536) | 150 đến 230 giây |

  *Trần kế hoạch* (theo thời gian, không theo số mũ): **60 giây ≈ 17 000 đến 26 000 điểm cho một module**.
  Với 75 cặp cùng act của biến thể mặc định (Σ 3 832 điểm), mỗi cặp là một module riêng: ≈ 20–25 giây
  (≈ 38 giây nếu kèm hệ quả `strong`).
  *Giới hạn của số đo*: chỉ hai cặp, cả hai cấm × cấm; chi phí mỗi điểm đổi ×1,5 giữa hai cặp, nên là khoảng,
  không phải hằng số; không đo bộ kiểm chiếu theo cặp; `decide` thường (không `+kernel`) thất bại ở 1 536 điểm
  với "maximum recursion depth".
  *Số cũ* ("2^12 ≈ 1 s, 2^14 ≈ 7 s, 2^16 ≈ 50 s, 2^18 thất bại") đo bằng `(List.range N).all` làm **đại diện**
  (proxy), không phải bằng `check`: nó thấp hơn chi phí thật khoảng 5 đến 8 lần (2^14 ≈ 0,43 ms mỗi điểm so với
  2,3–3,5 ms). **Không dùng số cũ để lập kế hoạch.**
- **AC**: Vượt ngân sách → `unknown(outOfBudget)`, không bao giờ im lặng hoặc treo.
- **Kiểm chứng**: Test
- **Trạng thái**: **Implemented theo nghĩa đã hạ** (2026-11-25). Không có `outOfBudget`. Fail closed nhờ giới hạn nhịp của Lean: quá giới hạn thì build thất bại và không có kết quả. Số đo: module gộp `Law44` (73 norm, 78 atom) build khoảng 330 giây; `Law44Drafting` khoảng 80 giây; một module có cạnh khoảng 43 giây (ADR-0029, ADR-0030).

#### 2.3 Reliability

##### N7 — Reproducibility
- **Phát biểu**: Toolchain và phụ thuộc phải được ghim; model, phiên bản prompt
  và log gọi LLM phải được lưu.
- **Ưu tiên**: Must
- **AC**: Build lại cho kết quả như cũ từ một commit; mỗi `Norm` do LLM sinh ra
  truy được về một lần gọi LLM cụ thể.
- **Kiểm chứng**: Review
- **Trạng thái**: **Implemented** (2026-11-25). Đã có: `lean-toolchain` ghim `v4.35.0`, không phụ thuộc ngoài; mọi bản dịch và prompt dán tay được lưu trong `eval/translate/` (thay cho log LLM, vì không gọi API); báo cáo ghi commit, sha256 module và đầu vào. Một lệnh chạy lại: `python pipeline/demo.py`; hướng dẫn cài đặt trong `README.md`.

#### 2.4 Usability (Interaction capability)

##### N10 — Usability
- **Phát biểu**: Thông báo phải đọc được mà không cần biết Lean.
- **Ưu tiên**: Must
- **AC**: 1–2 người duyệt không biết Lean hiểu đúng một phản ví dụ mẫu.
- **Kiểm chứng**: Demo + Review
- **Trạng thái**: **Partial**. Báo cáo, phiếu duyệt và kết quả đều bằng tiếng Việt, norm được diễn đạt thành lời (FR5). Người duyệt (Phong) đọc phiếu không cần biết Lean. Chưa có: thử với người thứ hai (bước đóng gói).

#### 2.5 Maintainability

##### N5 — Evaluability
- **Phát biểu**: Hệ thống phải đo được recall (tiêm xung đột vào bản sao văn bản)
  và precision (người duyệt đánh giá).
- **Ưu tiên**: ~~Must~~ **Should**, [ADR-0031](decisions.md#adr-0031) · **Mục tiêu**: TBD
- **AC**: *chưa định nghĩa được* — phụ thuộc mục tiêu số, xem báo cáo.
- **Kiểm chứng**: Test
- **Trạng thái**: **Partial**. Recall đo bằng gieo lỗi trên luật thật (`eval/entailment/`, E2: 23/23 ca cùng act; E5: 3/3 ca qua cạnh; 0 báo nhầm). Precision do người đánh giá phụ thuộc FR12.

##### N9 — Maintainability
- **Phát biểu**: Mỗi văn bản một module; thêm một văn bản không được sửa `Core`.
- **Ưu tiên**: ~~Must~~ **Should**, [ADR-0031](decisions.md#adr-0031)
- **AC**: Thêm một module `Laws/` mới không thay đổi file nào trong `Core/`.
- **Kiểm chứng**: Review
- **Trạng thái**: **Implemented** (kiểm thực tế 2026-11-25): từ 2026-11-19, 8 commit thêm 17 module `Laws` mà không đổi file nào trong `Core/`.

##### N12 — Build integrity
- **Phát biểu**: Một lệnh `lake build` trần và CI phải build mọi module.
- **Ưu tiên**: Must
- **AC**: `lake build` thất bại nếu bất kỳ file `.lean` nào trong `LexProof/`
  không biên dịch được.
- **Kiểm chứng**: Test
- **Trạng thái**: **Implemented**. `LexProof.lean` import mọi module; `lake build` trần chạy 132 jobs (2026-12-17).
  *Lưu ý về cách kiểm*: `touch` **không** phải phép thử hợp lệ — Lake băm nội
  dung file, không xem mtime, nên `touch` rồi build sẽ báo `Replayed`. Muốn buộc
  build lại thì xóa artifact trong `.lake/`.
  *Lưu ý phạm vi*: việc kiểm axiom là FR11; nó chạy trong cùng lệnh `lake build`.
  *Lý do có yêu cầu này*: 4 module từng bị loại khỏi build mà không ai biết.

#### 2.6 Security / Legal

##### N11 — Legal & ethical
- **Phát biểu**: Hệ thống chỉ dùng văn bản công khai; đầu ra phải được gắn nhãn
  là hỗ trợ ra quyết định, không phải tư vấn pháp lý.
- **Ưu tiên**: Must
- **AC**: Mọi báo cáo có dòng nhãn; không có dữ liệu không công khai trong `data/`.
- **Kiểm chứng**: Review
- **Trạng thái**: **Implemented** (2026-11-25). Mọi báo cáo và `README.md` có dòng «Không phải tư vấn pháp lý»; `data/` chỉ chứa văn bản công khai (Luật 44/2019/QH14 từ Công báo). Nguồn và điều kiện dùng ghi trong `README.md` và `data/README.md`.

---

### 3. Đặc tính ISO/IEC 25010 chủ động để ngoài phạm vi

| Đặc tính | Lý do |
|---|---|
| **Security** (xác thực, phân quyền, mã hóa) | Với lõi Lean và công cụ dòng lệnh: ngoài phạm vi (cục bộ, dữ liệu công khai); chỉ giữ *trust boundary* ([ADR-0011](decisions.md#adr-0011)). Với **web**: trong phạm vi từ 2026-12-18, xem FR18 ([ADR-0041](decisions.md#adr-0041), [ADR-0042](decisions.md#adr-0042)); mã hóa dữ liệu lưu trữ vẫn ngoài phạm vi. |
| **Compatibility** (liên thông với hệ legal-tech khác) | Không có bên thứ ba tiêu thụ đầu ra trong phạm vi đồ án. |
| **Portability** (triển khai web/mobile, đa nền) | Chỉ cần chạy trên máy dev (Windows) và CI (ubuntu). Toolchain ghim là đủ. |
| **Safety** (bổ sung ở 25010:2023) | Hệ thống không điều khiển thiết bị và không tự động ra quyết định pháp lý; rủi ro được xử lý bằng N11 và bắt buộc có người duyệt. |

Các đặc tính **trong** phạm vi: Functional suitability (N1, N2, N3, N4, N6),
Performance efficiency (N8), Reliability (N7), Usability (N10),
Maintainability (N5, N9, N12).

<a id="traceability"></a>

## LexProof — Ma trận truy vết và bảng khẳng định

Tài liệu này trả lời hai câu hỏi: **mỗi yêu cầu được hiện thực ở đâu**, và
**mỗi khẳng định của hệ thống dựa trên bằng chứng gì** — kèm phần quan trọng
hơn: **bằng chứng đó *không* bao phủ cái gì**.

Nguồn: [requirements.md](requirements.md), [design.md#design-core](design.md#design-core),
[decisions/](decisions.md#muc-luc).

---

### 1. Ma trận truy vết

Cột **Lean** ghi khai báo thật trong code; `—` nghĩa là chưa có.

#### 1.1 Yêu cầu chức năng

Cập nhật 2026-12-17. «Trạng thái» theo mục yêu cầu ở trên. Cột test ghi tệp hiện có; bảng này không phải kết quả chạy test.

| YC | Phần tử thiết kế | Khai báo / định lý Lean | Test / eval | Trạng thái |
|---|---|---|---|---|
| FR1 | Tách đoạn | `pipeline/segment.py`; `Core/ClauseRef.lean` (`ClauseRef.render_parse_allRefs`) | `test_segment.py` (S1–S5) | Implemented cho từng văn bản; chưa phân giải hết tham chiếu giữa các điều; chưa kiểm độc lập bộ tách |
| FR2 | Bảng thuật ngữ ([ADR-0004](decisions.md#adr-0004)) | `Act` (kiểu đích); `data/glossary/` | `test_glossary.py` | Implemented (Điều 15 còn dịch kiểu cũ, không theo bảng) |
| FR3 | Dịch thành dữ liệu; lược đồ `Norm` | `Norm`, `Cond`, `SourceId`; `pipeline/translate.py`, `localmodel.py`, `outschema.py` | `test_translate.py`, `test_outschema.py`, `test_localmodel.py`; `eval/localmodel/` | Tested: dán tay đã dùng; model trên máy chưa đạt ngưỡng W2; API chưa làm |
| FR4 | Vòng sửa (Loop A) | — | `eval/patches/` (một bản sửa làm tay) | Planned |
| FR5 | Dịch ngược ([ADR-0019](decisions.md#adr-0019)) | `promote.words`, `promote.sentence` (Python) | `test_promote.py` | Implemented ở mức tối thiểu (tất định, không LLM) |
| FR6 | `Core` lược đồ chuẩn tắc | `Modality`, `Cond`, `Norm.exceptions`, `Norm.priority`, tham số `P`, `Norm.applies` | `smoke_conflict`, `smoke_consistent` | Implemented |
| FR7 | `Verify` bộ kiểm; `Result` năm nhánh | `analyze`, `analyzeP`, `analyzeReport`; `conflict_of_witness`, `not_conflict_of_consistentOn`, `conflict_all_params`, `conditionalConflict_split`, `no_priority_cycle_of_*` | `Smoke.*`, `Verify/Tests.lean` | Implemented |
| FR8 | Validator ([ADR-0017](decisions.md#adr-0017), [ADR-0021](decisions.md#adr-0021)) | `validate`; `wf_of_validate_nil`, `cycle_of_validate_finding`, `cycle_finding_of_reaches`, `nodup_ids_of_validate_nil`, `mem_danglingFindings_iff`, `mem_unknownOverrideFindings_iff`, `references_in_catalog_of_validate_nil`, `overrides_known_of_validate_nil` | `Verify/Tests.lean` | Implemented (mục Should «norm không bao giờ áp dụng» là FR14) |
| FR9 | Phản ví dụ bằng lời | `Counterexample`, `counterexample_fields_correct`; `counterexampleLines` (`Verify/AnalyzeReport.lean`) | test `decide` trong Lean | Implemented (tình huống tìm thấy đầu tiên, chưa phải nhỏ nhất) |
| FR10 | Báo cáo tiếng Việt | `pipeline/report.py`, `report_promoted.py`; `eval/report/Dump.lean` | `test_report.py`, `test_report_promoted.py` | Implemented; báo cáo `law44` còn là `draft` |
| FR11 | Audit axiom | `Cert.allowedAxioms`, `#audit_axioms`, `#audit_encapsulation` | mỗi `lake build` (5464 khai báo, 2026-12-17); CI `ci/audit-negative.sh` | Implemented |
| FR12 | Ca chuyên gia | `Verify/Cases.lean`, `CasesScoped.lean` | `eval/cases/`, `eval/law44-cases/` | Partial (chưa có nhãn độc lập) |
| FR13 | Phiên bản văn bản | `SourceId.docId`, `.docType`, `.effective`; lát cắt thời gian của FR16 | `Verify/TimelineTests.lean` | Planned cho nhiều phiên bản của một văn bản |
| FR14 | Lỗi soạn thảo ([ADR-0030](decisions.md#adr-0030)) | `Verify/Drafting.lean`, `Laws/Law44Drafting.lean` | `Verify/DraftingTests.lean`, `test_drafting.py` | Implemented |
| FR15 | Đề xuất sửa văn bản ([ADR-0034](decisions.md#adr-0034)) | — | — | Planned ([ADR-0038](decisions.md#adr-0038) chờ duyệt) |
| FR16 | Level 2 ([ADR-0035](decisions.md#adr-0035), [ADR-0036](decisions.md#adr-0036), [ADR-0037](decisions.md#adr-0037)) | L2-a `sliceAt_congr`, `window_complete`, `checkWindow_sound`; L2-b `crossConflict_iff_slice`; L2-c `resolve_m1`, `resolve_m2`, `resolve_winsCond`, `resolve_disagree`, `resolve_unresolved`; `analyzeL2` | `Verify/*Tests.lean` của Level 2, `Laws/Level2*.lean` | Partial: phần chung đã chứng minh; dữ liệu `proposed`, mọi kết quả là ứng viên; chưa có X7, `cites`, bộ ca có nhãn. Tạm dừng tới 2027-01-01 |
| FR18 | Web vận hành ([ADR-0041](decisions.md#adr-0041), [ADR-0042](decisions.md#adr-0042)) | — *(công cụ Python, ngoài biên tin cậy)*; `pipeline/store.py`, `auth.py`, `web.py` | `test_store.py`, `test_auth.py`, `test_web.py`; `eval/load/` | Implemented cho một máy chủ; chưa HTTPS, chưa đặt lại qua thư điện tử |
| FR17 | Hỏi một tình huống ([ADR-0040](decisions.md#adr-0040)) | `runCase_pass_sound`, `runCaseScoped`; `pipeline/ask.py`, `askwords.py`, `web.py` | `test_ask.py`, `test_askwords.py`, `test_web.py`; `eval/askwords/` | Implemented; việc đọc câu hỏi mới đo trên câu do AI soạn |

#### 1.2 Yêu cầu phi chức năng

| YC | Phần tử thiết kế | Khai báo / định lý Lean | Test / eval | Trạng thái |
|---|---|---|---|---|
| N1 Soundness | [ADR-0010](decisions.md#adr-0010) | `isConflictAt_eq_true_iff`, `conflict_of_witness`, `not_conflict_of_consistentOn` | `#audit_axioms` trong `lake build` | Implemented |
| N2 Honest scope | `Result`, `Scope`, `ReviewStatus` | `Result.consistentOn` bắt buộc mang `Scope`; `analyzeReport_core` | `smoke_consistent` | Implemented ở mức kiểu; `Scope` chưa ghi tên tham số và trạng thái duyệt ([ADR-0018](decisions.md#adr-0018)) |
| N3 Fail-closed | [ADR-0002](decisions.md#adr-0002), [ADR-0017](decisions.md#adr-0017) | `Cond.eval : … → Option Bool`, `validate`, `Result.invalid` | `Verify/Tests.lean` ca 4, 5, 9 | Implemented trừ ngân sách (không có `outOfBudget`) |
| N4 Faithfulness | [ADR-0011](decisions.md#adr-0011) | — (không chứng minh được) | phiếu duyệt của một người; `pipeline/gate.py`, `test_gate.py` | Partial (chưa có người thứ hai, chưa đo ≥95%) |
| N5 Evaluability (Should) | Tiêm xung đột | — | `eval/mutation/`, `eval/entailment/` | Partial (recall đo trên lỗi gieo; precision phụ thuộc FR12) |
| N6 Traceability | `SourceId` | `SourceId.article`, `Counterexample.sources`, `Scope.articles` | `smoke_conflict` | Implemented mức lược đồ (chưa kiểm «khác rỗng») |
| N7 Reproducibility | Ghim toolchain | — | `lean-toolchain` = `v4.35.0`; `eval/translate/`; `pipeline/demo.py` | Implemented |
| N8 Scale (Should) | Đo và ghi giới hạn | `Scope.situations`, `Scope.params` | [experiments.md#situation-model-experiment](experiments.md#situation-model-experiment) | Implemented theo nghĩa đã hạ (không có `outOfBudget`) |
| N9 Maintainability (Should) | `Core` độc lập văn bản | các module `Laws/` | thêm module không đổi `Core/` (kiểm 2026-11-25) | Implemented |
| N10 Usability | Báo cáo, phiếu, web | — | người duyệt đọc phiếu không cần biết Lean | Partial (chưa thử với người thứ hai) |
| N11 Legal/ethical | Chính sách | — | dòng «Không phải tư vấn pháp lý»; `data/README.md` | Implemented |
| N12 Build integrity | `LexProof.lean` | — | `lake build` trần: 132 jobs (2026-12-17) | Implemented |

#### 1.3 Yêu cầu không có định lý Lean

FR2, FR3 (bước dịch), FR4, FR5, FR10, FR15, FR18, N4, N5, N10, N11 không có định lý Lean
nào chống lưng. Những phần đã làm trong số này là công cụ Python hoặc việc của người,
nằm ngoài biên tin cậy: test của chúng không nâng thành khẳng định G1.

---

### 2. Bảng khẳng định: G1, G2, G3

Ba mục tiêu chất lượng của [design.md#architecture](design.md#architecture). Với mỗi cái:
bằng chứng hiện có, và **giới hạn** của bằng chứng đó.

#### G1 — Soundness: kernel Lean chấp nhận chứng minh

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
| G1.5 | `#audit_axioms` chạy trong **mỗi `lake build`**: 5464 khai báo (2026-12-17), tất cả ⊆ `{propext, Classical.choice, Quot.sound}`; từ chối `sorryAx`, axiom do `native_decide`/`bv_decide` sinh, và mọi `axiom` tự khai. Danh sách khai báo đọc từ môi trường, không viết tay | **Implemented (tự động)** |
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
| G1.26 | `mem_danglingFindings_iff`, `mem_unknownOverrideFindings_iff` — finding tham chiếu treo và override lạ được báo **đúng khi** có lỗi đó; `references_in_catalog_of_validate_nil`, `overrides_known_of_validate_nil` — validate sạch ⇒ mọi tham chiếu nằm trong catalog, mọi đích override là id của một norm trong danh sách. Catalog do người gọi đưa vào, không được kiểm | **Implemented** (định lý, 2026-12-17) |

**G1 KHÔNG bao phủ**

- **Không** bao phủ việc `Conflict` có đúng là khái niệm xung đột pháp lý hay
  không. Đó là G2. Kernel kiểm *suy luận*, không kiểm *định nghĩa*.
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

#### G2 — Faithfulness: bản mã hóa khớp với luật

**Bằng chứng**

| # | Bằng chứng | Trạng thái |
|---|---|---|
| G2.1 | Người duyệt phê duyệt là cổng **duy nhất** vào `Laws` ([ADR-0011](decisions.md#adr-0011)) | Partial *(2026-12-10, B5: `pipeline/gate.py`, chạy trong CI qua `pipeline/tests/test_gate.py`: module nào ghi `.reviewed` phải liệt kê phiếu; bản dịch và phiếu phải tồn tại, đúng sha256 ghi trong module, qua `promote.sheet_problems`, cùng người duyệt. Module không ghi `.reviewed` là bản nháp, được liệt kê, không bị chặn. Chưa kiểm: norm trong tệp Lean đúng là norm phiếu chấp nhận; ai đánh dấu. Công cụ Python, ngoài biên tin cậy)* |
| G2.2 | Dịch ngược tiếng Việt để đối chiếu song song (FR5) | Partial *(2026-12-10: phiếu duyệt có mục «1a. Đọc lại từng norm bằng lời», câu ghép tất định từ norm và giải thích của bảng thuật ngữ, `promote.sentence`, hướng A của [ADR-0019](decisions.md#adr-0019); viết bằng Python, ngoài biên tin cậy; ADR-0019 vẫn Proposed)* |
| G2.3 | Ca kiểm thử chuyên gia, tỉ lệ đạt trước/sau duyệt (FR12, N4) | Partial *(bộ ca và phiếu mù đã có; chưa có nhãn độc lập)* |
| G2.4 | `Norm` là **dữ liệu**, in được và so sánh được, nên duyệt được bằng mắt ([ADR-0002](decisions.md#adr-0002)) | Implemented |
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
- Bằng chứng còn mỏng (2026-12-17): G2.1 kiểm được phiếu và sha256 nhưng không kiểm norm trong tệp Lean đúng là
  norm phiếu chấp nhận; duyệt do một người, không độc lập; G2.3 chưa có nhãn độc lập.
- Bị chặn trên bởi chất lượng việc duyệt: người duyệt bỏ qua thì không còn lớp
  nào phía sau.
- Những sai sót mà G2 đặc biệt khó bắt: hai act đáng ra giống nhau bị gán hai id
  khác nhau ([ADR-0004](decisions.md#adr-0004)); nhầm
  giữa ngoại lệ và ưu tiên ([ADR-0005](decisions.md#adr-0005));
  một khái niệm mở bị nhúng thành hằng thay vì thành tham số.
- Nếu dịch ngược dùng LLM cùng họ với dịch xuôi, G2.2 có **lỗi tương quan** và
  mất phần lớn giá trị ([ADR-0019](decisions.md#adr-0019)).
- `LexProof/Verify/Smoke.lean` **không** là bằng chứng G2: docstring của nó ghi
  rõ đó là norm bịa, không ai duyệt về faithfulness.

#### G3 — Honest scope: không bao giờ khẳng định quá phần đã mã hóa và đã duyệt

**Bằng chứng**

| # | Bằng chứng | Trạng thái |
|---|---|---|
| G3.1 | `Result` **không có** constructor nào nghĩa là "văn bản đúng" | Implemented |
| G3.2 | `Result.consistentOn` **bắt buộc** mang `Scope`; không thể trả nhất quán mà không có scope | Implemented |
| G3.3 | `not_conflict_of_consistentOn` chỉ lượng hóa trên `ns` truyền vào, không trên văn bản | Implemented |
| G3.4 | `Scope` ghi `docId`, `normIds`, `articles`, `\|S\|`, `\|P\|` | Implemented |
| G3.5 | `unknown` tồn tại như một kết quả hạng nhất; dị dạng không thành "không áp dụng" | Implemented |
| G3.6 | Khái niệm mở là tham số, hệ thống không tự quyết ([ADR-0003](decisions.md#adr-0003)) | Implemented |
| G3.7 | `Scope` ghi tên tham số và trạng thái duyệt | **Planned** ([ADR-0018](decisions.md#adr-0018)) |

**G3 KHÔNG bao phủ**

- `Scope` hiện **không** nói norm nào đã duyệt. Vì vậy N2 chỉ đạt *một phần*:
  có scope về cấu trúc, chưa có scope về mức độ tin cậy.
- `Scope.params : Nat` chỉ là **số lượng**, không phải tên; người đọc không biết
  kết luận đã lượng hóa trên những cách hiểu nào
  ([ADR-0018](decisions.md#adr-0018) còn Planned).
- `Scope.validExcluded` / `validTotal` nói **bao nhiêu** điểm bị loại, không nói
  **điểm nào**. Người đọc chưa kiểm được `valid` từ báo cáo
  ([ADR-0021](decisions.md#adr-0021)).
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

### 3. Trust base — các định nghĩa được tin mà không được chứng minh

Kernel Lean **không phải** toàn bộ cơ sở tin cậy. Những mục sau nằm **cùng
kernel** trong trust base. Chúng là *tiên đề nội dung* của hệ thống: kernel kiểm
mọi suy luận *từ* chúng, nhưng **không có gì chứng minh chúng khớp với luật**.
Sai một trong số này thì mọi định lý vẫn đúng — và mọi kết luận vẫn vô giá
trị.

| Định nghĩa | Ở đâu | Điều được tin mà không chứng minh | Hỏng thì sao |
|---|---|---|---|
| `Conflict` | `Verify/Conflict.lean` | Rằng "cùng act + cả hai áp dụng + modality khắc nhau + không có ưu tiên" **chính là** xung đột pháp lý | Toàn bộ kết luận sai nghĩa. Mọi định lý vẫn qua kernel |
| `Norm.applies` | `Core/Norm.lean` | Rằng `condition && !(OR exceptions)` là cách đúng để ghép điều kiện với ngoại lệ | Norm áp dụng sai chỗ ⇒ cả xung đột lẫn nhất quán đều sai |
| `Norm.resolved` | `Core/Norm.lean` | Rằng ưu tiên tường minh là **cách duy nhất** giải quyết một clash | Nay là XOR, nên override lẫn nhau không còn bị coi là đã giải quyết ([ADR-0013](decisions.md#adr-0013)); nhưng giả định "chỉ ưu tiên tường minh mới giải quyết được" vẫn là điều được tin, không được chứng minh |
| `Atoms.valid` | `Core/Norm.lean` | Rằng những cặp `(π, s)` nó loại bỏ **thật sự không thể xảy ra** | **Một `valid` quá mạnh che xung đột thật.** Mọi định lý đều có dạng "trên phần `valid`", nên không định lý nào phát hiện được việc này. Là bề mặt tin cậy dễ bị lạm dụng nhất: `valid := fun _ _ => false` làm mọi văn bản "nhất quán". Phải duyệt như duyệt một norm — [ADR-0021](decisions.md#adr-0021) |
*(Hàng "tính đầy đủ của phát hiện chu trình" đã được **bỏ khỏi trust base**: nay
có chứng minh cả hai chiều — `cycle_of_validate_finding` và
`cycle_finding_of_reaches`. Xem mục 4.)*
| `Incompatible` | `Core/Norm.lean` | Rằng đúng hai cặp modality đó xung đột, không hơn không kém | Báo nhiễu, hoặc bỏ sót im lặng ([ADR-0001](decisions.md#adr-0001)) |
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

#### Hậu quả của việc bỏ sót một chu trình ưu tiên — **đính chính**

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
nhất ([ADR-0017](decisions.md#adr-0017)) và để bộ
kiểm nằm trong `LexProof.Internal`, có audit chặn ở build.

### 4. Phát hiện chu trình: nay đã chứng minh cả hai chiều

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

#### Kiểm thử vi phân cạn — nay là bằng chứng **dư**, không phải thay thế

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
đúng ranh giới mà [ADR-0020](decisions.md#adr-0020)
vạch ra. Đồ thị từ 5 đỉnh trở lên **chưa kiểm**.

n=3 trước đây là kernel kiểm; đã **hạ xuống `#eval`** vì nó tốn ~40s mỗi lần
build và vai của nó chỉ còn là bằng chứng dư — định lý completeness phủ **mọi**
kích thước đồ thị, nên không có gì phụ thuộc vào các lần chạy này. Build lạnh
nhờ đó về 30.7s.

#### Mọi kết quả đã quét đều kèm bảo đảm không có chu trình ưu tiên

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
| G2.13 | Hỏi một tình huống (FR17, B1): câu trả lời của `ask.py` là câu trả lời của bộ chạy ca có định lý; `--proof` viết tệp Lean kernel kiểm. Test `pipeline/tests/test_ask.py` (107 ca); cảnh báo «lần đầu dùng act ở khoản» trên phiếu duyệt (B3, `acts.py`, `test_acts.py`; đo post-hoc ở `../eval/mutation/posthoc-acts.md`) | **Tested** (Python, không tin cậy); câu trả lời dựa trên `runCase_pass_sound` |
