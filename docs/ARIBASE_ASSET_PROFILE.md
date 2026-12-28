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
