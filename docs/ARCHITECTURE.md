# Lunora architecture

## Product boundary

Lunora is a local-first PCOS-aware cycle and wellbeing tracker. It records user-entered information and derives descriptive history and informational period estimates from that information. It does not diagnose or treat medical conditions and does not predict ovulation or fertile windows.

## Runtime layers

- **Presentation — `lib/features/`:** feature screens, forms, and feature-specific UI.
- **Shared domain models — `lib/shared/models/`:** cycle, symptom, and aggregate application-state models shared across features.
- **Core infrastructure — `lib/core/`:** local persistence, notifications, and reusable theme/components.
- **Content — `lib/content/`:** educational and editorial content.
- **Localization — `lib/l10n/`:** ARB source strings and generated localization classes.

## Data flow

1. A feature screen receives the current application state and an update callback.
2. User input is validated before it is added to the state.
3. The updated state is persisted through `LunoraStore` using Hive.
4. Screens derive charts, history, and estimates from the saved records.
5. Reports are generated only when the user requests an export.

## Important invariants

- Cycle dates are stored as canonical `YYYY-MM-DD` strings.
- Period ranges are inclusive; overlapping records are rejected.
- An ongoing period occupies dates through the current day for overlap validation.
- Unreadable persisted state must not be silently overwritten; recovery data is preserved before starting fresh.
- Notification previews use generic wording and must not reveal cycle, symptom, medication, or other health details.
- Estimates are informational and must not be represented as guaranteed dates or fertility predictions.

## Verification

Run from a clean checkout:

```sh
flutter pub get
flutter gen-l10n
flutter analyze
flutter test --coverage
python3 tool/check_coverage.py
flutter build apk --debug
```

The CI workflow runs the same dependency, localization, analysis, test, coverage, and Android debug-build gates. The coverage guard currently protects the cycle prediction and cycle statistics calculation modules; extend it as additional domain modules receive focused tests.
