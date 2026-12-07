[![Flutter CI](https://github.com/WTiebebedigha22/lunora/actions/workflows/flutter-ci.yml/badge.svg?branch=main)](https://github.com/WTiebebedigha22/lunora/actions/workflows/flutter-ci.yml)

# Lunora

> **License:** Proprietary — all rights reserved. See [LICENSE](LICENSE).

A PCOS-first wellness and cycle tracker for people whose symptoms and cycles do not always follow predictable patterns. Lunora helps users record what is happening, understand patterns in their history, and view estimates based on their own logged cycle data.

## What Lunora does

- **Track symptoms and wellbeing:** Log symptoms across hormonal, metabolic, mental, and cycle-related categories, alongside mood and daily notes.
- **Track periods and cycles:** Record period start and end dates, including irregular or variable cycles.
- **Estimate upcoming periods:** Use logged period start dates to estimate the next period start and show a possible date window. Estimates include context about available cycle history and variability.
- **Explore personal patterns:** Surface recurring symptom and mood patterns from comparable points in previous logged cycles when enough history is available.
- **Understand cycle history:** Review average, shortest, and longest recorded cycle intervals and see trends over time.
- **Track medications and supplements:** Keep records and use optional check-in reminders.
- **Prepare for appointments:** Export a PDF summary of recorded cycle and wellbeing information.
- **Learn at your own pace:** Read educational content within the app.

## What Lunora does not do

- It is **not** a medical device and does not diagnose, prevent, or treat PCOS or any other condition.
- It does **not** predict ovulation or fertile windows.
- It does **not** guarantee that a period will start on an estimated date. Estimates are informational and may be less useful when cycle history is limited or highly variable.
- It does **not** replace professional medical advice or a clinician's assessment.
- It is not a weight-loss app.

## Privacy-first design

Lunora is designed for local, on-device use:

- No account is required.
- App records are stored locally on the device.
- Core tracking does not rely on a cloud account or remote backend.
- PDF exports are initiated by the user, who chooses where to save or share the file.

Uninstalling the app or losing access to the device may result in loss of locally stored records. PDF reports are summaries, not complete restorable backups of all app data.

See [the Privacy Policy](legal/PRIVACY_POLICY.md).

## Technology

- **Flutter / Dart** — Android and iOS application
- **Hive** — local on-device storage
- **fl_chart** — cycle and symptom visualizations
- **pdf** and **printing** — PDF report generation and sharing
- **flutter_local_notifications** — optional local reminders
- **flutter_localizations** — localization infrastructure

## Project structure

```
lib/
├── core/
│   ├── storage/        # Hive adapters and LunoraStore
│   └── theme/          # Design tokens, themes, shared widgets
├── features/
│   ├── onboarding/     # First-run flow
│   ├── history/        # Cycle and symptom trends
│   ├── symptoms/       # Symptom logging
│   ├── cycle/          # Cycle history, estimates, and statistics
│   └── settings/       # Preferences, reports, and data settings
├── shared/
│   └── models/         # LunoraState, DayLog, Cycle, SymptomCatalog
├── l10n/               # ARB files and generated localizations
└── main.dart
```

## Run locally

### Requirements

- Flutter 3.32 or later
- Dart 3.5 or later

### Setup

```bash
git clone https://github.com/WTiebebedigha22/lunora.git
cd lunora
flutter pub get
flutter gen-l10n
flutter run
```

### Localization

When editing files under `lib/l10n/*.arb`, regenerate the localization output:

```bash
flutter gen-l10n
```

The generated localization class is `LunoraLocalizations`, configured through `l10n.yaml`. Do not edit generated localization files manually.

### Quality checks

Run these before submitting changes or preparing a build:

```bash
flutter analyze
flutter test
```

## Build

```bash
# Debug APK
flutter build apk --debug

# Release APK (requires Android signing configuration)
flutter build apk --release

# iOS release (requires macOS and Xcode)
flutter build ios --release
```

## Project status

Lunora is an actively developed prototype and has not yet been published to the app stores. Product, privacy, accessibility, and release-readiness checks remain part of the pre-release work.

## Medical and estimate disclaimer

Lunora is a personal tracking and wellness tool, not a medical device. Cycle estimates and personal pattern summaries are generated from information the user has logged; they are not guarantees, diagnoses, or medical predictions. Individual cycles can vary, and estimates may be inaccurate, especially when there is limited history or irregularity. Lunora does not estimate ovulation or fertile windows. Consult a qualified healthcare professional for medical concerns or decisions.

## License

This repository and its contents are proprietary and all rights are reserved. Viewing the source does not grant permission to copy, modify, distribute, sublicense, or commercially exploit the software. Any transfer or licence must be agreed in writing with the rights holder. See [LICENSE](LICENSE).
