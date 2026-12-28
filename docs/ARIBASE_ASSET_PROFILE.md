# Lunora — Aribase Repository Assessment Pack

**Prepared:** 28 December 2026  
**Purpose:** Factual preparation for an Aribase code-repository assessment. This is not a sale listing, valuation, warranty, or grant of licence.

## Asset summary

Lunora is an original Flutter/Dart mobile application focused on PCOS-aware cycle and wellbeing tracking. The current documented feature set includes period and cycle logging, symptom and mood records, history and pattern summaries, informational period estimates based on user-entered history, medication/supplement records, optional local reminders, educational content, and user-initiated PDF summaries.

The repository README describes a local-first prototype. It is not documented as a production service with verified external users or revenue. Do not represent it as such without new evidence.

## Repository facts

- Repository: https://github.com/WTiebebedigha22/lunora
- Default branch: `main`
- Repository was public when this pack was prepared.
- Proprietary all-rights-reserved notice is present in `LICENSE`.
- A buyer due-diligence brief already exists at `docs/BUYER_DUE_DILIGENCE.md`.
- Git history includes feature work, fixes, test-related changes, CI setup, documentation and release-readiness work. Preserve the complete history; do not squash or rewrite it for assessment.
- GitHub Actions Flutter CI is configured in `.github/workflows/flutter-ci.yml`.
- Recent commit history includes a buyer due-diligence document and CI/build work. This history is useful context but is not evidence of multi-year or multi-contributor production maintenance.

## Technical profile

- Language/framework: Dart, Flutter.
- Persistence: Hive, local on-device storage.
- Charts: fl_chart.
- Reports: pdf and printing.
- Notifications: flutter_local_notifications with timezone support.
- Localization infrastructure is present.
- Direct dependencies are declared in `pubspec.yaml`.

## Evidence and limitations to disclose

- The README describes the product as an actively developed prototype and says it has not been published to app stores.
- No verified production customer count, revenue, retention, or commercial deployment evidence is currently documented.
- The existing buyer brief records owner-reported earlier verification (11 tests passed; analyzer findings remained; Android release build and selected manual checks reported successful). These are historical owner-reported results, not a fresh CI result for this assessment. Re-run current CI and attach the current run URL before making a present-tense test claim.
- The README documents local storage and no account/cloud sync in the current prototype. A full dependency, privacy, and platform-permission audit remains necessary.
- Source inspection of `lib/core/storage/lunora_store.dart` confirms the Hive box is opened without an app-managed encryption cipher. The local database is not app-encrypted at rest in this version; this limitation is now disclosed in `legal/PRIVACY_POLICY.md` and tracked in `docs/PRIVACY_AUDIT.md`.
- The README and buyer brief describe product boundaries: no diagnosis/treatment, no ovulation/fertile-window prediction, and estimates are informational only.

## Rights and provenance

The repository contains a proprietary copyright notice naming Ware Tiebebedigha. Before granting any AI-training/evaluation licence, verify that the rights holder controls all code, copy, UI artwork, icons, fonts, screenshots, and other included assets. Record any third-party/open-source components and their licences separately. Do not claim ownership of Flutter, Dart, packages, fonts, or other third-party material.

The current licence notice does not itself prove ownership of every bundled asset. Keep a component/asset provenance inventory and resolve any contributor or commissioned-work terms before submission.

## Aribase assessment answers — evidence-based

| Aribase question | Current evidence-based answer |
|---|---|
| Full commit history intact? | Git history is present; preserve it. |
| Issues, reviews or design documents included? | A buyer due-diligence document exists; GitHub issue history was not evidenced in this review. Confirm PR/review records and any external design records. |
| Production code that served real users? | Not established; repository describes an unpublished prototype. |
| Languages / scale | Dart / Flutter; obtain exact line count from Aribase scorer rather than estimating. |
| Ownership / rights | Proprietary notice exists; complete asset and contributor provenance review is still required. |

## Before requesting assessment

- [ ] Run current `flutter pub get`, `flutter gen-l10n`, `flutter analyze`, and `flutter test`; retain CI links and logs.
- [ ] Export/retain full commit history and any relevant pull-request discussions.
- [ ] Inventory artwork, fonts, copy, dependencies, and their rights.
- [ ] Review the full history for credentials, personal information, and private data; use Aribase's preparation process for buyer-facing sanitization.
- [ ] Confirm whether to make the repository private before issuing Aribase a narrowly scoped read-only token.
- [ ] Confirm the rights holder and authority to license all included material.

## Licence negotiation guardrails

No AI-training/evaluation rights are granted by this document. Review the written agreement for permitted uses, derivative/retention rights, sublicensing, exclusivity, duration, territory, withdrawal, security, deletion, indemnities, payment, and audit/reporting. Prefer non-exclusive terms unless a separately negotiated premium justifies exclusivity. Do not approve a licence until the exact asset scope and compensation are in writing.


## Expanded repository inventory — directly inspected files

The following repository files were fetched from the default branch for this preparation:

- `README.md`: documents product scope, local-first privacy model, setup/build commands, Flutter/Dart requirements, project structure, prototype status, and medical/estimate boundaries.
- `pubspec.yaml`: package name `lunora`, version `0.5.0+1`, Dart SDK constraint `^3.5.0`, Flutter dependencies and asset declarations.
- `LICENSE`: proprietary / all-rights-reserved notice.
- `legal/PRIVACY_POLICY.md`: linked by the README; the complete policy text and its consistency with runtime behavior still need a separate review.
- `.github/workflows/flutter-ci.yml`: triggers on pushes and pull requests to `main`, plus manual dispatch; uses Ubuntu, stable Flutter, dependency installation, localization generation, analysis, tests, and Android debug APK build. It grants the workflow read-only contents permission and uses concurrency cancellation.
- `docs/BUYER_DUE_DILIGENCE.md`: existing owner-facing prototype disclosure and handover checklist.
- `docs/ARIBASE_ASSET_PROFILE.md`: this assessment pack.

### Dependency and implementation profile

The current manifest declares Flutter localization, Hive Flutter, intl, fl_chart, pdf, printing, url_launcher, flutter_local_notifications, flutter_timezone, and timezone, among other Flutter dependencies. It also declares Flutter test/lint and launcher/splash tooling. The manifest contains an archive dependency override. This is a manifest inventory only; it is not a transitive dependency, vulnerability, licence compatibility, or software bill-of-materials audit.

### Asset and licensing inventory status

The default-branch asset directory currently contains two bundled image files: `assets/icons/icon.png` and `assets/icons/splash_screen.png`. Their creator, source files, creation dates, and licence/assignment records have not been independently established. Treat these as **provenance pending**, not as cleared original assets, until the rights holder can document their origin.

The direct Flutter dependencies declared in `pubspec.yaml` include `material_ui`, `cupertino_icons`, `hive_flutter`, `intl`, `fl_chart`, `pdf`, `printing`, `url_launcher`, `flutter_local_notifications`, `flutter_timezone`, and `timezone`, plus Flutter SDK and development tooling. `pubspec.lock` pins resolved package versions and includes an `archive` dependency override. This is an inventory, **not** a complete third-party licence compatibility review or software bill of materials. Obtain and retain licence text/notices for every direct and transitive package before making a blanket rights-clearance statement.

### Android release configuration disclosure

The Android application ID is currently `com.example.lunora`, and the release build type in `android/app/build.gradle.kts` currently uses the debug signing configuration. These are prototype defaults, not production release settings. A buyer/release owner must choose the final unique application ID and configure a buyer-controlled release keystore outside source control. The passing CI workflow builds a **debug APK** only.

### CI and test evidence status

The latest default-branch CI run was verified on 28 December 2026: [GitHub Actions run #6](https://github.com/WTiebebedigha22/lunora/actions/runs/52376751026) completed successfully for commit `46918cfdb3344151916d45e86075527917625d2d`. The job used Flutter 3.50.4 and Dart 3.14.4; dependency installation, localization generation, analysis, all 11 tests, and the Android debug APK build passed. The log includes Java source/target 8 obsolescence warnings from Android compilation. This verifies a debug build only, not a signed production release or iOS build.

The earlier buyer brief's 11 passing tests and Android release build are historical owner-reported results. Do not present them as a current independently reproduced result.

### Facts still not established

- Default-branch GitHub API audit on 28 Dec 2026 returned 21 commits, from 22 Nov 2026 13:34:48 UTC through 28 Dec 2026 20:08:14 UTC; all returned commits are attributed to the `WTiebebedigha22` account. Seven branches were visible: `main`, `ci/add-flutter-pull-request-checks`, `hardening/cycle-data-integrity`, `hardening/storage-recovery`, `privacy/neutral-notification-copy`, `sale/buyer-due-diligence-pack`, and `sale/documentation-consistency`. Six pull requests were found, all closed; no standalone GitHub issues were returned by the issue search. This is a snapshot of the default-branch history and visible repository metadata, not a claim about every remote ref or deleted branch.
- Exact source-code line count and generated/vendor-code exclusions.
- Review-comment totals and any design discussions outside GitHub remain unverified. Six closed pull requests are visible; no standalone issues were returned by the repository issue search.
- Full third-party asset provenance and contributor assignment records.
- A signed production Android release build and iOS release build remain unverified.
- Current store status beyond the README's statement that the prototype has not been published.
- Any independently verified users, revenue, retention, or commercial deployment.

Do not fill these fields with estimates. Export them from GitHub or the relevant owner records and attach dated evidence.


## Verified GitHub evidence snapshot — 28 December 2026

- Default branch: `main`; repository visibility: public; repository size reported by GitHub: 2,680 KB.
- Default-branch commit page audit: 21 commits; earliest returned commit 22 Nov 2026; latest 28 Dec 2026. All returned commit author accounts are `WTiebebedigha22`.
- Visible branches: 7 (listed above). The repository search surfaced 6 pull requests, all closed, and no standalone issues.
- Current CI: successful run #5, commit `72edba0c334d2cc5aaecca6c7d9d1238c476182a`: https://github.com/WTiebebedigha22/lunora/actions/runs/52375678206.
- CI steps passed: checkout, Flutter setup, dependency install, localization generation, analysis, tests, Android debug APK build.
- This evidence demonstrates a successful CI validation path; it does not prove external users, revenue, store publication, complete rights clearance, or a production service.
