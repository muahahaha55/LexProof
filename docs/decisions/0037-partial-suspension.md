# ADR-0037: Tạm ngừng một phần của đơn vị (cụm từ bên trong khoản)

- **Status**: **Accepted** 2026-12-08 (người phụ trách dự án duyệt cùng ngày; mã đã viết trên nhánh `level2-corpus`, commit `5a13055`)
- **Ngày**: 2026-12-08
- **Liên quan**: [ADR-0035](0035-level-2-definition.md) mục 7 điều kiện 2 («D3 mã hóa ít nhất ba đơn vị tạm ngừng»),
  [ADR-0036](0036-level-2-core-design.md) §2 (quan hệ) và §4 (lát cắt), bước S2b (`Verify/Fill.lean`).

## Bối cảnh

Nghị quyết 66.18/2026/NQ-CP Phụ lục I.2 Mục 3 Tiểu mục 3.2 phần B có ba mục «không thực hiện». Mục I và II tạm ngừng cả một
đơn vị (nhánh (i) khoản 11 Điều 5; Điều 15) và đã mã hóa bằng `suspends`. Mục III viết:

> Không thực hiện quy định “Đáp ứng quy định tại khoản 4, khoản 5 Điều 15” tại khoản 1 Điều 16

Khoản 1 Điều 16 Luật 44 là «Đáp ứng quy định tại khoản 4, khoản 5 Điều 15 và Điều 18 của Luật này». Mục III bỏ **một cụm từ**, không
bỏ cả khoản: trong thời gian Nghị quyết 66.18 có hiệu lực, khoản 1 vẫn đòi đáp ứng Điều 18. `suspends` chỉ biết tắt cả đơn vị, nên
mục III đang nằm trong danh sách «không mã hóa».

Bản mã hóa Level 1 (đã duyệt) dùng **một** atom cho cả câu: `dap_ung_quy_dinh_dieu_15_khoan_4_5_va_dieu_18`; norm `Điều 16:16.1` cấm bán
qua thương mại điện tử khi atom này sai.

## Các phương án đã xét

1. **Tạm ngừng cả khoản 1 Điều 16.** Sai nghĩa: bỏ luôn yêu cầu Điều 18. Đã bác ở bước S1.
2. **Coi cụm từ là một đơn vị pháp lý** (thêm trường vào `ClauseRef`). Cụm từ không phải điều, khoản, điểm; và tắt một «đơn vị con»
   không có norm riêng thì không đổi gì, vì norm nằm ở khoản.
3. **Tách atom trong bản Level 1** thành hai atom (khoản 4, 5 Điều 15; Điều 18). Đổi bản đã duyệt và bảng thuật ngữ, phải duyệt lại
   bốn điều; không cần cho Level 1.
4. **Quan hệ mới `suspendsPart` + cách đọc là phép thay atom** (chọn). Quan hệ ghi đúng chữ của văn bản (đơn vị đích, cụm từ, khoảng
   thời gian). Tác động lên norm là một **cách đọc** riêng, ghi trong module `Laws` và phải được duyệt: trong khoảng đó, mỗi norm của
   đơn vị đích được đọc với một phép thay atom (`Norm.substAll`, đã có định lý ở S2b).

## Quyết định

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

## Hệ quả

- D3 có ba đơn vị tạm ngừng được mã hóa (phần mã của điều kiện 2, ADR-0035); cả ba còn là **dữ liệu chưa duyệt**.
- Chưa làm: các cách đọc «chỉ khi có căn cứ» / «chặt» (`Verify/Standing.lean`) cho `suspendsPart`; phép thay luôn áp như văn bản
  ghi. Chỉ số atom trong phép thay không được kiểm với bảng bộ đọc của module (lỗi chỉ số làm sai nghĩa, không làm sai chứng minh).
- Người duyệt cần xem thêm một dòng trong phiếu S1 (cụm từ, cách đọc, atom mới).
