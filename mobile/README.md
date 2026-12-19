# BioShield-AI Mobile App

Offline-first biosecurity platform built with Flutter.

## Features

- Offline-first architecture with local SQLite storage
- Riverpod state management
- Drift database with sync queue
- Voice logging with speech-to-text
- QR code scanning for shed identification
- Manual log entry forms
- Connectivity-aware sync status UI
- On-device anomaly detection
- Hindi and English language support

## Setup

1. Install Flutter 3.18+
2. Run `flutter pub get`
3. Run `flutter pub run build_runner build` to generate Drift files
4. Run `flutter run`

## Build

```bash
flutter run
flutter build apk --release
flutter build ios --release
```

## Architecture

```
lib/
├── core/           # Constants, theme, utilities
├── data/           # Database, models, repositories
├── domain/         # Business entities and use cases
├── features/       # UI screens (dashboard, voice, qr, manual, settings)
├── providers/      # Riverpod providers
├── services/       # Sync, speech, notifications, anomaly detection
└── l10n/           # Internationalization (en, hi)
```
