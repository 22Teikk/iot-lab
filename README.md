# iot-lab

A 26-week IoT learning repository: from ESP32-S3 fundamentals to BLE, Wi-Fi, MQTT/TLS, backend, dashboard, and OTA.

## Learning Objectives

- Build a solid foundation in ESP32 and ESP-IDF: GPIO, I2C, SPI, ADC, timers, tasks, and stack management.
- Write basic sensor drivers from scratch before adopting complete libraries.
- Implement reliable two-way BLE provisioning with reconnection support.
- Build an end-to-end IoT vertical slice: device → MQTT/TLS → backend/data store → dashboard/app → OTA and monitoring.
- Produce one evidence-backed commit every week (code, logs, measurement photos, diagrams) and add one entry to `notes/pitfalls.md`.

Detailed roadmap: Obsidian vault `8 - IoT/IoT Roadmap.md`.

Checkpoints: `8 - IoT/guides/04-checkpoints.md`.

## Board

- **ESP32-S3 DevKit** ×1, USB data cable.
- 3.3V logic; never apply 5V to GPIO pins.
- Toolchain: Homebrew, ESP-IDF (pin the version in `docs/environment.md`), VS Code + ESP-IDF extension, Git, and Wokwi for simulation.

## Board and Weekly Workflow

Board: https://github.com/22Teikk/iot-lab/projects — project **iot-lab — 26-Week Roadmap** (7 milestones organized by phase).

- Issues #1–#27 = weeks 00–26. Fields: `Week` (0–26) and `Status` (Todo / In Progress / Done).
- Each acceptance criterion for a week must be a **sub-issue** of that week's issue, labeled `task`, with the title format `Week NN.k · ...`. Check the checkbox once the criterion is met.
- Phase boards (`GĐ0`…`GĐ6`) display weekly issues. The `Small Tasks` board displays all open sub-issues.
- Weekly lifecycle: `Todo` → submit the initial result (`Result: ... | Evidence: ...`) → `In Progress` → pass the Sunday 21:00 gate → `Done` + close the weekly issue and completed sub-issues.
- `scripts/week-status.sh <issue-number> <Todo|In Progress|Done>`: update the `Status` field in the project.
- Weekly workflow: commit and push evidence to `main`, then include it in the issue comment/description. Never commit secrets.

## Planned Directory Structure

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

Do not create all directories upfront. Create each directory when its corresponding phase begins.

## Weekly Requirements

- Working code + README/documentation explaining how to run it.
- Wiring diagram whenever hardware is involved.
- Logs/tests demonstrating successful results.
- One entry in `notes/pitfalls.md`, following the format: symptom → cause → verification method → fix.
- Never commit secrets (tokens, Wi-Fi passwords, keys).