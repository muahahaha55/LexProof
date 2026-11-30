# Kết quả thí nghiệm đột biến Level 2

Kế hoạch: `docs/mutation-level2.md` (commit `9329741`, trước khi chạy). Script: `eval/mutation-level2/run.py`. Log từng đột biến:
`eval/mutation-level2/logs/`. Chạy 2026-11-30.

## Diễn biến (ghi đủ, kể cả lần hỏng)

1. **Lần chạy đầu** (`results.tsv`): 16 đột biến mã có kết quả bình thường; **9 đột biến dữ liệu D1–D9 ghi «bị bắt» trong 0 giây,
   không có tệp lỗi**. Một build sạch của module dữ liệu mất khoảng 50 giây, nên kết quả D1–D9 lần này **không hợp lệ**: lệnh build
   hỏng vì lý do khác, không do đột biến. Script lần đầu không lưu log nên không biết lý do.
2. Thêm việc lưu log vào script (danh sách đột biến và kỳ vọng không đổi). Lần thêm đầu có lỗi cú pháp do người soạn; không đột biến
   nào chạy, mọi tệp giữ nguyên. Sửa lỗi.
3. **Chạy lại có log**: C1, C2, C16, D1–D9 (`results-rerun1.tsv`), rồi C3–C15 (`results-rerun.tsv`). Mọi kết quả dưới đây lấy từ
   hai lần chạy lại này, mỗi dòng có log.
4. Sau mỗi lần, `git status` của `LexProof/` sạch.

## Kết quả: 25/25 đột biến bị bắt

| Cách bị bắt | Đột biến |
|---|---|
| ca thử chung (`*Tests.lean`) | C3, C4, C5, C8, C11, C12, C14, C16 |
| định lý đặc tả (L2-c, `mem_dangling_iff`, `withM4b_disagree`) gãy vì phát biểu không còn đúng | C6, C7, C10, C13 |
| định lý ghi kết quả cụ thể của module `Laws` | C15 (`Level2Fill`), D1–D9 |
| chỉ chứng minh gãy về hình thức (dạng biểu thức đổi, không phải định lý sai) | C1, C2 (`containsKey_congr`), C9 (`resolve_congr`) |

So với kỳ vọng đăng ký trước: mọi kỳ vọng «bị bắt» đều đúng; D6 (kỳ vọng «không chắc») bị bắt bởi `delegations_valid`/`timeline_eq`
của `Level2Delegation`.

## Kiểm tra phụ, ngoài kế hoạch: C1, C2, C9

Ba đột biến ở dòng cuối bảng bị bắt chỉ vì một chứng minh gãy về hình thức, nên build dừng trước khi ca thử chạy. Kiểm tra phụ: cài
đột biến, tạm thay chứng minh gãy bằng `sorry` (chỉ trong lúc kiểm, không vào kho, không qua audit), build các mục tiêu thử:

| Đột biến | Bị bắt bởi |
|---|---|
| C1 (đầu khoảng lệch một ngày) | `Level2Alcohol` `c24_first_day` (dòng 85) — **chỉ** một định lý dữ liệu, không có ca thử chung |
| C2 (cuối khoảng lệch một ngày) | `TimelineTests` (dòng 56) và `ResolveTests` (dòng 92) |
| C9 (bỏ kiểm thời hạn trao quyền) | `ResolveTests` (dòng 79, ca «trao quyền đã hết hạn») |

Việc tiếp theo, commit riêng: thêm ca thử chung cho ngày đầu và ngày cuối của khoảng (C1 hiện chỉ dựa vào dữ liệu C24).

## Thí nghiệm này KHÔNG cho thấy

- **Dữ liệu đúng với luật.** D1–D9 bị bắt vì module đã khóa kết quả hiện tại thành định lý: bắt được **thay đổi**, không bắt được **sai
  từ đầu**. Nếu một ngày hay một quan hệ đã sai khi nhập, định lý cũng khóa đúng cái sai đó. Độ trung thực chỉ kiểm được bằng người duyệt
  các phiếu `data/level2/`.
- **Tỉ lệ phát hiện lỗi thật.** 25 đột biến do chính người viết mã chọn, có biết ca thử nào tồn tại; không báo «100%» như một kết luận.
- **Lỗi cùng chiều ở cả định nghĩa và ca thử** (ví dụ cùng hiểu sai một quy tắc): ca thử do cùng một người viết nên không bắt được.
  Đó là việc của bộ ca có nhãn độc lập (`docs/review/phieu-level2-dot1.md`).
