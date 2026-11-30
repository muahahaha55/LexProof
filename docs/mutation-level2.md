# Thí nghiệm đột biến cho phần Level 2 (S1–S3)

**Ngày chốt: 2026-11-30.** Viết **trước khi chạy**; không sửa sau khi chạy. Kết quả ghi ở `docs/mutation-level2-results.md`.

## Câu hỏi

Phần Level 2 (`Core/Doc.lean`, `Verify/{Timeline,Delegation,Fill,Resolve,Standing}.lean`, các module `Laws/Level2*.lean`) chỉ mới được
kiểm bằng định lý về chính định nghĩa của nó và các ca thử do chính AI viết. Câu hỏi: nếu cố ý làm sai **mã** hoặc **dữ liệu**, bộ
định lý và ca thử hiện có có bắt được không? Mỗi đột biến «sống sót» là một chỗ chưa được kiểm.

## Cách làm

- Mỗi đột biến là **một** thay thế chuỗi chính xác trong **một** tệp (phải khớp đúng một lần, nếu không thì đột biến không hợp lệ).
- Sau khi thay: chạy `lake build` trên các mục tiêu ghi trong bảng. **Bị bắt** = build thất bại. Ghi tệp chứa lỗi đầu tiên:
  - lỗi trong chính tệp bị đột biến = **bị chứng minh bắt** (một chứng minh không còn đúng);
  - lỗi ở tệp khác = **bị ca thử/định lý bên dưới bắt**.
- Khôi phục tệp gốc sau mỗi đột biến (ghi lại nội dung gốc, không dùng git). Cuối thí nghiệm `git status` phải sạch.
- Không đổi đột biến, mục tiêu hay kỳ vọng sau khi chạy. Đột biến sống sót **không** được che bằng cách sửa ca thử trong lúc chạy;
  ca thử mới (nếu có) thêm sau, ở một commit riêng.

## Đột biến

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

## Không đo

- Tỉ lệ phát hiện lỗi thật của người mã hóa: đột biến là tổng hợp, do người soạn chọn. Không báo một con số tổng làm kết luận.
- Độ trung thực của dữ liệu với văn bản: đó là việc của người duyệt (phiếu `data/level2/`).
