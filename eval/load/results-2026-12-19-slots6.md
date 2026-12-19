# Đo tải trang hỏi (ADR-0041), 2026-12-19

Sinh bởi `python eval/load/loadtest.py`; không sửa tay. Máy: máy dev của dự án (Windows, 16 GB RAM). Máy chủ: `--lean-slots` và các tham số khác như trong `/healthz` dưới đây. Máy chủ mới, bộ nhớ đệm rỗng: yêu cầu đầu tiên gồm cả lần tính danh mục hành vi của module.

| Kịch bản | Đồng thời | Số yêu cầu | Mã HTTP | Trung vị (s) | p95 (s) | Lâu nhất (s) | Tổng thời gian (s) |
|---|---|---|---|---|---|---|---|
| khác nhau (tính bằng Lean) | 1 | 8 | 200: 8 | 4.1 | 44.6 | 44.6 | 73.1 |
| khác nhau (tính bằng Lean) | 8 | 8 | 200: 8 | 4.0 | 7.7 | 7.7 | 7.7 |
| khác nhau (tính bằng Lean) | 16 | 16 | 200: 16 | 8.0 | 11.6 | 11.6 | 11.7 |
| lặp lại (bộ nhớ đệm) | 1 | 8 | 200: 8 | 0.1 | 0.1 | 0.1 | 0.5 |
| lặp lại (bộ nhớ đệm) | 8 | 8 | 200: 8 | 0.2 | 0.2 | 0.2 | 0.2 |
| lặp lại (bộ nhớ đệm) | 16 | 16 | 200: 16 | 0.2 | 0.3 | 0.6 | 0.6 |

`/healthz` lúc bắt đầu:

```json
{
 "ok": true,
 "commit": "601e006",
 "uptime_s": 7,
 "store": {
  "ok": true,
  "path": "C:\\Users\\Admin\\AppData\\Local\\Temp\\tmp.bqNt4TRLjV\\lexproof.db",
  "interrupted_at_start": 0
 },
 "jobs": {
  "queued": 0,
  "running": 0,
  "done": 0,
  "failed": 0,
  "interrupted": 0
 },
 "workers": 1,
 "max_queue": 8,
 "last_backup": null,
 "lean": {
  "lake": true
 },
 "model": "Ollama đang chạy; model: qwen3.5:9b"
}
```
