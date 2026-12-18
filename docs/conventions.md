# LexProof — Quy ước và cài đặt

Mục lục:

- [LexProof — Quy ước](#conventions)
- [Cài LexProof trên một máy khác (Windows)](#huong-dan-cai-dat)

<a id="conventions"></a>

## LexProof — Quy ước

Chuẩn áp dụng, bố cục repo, luật duyệt, và cách chạy build cùng audit axiom.
Các khuôn mẫu ở đây dùng ở mức **nhẹ**: lấy phần có ích, không làm lễ nghi.

---

### 1. Chuẩn áp dụng

| Việc | Chuẩn | Dùng ở đâu |
|---|---|---|
| Chất lượng yêu cầu | **ISO/IEC/IEEE 29148** — ID duy nhất, một phát biểu "phải", ưu tiên MoSCoW, tiêu chí chấp nhận, phương pháp kiểm chứng, trạng thái | [requirements.md](requirements.md) |
| Nhóm yêu cầu phi chức năng | **ISO/IEC 25010** — nhóm theo đặc tính chất lượng, và **nói rõ đặc tính nào chủ động để ngoài phạm vi** | [requirements.md](requirements.md) mục 2–3 |
| Tài liệu kiến trúc | **arc42** (chỉ mục có nội dung thực) | [design.md#architecture](design.md#architecture) |
| Sơ đồ | **C4** mức Context và Container, vẽ bằng **Mermaid** | [design.md#architecture](design.md#architecture) mục 3, 5 |
| Quyết định | **MADR** — mỗi quyết định một mục trong một tệp, số tăng dần, không sửa nội dung cũ | [decisions.md](decisions.md) |
| Commit | **Conventional Commits** | mục 5 dưới đây |
| Đặt tên Lean | mục 4 dưới đây | toàn bộ `LexProof/` |

**Về sơ đồ C4**: Mermaid có cú pháp `C4Context` riêng nhưng còn thực nghiệm và
render không đồng đều. Trong repo này C4 được vẽ bằng `flowchart` với nhãn ghi
rõ loại phần tử (`[Person]`, `[Software System]`, `[Container]`) — đổi lại tính
tương thích, giữ nguyên ngữ nghĩa C4.

**Phương pháp kiểm chứng** dùng đúng bốn giá trị:

| Giá trị | Nghĩa |
|---|---|
| **Proof** | Kernel Lean kiểm; là bằng chứng mạnh nhất, nhưng chỉ cho G1 |
| **Test** | Chạy tự động, có kết quả đúng/sai |
| **Review** | Người đọc và xác nhận; là *cách duy nhất* cho G2 |
| **Demo** | Trình diễn cho người dùng thật |

**Trạng thái** dùng đúng ba giá trị: `Implemented` / `Planned` / `Open`. Thứ gì
chưa kiểm thì ghi thẳng **"chưa kiểm"**, không ghi là đã xong.

---

### 2. Bố cục repo

```
LexProof/            thư viện Lean (TIN CẬY)
  Core/              Finite.lean, Norm.lean
  Laws/              một module mỗi văn bản — RỖNG (Planned)
  Verify/            Conflict.lean, Smoke.lean
  Cert/              audit axiom — RỖNG (Planned)
  Basic.lean         còn sót từ `lake new`
LexProof.lean        gốc thư viện — hiện chỉ import LexProof.Basic
Main.lean            exe mẫu, còn sót từ `lake new`
pipeline/            Python, KHÔNG TIN CẬY — rỗng
data/ review/ eval/ reports/ docs/
lakefile.toml        không sửa mà không hỏi
lean-toolchain       leanprover/lean4:v4.35.0 — không sửa mà không hỏi
```

Biên tin cậy: mọi thứ ngoài `LexProof/` là **không tin cậy**. Đầu ra LLM phải
được người duyệt phê duyệt trước khi vào `Laws`
([ADR-0011](decisions.md#adr-0011)). Nhưng trust base
còn rộng hơn kernel — xem mục 3 của [requirements.md#traceability](requirements.md#traceability).

---

### 3. Quy ước Lean

| Loại | Quy ước | Ví dụ trong code |
|---|---|---|
| Kiểu, structure, inductive, class | `UpperCamelCase` | `Norm`, `Cond`, `Modality`, `Finite`, `Counterexample` |
| Định nghĩa, hàm | `lowerCamelCase` | `conflictsAt`, `isConflictAt`, `mkResult`, `paramNames`, `scopeOf` |
| Định lý, bổ đề | `snake_case` | `conflict_of_witness`, `not_conflict_of_consistentOn`, `isConflictAt_eq_true_iff`, `mem_cands` |
| Vị từ dạng `Bool` | tiền tố `is` | `isConflictAt`, `isUnknownAt` |
| Hàm trả `Option` | hậu tố `?` | `Result.witness?` |

Thêm:

- **Docstring `/-- … -/` cho mọi khai báo công khai.** Docstring mô-đun `/-! … -/`
  ở đầu mỗi file, nói file đó làm gì và cái gì là mắt nối then chốt.
- Mã và tên định danh bằng **tiếng Anh**; lỗi Lean được giải thích cho người
  dùng bằng **tiếng Việt**.
- Không `sorry`, không axiom mới, không `native_decide`, không `bv_decide` trong
  bất cứ thứ gì chống lưng một kết luận
  ([ADR-0010](decisions.md#adr-0010)).
- Mỗi norm hình thức hóa giữ ID điều khoản nguồn (`SourceId.article`).

**Nợ đã biết**: quy ước docstring hiện **chưa đạt**. Danh sách khai báo còn
thiếu docstring nằm ở [design.md#design-core](design.md#design-core) mục 6.

---

### 4. Luật duyệt

#### 4.1 Duyệt code Lean

1. `lake build` **cho các module thật** (mục 6) phải xanh trước khi nói là xong.
2. Audit axiom (mục 7) phải sạch cho mọi định lý mới.
3. Thay đổi `Conflict`, `Norm.applies`, `Norm.resolved`, `Incompatible`,
   `Cond.eval` hay **`Atoms.valid`** là thay đổi **trust base** → phải nói rõ
   trong mô tả PR và phải kiểm lại các định lý phụ thuộc. Sáu định nghĩa này
   không phải code thường.
4. Code mới gọi bộ kiểm phải đi qua **`LexProof.analyze`**. `LexProof.Internal.*`
   chỉ dành cho test và cho các chứng minh bên trong `Verify`: gọi
   `Internal.check` trực tiếp là bỏ qua validator.
4. Không mở rộng phạm vi ngoài phần được yêu cầu. Thêm phụ thuộc, đổi cấu trúc
   thư mục, sửa `lakefile.toml` hay `lean-toolchain` thì **phải hỏi trước**.

#### 4.2 Duyệt bản mã hóa luật (faithfulness)

Đây là việc **của con người** và là bằng chứng duy nhất cho G2
([requirements.md#traceability](requirements.md#traceability)). Checklist:

- [ ] `source.article` trỏ đúng điều/khoản/điểm.
- [ ] `act` dùng đúng id trong glossary — và **không** có hành vi nào đáng ra
      cùng act lại bị gán id khác ([ADR-0004](decisions.md#adr-0004)).
- [ ] `modality` đúng: "phải" / "không được" / "được".
- [ ] Mỗi câu "trừ trường hợp…" đã được phân loại **đúng** là ngoại lệ hay ưu
      tiên ([ADR-0005](decisions.md#adr-0005)) — đây là nguồn
      sai faithfulness thường gặp nhất.
- [ ] Mọi khái niệm mở đã thành **tham số**, không bị nhúng thành hằng.
- [ ] **`Atoms.valid` được duyệt như một norm**: mỗi cặp `(π, s)` nó loại bỏ
      phải thật sự không thể xảy ra. `valid` quá mạnh **che xung đột thật** và
      không định lý nào phát hiện được
      ([ADR-0021](decisions.md#adr-0021)). Đối chiếu
      `Scope.validExcluded` / `validTotal` xem con số có hợp lý.
- [ ] `docId`, `docType`, `effective` điền đúng, dù Level 1 chưa dùng
      ([ADR-0007](decisions.md#adr-0007)).
- [ ] Bản dịch ngược tiếng Việt khớp với văn bản gốc khi đọc song song.
- [ ] Điều khoản không mã hóa được đã có bản ghi lý do, **không** bị bỏ im lặng.

#### 4.3 Phán xử phản ví dụ (Loop B)

Người duyệt quyết định: **luật sai** hay **bản dịch sai**. Hệ thống **không bao
giờ tự sửa**. Kết luận phải ghi lại kèm phản ví dụ.

---

### 5. Commit

**Conventional Commits**: `<type>(<scope>): <mô tả>`

Type dùng trong repo: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `build`.
Scope nên là module hoặc thư mục: `core`, `verify`, `cert`, `laws`, `pipeline`,
`docs`.

```
feat(core): add Finite class and Cond syntax tree
feat(verify): link check to Conflict with two theorems
docs(adr): record axiom whitelist decision
fix(verify): report the malformed norm id, not the sound one
build: include Core and Verify in the default lake target
```

Thay đổi phá vỡ: thêm `!` (`feat(core)!: make resolved directional`) và giải
thích ở phần thân. Mọi thay đổi trust base nên có thân commit nói rõ định lý nào
phải chứng minh lại.

---

### 6. Chạy build

`LexProof.lean` import cả năm module, nên **`lake build` trần là đủ** (20 jobs):

```powershell
lake build
```

Hai điều cần biết:

> **`touch` không phải phép thử hợp lệ.** Lake băm **nội dung** file, không xem
> mtime, nên `touch` rồi `lake build` sẽ báo `Replayed` dù module có trong đồ
> thị build. Muốn buộc build lại thì xóa artifact:
>
> ```powershell
> Remove-Item -Recurse -Force .lake\build\lib\lean\LexProof\Core, .lake\build\lib\lean\LexProof\Verify
> lake build
> ```

> **Build xanh nay bao gồm cả audit axiom.** `LexProof.lean` import
> `LexProof.Cert.Audit`, nên mỗi `lake build` chạy `#audit_axioms` và
> `#audit_encapsulation`; vi phạm làm build **đỏ**. Build lạnh ~**31s**.

> **Audit có negative test riêng, chạy ở CI.** `bash ci/audit-negative.sh` chạy
> `ci/audit-negative/BadAxioms.lean` (ngoài thư viện, nên `lake build` không
> thấy) và đòi audit phải từ chối cả `sorry`, `native_decide` và một `axiom`.
> Chạy được cục bộ bằng chính lệnh đó.

> **Audit chỉ thấy module mà `Cert/Audit.lean` import.** `Audit.lean` import mọi
> module dưới `LexProof/` (trừ chính nó); `bash ci/audit-coverage.sh` làm CI đỏ nếu
> có file `.lean` mới chưa được import ở đó. Thêm module mới thì thêm cả dòng
> `import` vào `Audit.lean`.

Build một module lẻ khi cần vòng lặp nhanh:

```powershell
lake build LexProof.Verify.Conflict
```

---

### 6b. Sinh báo cáo

```powershell
python pipeline/report.py --module alcohol-sale --status draft
python pipeline/report.py --module alcohol-sale --status reviewed --by "TÊN" --date 2026-11-01
python pipeline/report.py --print-module-sha256   # mã để ghi vào mục 3 của phiếu ca thử
python pipeline/report.py --print-sheet-hashes   # cả hai dòng mã (mô-đun và tệp ca thử) cho mục 3
```

Hỏi một tình huống (B1, bản dùng thử, không LLM). Kết quả là của bản mã hóa, không phải của luật:

```powershell
python pipeline/ask.py law44 --acts
python pipeline/ask.py law44 --act uong_ruou_bia                                  # hỏi lần lượt từng sự kiện
python pipeline/ask.py law44 --act uong_ruou_bia --set tuoi_nguoi_uong="chưa đủ 18 tuổi" --assume-normal --clause "Điều 5 khoản 2" --proof eval/ask/proof.lean
```

Cổng duyệt (G2.1): mọi module `LexProof/Laws/` ghi `.reviewed` phải trỏ tới phiếu đầy đủ, khớp sha256. Chạy tay, hoặc để CI chạy
qua `pipeline/tests/test_gate.py`:

```powershell
python pipeline/gate.py
```

Bước dịch dán tay (ADR-0024):

```powershell
python pipeline/translate.py prompt --article 19 -o eval/translate/prompt-article19.txt   # dán tệp vào LLM, lưu câu trả lời JSON; KHÔNG dùng `>` trong PowerShell (làm hỏng dấu tiếng Việt)
python pipeline/translate.py check  tra-loi.json                  # từ chối nếu bịa trích dẫn, bỏ khoản, atom sai
python pipeline/translate.py lean   tra-loi.json -o eval/translate/out/Draft.lean
lake env lean --run eval/translate/out/Draft.lean                 # pfindings + analyzeReport của Lean
python pipeline/translate.py compare tra-loi.json eval/translate/article19.gold.json
```

Một lệnh cho đường nháp (ADR-0025): gộp các bản dịch đã qua `check`, chạy Lean, ghi báo cáo nháp vào `eval/run/`:

```powershell
python pipeline/run.py eval/translate/article19.llm.json eval/translate/article5.llm.json
```

Đưa bản dịch đã duyệt vào thư viện (ADR-0026):

```powershell
python pipeline/promote.py sheet eval/translate/article19.llm.json -o docs/review/duyet-ban-dich-dieu-19.md   # người duyệt điền phiếu này
python pipeline/promote.py promote --name Article19 --pair eval/translate/article19.llm.json docs/review/duyet-ban-dich-dieu-19.md
```

`promote` ghi `LexProof/Laws/<Name>.lean`, thêm import vào `LexProof.lean` và `Cert/Audit.lean`, chạy `lake build`; build hỏng thì hoàn tác.

Bảng thuật ngữ (ADR-0027): `python pipeline/glossary.py check data/glossary/44-2019-QH14.json`.
Câu lệnh dịch dùng bảng: `python pipeline/translate.py prompt --article N --glossary -o FILE`; `check` của bản dịch đó
in thêm các thuật ngữ chưa duyệt.
Duyệt bảng: `python pipeline/glossary.py sheet data/glossary/44-2019-QH14.json -o docs/review/duyet-bang-thuat-ngu-44-2019-QH14.md`,
người duyệt điền phiếu, rồi `python pipeline/glossary.py apply data/glossary/44-2019-QH14.json docs/review/duyet-bang-thuat-ngu-44-2019-QH14.md`.
Duyệt bảng trước, rồi mới lập phiếu norm cho bản dịch dùng bảng.
Norm suy ra (ADR-0028): `python pipeline/derived.py check data/derived/44-2019-QH14.json`; kiểm cùng bản dịch:
`python pipeline/run.py TR1.json TR2.json --derived data/derived/44-2019-QH14.json`. Kết luận chính (mục 1) chỉ đến từ
chữ luật; kết quả có norm suy ra ở mục 5b.
Duyệt norm suy ra: `python pipeline/derived.py sheet data/derived/44-2019-QH14.json -o docs/review/duyet-norm-suy-ra-44-2019-QH14.md`,
người duyệt điền, rồi `python pipeline/derived.py apply data/derived/44-2019-QH14.json docs/review/duyet-norm-suy-ra-44-2019-QH14.md`.
Không ghi `approved` bằng tay: `check` đòi `reviewed_content_sha256` do `apply` ghi.

Báo cáo (`reports/`) chỉ do lệnh này tạo, **không sửa tay**. `reviewed` bị từ chối nếu phiếu `docs/review/sale-group-cases.md`
chưa điền đủ hoặc mô-đun đã đổi (xem `docs/design.md#design-core` §18). Test: `python -m pytest pipeline/tests` (hoặc
`python -m unittest discover -s pipeline/tests`); phụ thuộc test được ghim ở `pipeline/requirements-dev.txt`. Sinh lại sổ phủ bằng
`eval/ledger/make_ledger.py` sẽ ghi đè lời sửa D58 ở `docs/review/alcohol-coverage-ledger.md` nếu `make_ledger.py` chưa được sửa theo.

### 7. Chạy audit axiom

Whitelist: **`{propext, Classical.choice, Quot.sound}`**. Bất cứ thứ gì khác, và
bất cứ `sorryAx` nào, là **thất bại**.

Audit theo **whitelist**, không phải blacklist theo tên: `native_decide` sinh ra
axiom **đặt tên theo từng định lý** (ví dụ `t._native.native_decide.ax_1_1`),
không phải `Lean.ofReduceBool`, nên tìm theo tên sẽ **không bắt được gì**
([ADR-0010](decisions.md#adr-0010)).

#### PowerShell

```powershell
$audit = "$env:TEMP\lexproof-audit.lean"
$body = @'
import LexProof.Verify.Smoke
#print axioms LexProof.conflict_of_witness
#print axioms LexProof.not_conflict_of_consistentOn
#print axioms LexProof.isConflictAt_eq_true_iff
#print axioms LexProof.Smoke.smoke_conflict
#print axioms LexProof.Smoke.smoke_consistent
'@
[System.IO.File]::WriteAllText($audit, $body, (New-Object System.Text.UTF8Encoding $false))
lake env lean $audit
```

> **Chú ý về encoding**: phải ghi file **không BOM**. `Out-File -Encoding utf8`
> trong Windows PowerShell 5.1 có thêm BOM, và Lean báo
> `<file>:1:0: error: expected token` rồi coi như không có dòng `import` — mọi
> `#print axioms` sau đó sẽ báo `Unknown constant`, rất dễ hiểu nhầm là lỗi
> code. Đã kiểm cả hai cách; dùng `[System.IO.File]::WriteAllText` như trên.

#### Bash (Git Bash)

```bash
cat <<'EOF' | lake env lean --stdin
import LexProof.Verify.Smoke
#print axioms LexProof.conflict_of_witness
#print axioms LexProof.not_conflict_of_consistentOn
EOF
```

#### Quét các cấu trúc bị cấm

```powershell
Select-String -Path LexProof\Core\*.lean, LexProof\Verify\*.lean `
  -Pattern 'sorry', 'native_decide', 'bv_decide', '^axiom', 'unsafe', 'partial'
```

Không có dòng nào khớp là đạt.

#### Kết quả hiện tại

Mọi định lý trong repo chỉ dùng `propext` và `Quot.sound` — còn chưa cần tới
`Classical.choice`. Không có `sorryAx`. Bảng đầy đủ:
[design.md#design-core](design.md#design-core) mục 5.

Audit này đang là **thao tác tay**. Tự động hóa nó là FR11 (`LexProof/Cert/`,
hiện rỗng), và việc đó chỉ có nghĩa sau khi N12 được sửa — vì hiện CI còn không
build các module cần audit.

---

### 8. Quy trình dữ liệu

Mọi văn bản đi qua cùng một quy trình. Cột «Ai» cho biết bước nào cần người; bước «Người» không được để AI làm thay, và kết quả của
nó luôn ghi vào một tệp có tên người, ngày, và sha256 của thứ đã duyệt.

Hai vai người, không được trộn:

- **Người duyệt** (ví dụ người đã duyệt bản dịch, bảng thuật ngữ): đối chiếu chữ, quyết cách đọc, duyệt dữ liệu trước khi vào
  `Laws`. Người duyệt đã thấy bản nháp AI hoặc bản mã hóa nên **không độc lập** với công cụ.
- **Người gán nhãn độc lập** (A1, A2…): chưa từng xem kho, phiếu duyệt hay bản nháp AI; trả lời ca thử để làm đáp án chuẩn
  (`docs/review/huong-dan-gan-nhan.md`). Một người đã làm người duyệt thì không làm người gán nhãn, cũng không phân xử bất đồng.

#### A. Thu thập (mỗi văn bản)

| # | Bước | Ai | Ra |
|---|---|---|---|
| A1 | Xác định văn bản, tình trạng hiệu lực, từ nguồn chính thức (Cổng TTĐT Chính phủ, Công báo); không dùng số hiệu nhớ | AI | dòng trong `docs/corpus.md#corpus-level2` |
| A2 | Tải bản gốc, ưu tiên bản có lớp chữ (Công báo) hơn ảnh quét; ghi sha256, kích thước, URL | AI | `data/raw/` (không bao giờ sửa) |
| A3 | Trích chữ bằng lệnh ghi lại; kiểm NFC, `U+FFFD` | AI | `data/extracted/` |
| A4 | Đếm cấu trúc (chương, điều liên tục); ghi tạo tác (dòng chạy trang, lỗi in) | AI | `data/README.md` |
| A5 | Đối chiếu hai bản chính thức (PDF với `.doc`/`.docx`) ở phần sẽ dùng | AI | `data/README.md` |
| A6 | Đọc lại trên bản gốc mọi điều sẽ mã hóa; xác nhận tình trạng hiệu lực | **Người duyệt** | `docs/review/ket-qua-doi-chieu-*.md` |

#### B. Chuẩn bị mã hóa (mỗi văn bản)

| # | Bước | Ai | Ra |
|---|---|---|---|
| B1 | Phân đoạn (`pipeline/segment.py`; hiện chỉ nhận Luật 44, cần mở rộng cho nghị định, nghị quyết có phụ lục) | AI | `data/segmented/` |
| B2 | Chọn phạm vi: đơn vị nào mã hóa, đơn vị nào `notEncoded` kèm lý do, tham chiếu bằng `ClauseRef` | AI đề xuất, **người duyệt** quyết | phiếu `duyet-phan-loai-khong-ma-hoa*.md` |
| B3 | Bảng thuật ngữ act, atom (`pipeline/glossary.py`) | AI đề xuất, **người duyệt** `approved` | `data/glossary/` + phiếu |

#### C. Dịch và duyệt (ranh giới tin cậy, ADR-0011)

| # | Bước | Ai | Ra |
|---|---|---|---|
| C1 | Dịch từng điều (`translate.py`), `check`, `run.py`, dịch ngược | AI | `eval/run/` |
| C2 | Duyệt bản dịch theo checklist mục 4.2 | **Người duyệt** | phiếu `duyet-ban-dich-*.md` có sha256 |
| C3 | `promote.py` sinh module `Laws`; `lake build` | AI, kernel kiểm | `LexProof/Laws/` |
| C4 | Dữ liệu phụ: cạnh kéo theo, norm suy ra, cách đọc (`edges.py`, `derived.py`, `readings.py`) | AI đề xuất, **người duyệt** | `data/edges/`, `data/derived/`, `data/readings/` + phiếu |
| C5 | Quyết cách đọc chỗ tranh cãi (Q1, Q2…) | **Người duyệt** (nên có hai người, ghi riêng) | `docs/review/` |

#### D. Dữ liệu giữa văn bản (Level 2, ADR-0035; định dạng tệp chốt ở ADR thiết kế `Core`)

| # | Bước | Ai | Ra |
|---|---|---|---|
| D1 | Siêu dữ liệu văn bản: hình thức, cơ quan, bậc, ngày ban hành, khoảng hiệu lực; hiệu lực theo đơn vị | AI trích từ chữ kèm vị trí, **người duyệt** | nháp ở `corpus.md#corpus-level2` mục 1 |
| D2 | Quan hệ `delegates`, `details`, `amends`, `repeals`, `suspends`, `cites`, mỗi quan hệ có điều khoản nguồn | AI trích, **người duyệt** | nháp ở `corpus.md#corpus-level2` mục 2, 5 |
| D3 | Bảng đồng nhất atom giữa văn bản | AI đề xuất, **người duyệt** (không mặc định theo tên) | chưa có |
| D4 | Ngày mốc | máy suy từ D1, D2; không nhập tay | chưa có |
| D5 | Quy tắc M1, M2 từ luật về ban hành văn bản quy phạm pháp luật (D0) | AI tìm nguồn, **người duyệt** | chưa có |

Không mục D nào do LLM suy ra mà không có chữ của văn bản làm nguồn.

#### E. Dữ liệu đánh giá

| # | Bước | Ai | Ra |
|---|---|---|---|
| E1 | Soạn ca thử, khóa đáp án của AI riêng | AI | `eval/*-cases/`, `eval/*/key.md` |
| E2 | Trả lời ca thử, tự viết ca, tìm mâu thuẫn | **Người gán nhãn độc lập**, ít nhất hai người | `phieu-tinh-huong-A?.md` |
| E3 | Tính kappa; danh sách bất đồng; hai người gán nhãn thảo luận, giữ nhãn ban đầu | máy tính, **người gán nhãn** thảo luận | `eval/` |
| E4 | Ca Level 2 từ danh sách điểm giao giữa hai văn bản | AI soạn, **người gán nhãn độc lập** trả lời | chưa có |

Báo cáo (`reports/`) chỉ sinh bằng `python pipeline/report.py`, không sửa tay (mục 6b).

<a id="huong-dan-cai-dat"></a>

## Cài LexProof trên một máy khác (Windows)

Viết cho: người muốn tự chạy LexProof trên máy mình để đọc kết quả và hỏi tình huống qua trang web. Không cần biết Lean.
Mọi thứ chạy trên máy đó; không có máy chủ chung.

### Cần gì

| Thứ | Ghi chú |
|---|---|
| Windows 10/11, khoảng 15 GB trống | Lean và các tệp build khoảng 3 GB, model khoảng 7 GB |
| GPU NVIDIA từ 6 GB (khuyên dùng) | Không có GPU vẫn chạy được, nhưng mỗi câu hỏi bằng lời mất vài phút thay vì khoảng 1,5 phút |
| Quyền đọc repo GitHub | Repo riêng: chủ repo phải mời bạn làm cộng tác viên |

### Cài (một lần, khoảng 30–60 phút, phần lớn là chờ tải)

1. **Git for Windows**: https://git-scm.com/download/win (để mặc định). Bộ cài này có sẵn `pdftotext`, dùng để đọc PDF.
2. **Python 3.12**: https://www.python.org/downloads/ (đánh dấu «Add python.exe to PATH»). Không cần cài thêm gói nào.
3. **Lean (qua elan)**: mở PowerShell, chạy
   ```
   curl -O --location https://raw.githubusercontent.com/leanprover/elan/master/elan-init.ps1
   powershell -ExecutionPolicy Bypass -f elan-init.ps1
   ```
   rồi đóng và mở lại PowerShell.
4. **Tải LexProof và build** (lần đầu khoảng 5–6 phút; Lean kernel kiểm mọi định lý trong lúc này):
   ```
   git clone https://github.com/muahahaha55/LexProof.git
   cd LexProof
   lake build
   ```
   Build xong mà không báo lỗi nghĩa là mọi chứng minh đã được kernel chấp nhận.
5. **Ollama và model Qwen3.5-9B** (chỉ cần nếu muốn hỏi bằng lời hoặc dịch bằng model): cài Ollama từ
   https://ollama.com/download, rồi chạy
   ```
   ollama pull qwen3.5:9b
   ```
   (khoảng 6,6 GB).

### Dùng

```
cd LexProof
python pipeline/web.py
```

Mở trình duyệt vào **http://127.0.0.1:8765**. Trang chỉ mở trên chính máy này; người khác trong mạng không vào được.

Dữ liệu, lịch sử câu hỏi (`lexproof.db`) và log (`logs/web.log`) nằm trong `eval/web/`; đổi bằng `--data-dir`. Tình trạng máy
chủ: **http://127.0.0.1:8765/healthz**. Các tham số khác (`--workers`, `--max-queue`, `--lean-slots`, `--backup-hours`, `--host`): `python pipeline/web.py --help`
và [ADR-0041](decisions.md#adr-0041).

- **Đọc kết quả**: văn bản đã duyệt, kernel đã chứng minh gì, từng điều nói gì. Không cần model.
- **Hỏi tình huống**: gõ câu hỏi, bấm «Đọc câu hỏi», kiểm các sự kiện model đọc ra, bấm «Hỏi». Câu trả lời do Lean tính.
- **Cách đọc kết quả**: ý nghĩa của bảy loại câu trả lời.

Dừng bằng Ctrl+C trong cửa sổ PowerShell.

### Mở cho người khác dùng (đăng nhập)

Chạy như trên thì chỉ người ngồi tại máy dùng được. Để nhiều người dùng, tạo tài khoản rồi chạy với đăng nhập
([ADR-0042](decisions.md#adr-0042)); vai: `ask` (hỏi và đọc), `review` (thêm tải văn bản, dịch, duyệt), `admin` (thêm quản trị):

```
python pipeline/auth.py create quan --role admin --display "Tên người quản trị"
python pipeline/auth.py create an --role review --display "Nguyễn An"
python pipeline/web.py --require-login                  # chỉ trên máy này, nhưng có đăng nhập
python pipeline/web.py --host 0.0.0.0 --allow-remote --allow-host ten-may-hoac-ip    # mở ra mạng
```

Mở ra mạng chưa có HTTPS thì mật khẩu đi qua mạng không mã hóa: đặt sau một reverse proxy có HTTPS rồi thêm `--secure-cookies`.
Đổi mật khẩu, khóa tài khoản: `python pipeline/auth.py passwd|disable|enable TEN`; xem tài khoản: `list`. **Người dùng quên mật khẩu**: bấm «Quên mật khẩu?» ở trang
đăng nhập; yêu cầu hiện ở trang Quản trị, quản trị bấm «Tạo liên kết đặt lại» (hoặc chạy `python pipeline/auth.py reset TEN`) rồi gửi
liên kết cho người dùng; liên kết dùng một lần, hết hạn sau 60 phút. Người đang đăng nhập tự đổi mật khẩu ở mục **Tài khoản**. Nhật ký thao tác ở
trang **Quản trị**. Câu hỏi của mỗi người tự xóa sau 90 ngày (`--retention-days`).

### Cập nhật khi repo có bản mới

```
git pull
lake build
```

### Khi có lỗi

| Hiện tượng | Cách xử lý |
|---|---|
| Trang báo «Ollama chưa chạy» | Mở ứng dụng Ollama (biểu tượng ở khay hệ thống), tải lại trang |
| `lake` không phải lệnh | Đóng và mở lại PowerShell sau khi cài elan |
| Trang «Đọc kết quả» chậm lần đầu | Bình thường: lần đầu chạy Lean khoảng 25 giây, sau đó nhanh |
| Hỏi bằng lời rất chậm | Máy không có GPU hoặc GPU đang bận; vẫn chọn sự kiện trực tiếp được, không cần model |

Nhắc lại: mọi câu trả lời là của **bản mã hóa** văn bản (đã có người duyệt, ghi trên trang), không phải ý kiến pháp lý.
