# Cài LexProof trên một máy khác (Windows)

Viết cho: người muốn tự chạy LexProof trên máy mình để đọc kết quả và hỏi tình huống qua trang web. Không cần biết Lean.
Mọi thứ chạy trên máy đó; không có máy chủ chung.

## Cần gì

| Thứ | Ghi chú |
|---|---|
| Windows 10/11, khoảng 15 GB trống | Lean và các tệp build khoảng 3 GB, model khoảng 7 GB |
| GPU NVIDIA từ 6 GB (khuyên dùng) | Không có GPU vẫn chạy được, nhưng mỗi câu hỏi bằng lời mất vài phút thay vì khoảng 1,5 phút |
| Quyền đọc repo GitHub | Repo riêng: chủ repo phải mời bạn làm cộng tác viên |

## Cài (một lần, khoảng 30–60 phút, phần lớn là chờ tải)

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

## Dùng

```
cd LexProof
python pipeline/web.py
```

Mở trình duyệt vào **http://127.0.0.1:8765**. Trang chỉ mở trên chính máy này; người khác trong mạng không vào được.

- **Đọc kết quả**: văn bản đã duyệt, kernel đã chứng minh gì, từng điều nói gì. Không cần model.
- **Hỏi tình huống**: gõ câu hỏi, bấm «Đọc câu hỏi», kiểm các sự kiện model đọc ra, bấm «Hỏi». Câu trả lời do Lean tính.
- **Cách đọc kết quả**: ý nghĩa của bảy loại câu trả lời.

Dừng bằng Ctrl+C trong cửa sổ PowerShell.

## Cập nhật khi repo có bản mới

```
git pull
lake build
```

## Khi có lỗi

| Hiện tượng | Cách xử lý |
|---|---|
| Trang báo «Ollama chưa chạy» | Mở ứng dụng Ollama (biểu tượng ở khay hệ thống), tải lại trang |
| `lake` không phải lệnh | Đóng và mở lại PowerShell sau khi cài elan |
| Trang «Đọc kết quả» chậm lần đầu | Bình thường: lần đầu chạy Lean khoảng 25 giây, sau đó nhanh |
| Hỏi bằng lời rất chậm | Máy không có GPU hoặc GPU đang bận; vẫn chọn sự kiện trực tiếp được, không cần model |

Nhắc lại: mọi câu trả lời là của **bản mã hóa** văn bản (đã có người duyệt, ghi trên trang), không phải ý kiến pháp lý.
