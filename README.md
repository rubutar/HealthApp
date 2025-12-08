# HealthApp – Apple Watch & Health Portfolio

A personal code portfolio focused on **Health-related apps and Apple Watch development**, showcasing real implementations of **WidgetKit, Complications, Health data visualization, and Watch–iPhone data syncing**.

This repository is intended for:
- iOS & watchOS developers
- Recruiters hiring Apple ecosystem engineers
- Clients looking for real Apple Watch & health-related implementations

---

## ✨ Current Features

### 1. Open Gauge Range for Circular & Corner Complications
Implementation of **open-style circular gauges** for Apple Watch complications using `WidgetKit` and `Gauge`.

**Included:**
- ✅ Circular accessory gauge
- ✅ Corner complication gauge
- ✅ Dynamic value rendering
- ✅ Gradient tint support
- ✅ Placeholder for missing data (e.g. `--`)
- ✅ VoiceOver-friendly labels

**Use Case Examples:**
- HRV (Heart Rate Variability)
- Streak progress
- Stress level
- Daily recovery score

---

## 🛠 Tech Stack

- **Swift**
- **SwiftUI**
- **WidgetKit**
- **watchOS**
- **App Groups (UserDefaults)**
- **Health Data Visualization (Mock + Real-ready)**

---

## 📂 Repository Structure (Planned)

```txt
healthApp/
├── iOSApp/
├── WatchApp/
├── WidgetExtension/
│   ├── CircularGauge.swift
│   ├── CornerGauge.swift
│   └── TimelineProvider.swift
├── Shared/
│   └── AppGroupStorage.swift
└── README.md
