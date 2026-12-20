# iot-lab

Repo học IoT 26 tuần: từ ESP32-S3 lên BLE, Wi-Fi, MQTT/TLS, backend, dashboard và OTA.

## Mục tiêu học

- Nắm chắc nền tảng ESP32 + ESP-IDF: GPIO, I2C, SPI, ADC, timer, task và stack.
- Tự viết driver cảm biến tối thiểu trước khi dùng thư viện hoàn chỉnh.
- Làm BLE provisioning hai chiều ổn định, reconnect được.
- Dựng một lát cắt IoT end-to-end: thiết bị → MQTT/TLS → backend/data store → dashboard/app → OTA và giám sát.
- Mỗi tuần một commit có bằng chứng (code, log, ảnh đo, sơ đồ) và một mục trong `notes/pitfalls.md`.

Chi tiết lộ trình: vault Obsidian `8 - IoT/IoT Roadmap.md`. Cổng kiểm tra: `8 - IoT/guides/04-checkpoints.md`.

## Board

- **ESP32-S3 DevKit** ×1, cáp USB data.
- Logic 3.3V; không đưa 5V vào GPIO.
- Toolchain: Homebrew, ESP-IDF (ghim version trong `docs/environment.md`), VS Code + ESP-IDF extension, Git, Wokwi cho phần mô phỏng.

## Board và quy trình tuần

Board: https://github.com/22Teikk/iot-lab/projects — project **iot-lab — Lộ trình 26 tuần** (7 milestone theo giai đoạn).

- Issue #1–#27 = tuần 00–26. Field `Tuần` (0–26) và `Status` (Todo / In Progress / Done).
- Mỗi mục trong "Tiêu chí nghiệm thu" của tuần là một **sub-issue** của issue tuần, nhãn `task`, tiêu đề `Tuần NN.k · ...`; tick checkbox khi đạt.
- Board theo giai đoạn (`GĐ0`…`GĐ6`) hiện issue tuần; board `Việc nhỏ` hiện toàn bộ sub-issue đang mở.
- Dòng đời tuần: `Todo` → báo kết quả lần đầu (`KQ: ... | BC: ...`) → `In Progress` → gate Chủ nhật 21:00 đạt → `Done` + close issue tuần và sub-issue đạt.
- `scripts/week-status.sh <issue-number> <Todo|In Progress|Done>`: đặt `Status` trên project.
- Workflow tuần: commit + push bằng chứng lên `main`, dán vào comment/chú thích issue; secret không commit.

## Cấu trúc thư mục dự kiến

```text
iot-lab/
├── README.md
├── docs/
│   ├── environment.md
│   ├── architecture/
│   ├── protocol/
│   └── decisions/
├── firmware/
│   ├── week-01-gpio/
│   ├── week-03-i2c-driver/
│   ├── project-01-ble/
│   └── project-02-connected-device/
├── mobile/
├── backend/
├── infra/
├── tests/
├── hardware/
│   ├── bill-of-materials.md
│   └── wiring/
├── notes/
│   └── pitfalls.md
├── scripts/
│   └── week-status.sh
└── .github/workflows/
```

Chưa tạo tất cả thư mục ngay; tạo khi bắt đầu phần tương ứng.

## Quy ước mỗi tuần

- Code chạy được + README/ghi chú cách chạy.
- Sơ đồ nối dây khi có phần cứng.
- Log/test chứng minh kết quả.
- Một mục trong `notes/pitfalls.md`: triệu chứng → nguyên nhân → cách xác minh → cách sửa.
- Không commit secret (token, Wi-Fi password, key).
