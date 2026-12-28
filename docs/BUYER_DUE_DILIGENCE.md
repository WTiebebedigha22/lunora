# Lunora — Buyer Due-Diligence Brief

**Prepared:** 2 December 2026  
**Status:** Working prototype; not published to app stores  
**Acquisition format:** Proposed exclusive transfer of the application source code and agreed intellectual-property rights. Final scope and transfer terms must be documented in a signed agreement.

## Executive overview

Lunora is a Flutter/Dart wellness and cycle-tracking application designed with a PCOS-first product focus. It helps users record cycle dates, symptoms, mood and wellbeing notes; review personal history and recurring patterns; keep medication and supplement records; and export a PDF summary.

The application is a functioning prototype with a local-first architecture. It is not a medical device, does not diagnose or treat PCOS, and does not predict ovulation or fertile windows.

## Product capabilities

- Period and cycle start/end logging, with date-integrity validation.
- Upcoming period estimate window derived from the user's logged cycle history.
- Personal symptom and mood pattern summaries based on comparable cycle days, when enough history exists.
- Cycle history and trend visualizations.
- Medication and supplement records, with optional generic check-in reminders.
- Optional local reminders, using neutral notification title/body text.
- On-device PDF summary export.
- In-app educational content.

### Important product boundaries

- Estimates are informational and may be inaccurate, particularly with limited or variable history.
- There are no ovulation or fertile-window predictions.
- Medication records are not a dose-schedule or adherence-management system.
- PDF exports are summaries, not complete restorable backups.
- Core records are stored locally; there is no user account or cloud synchronization in the current prototype.

## Technology and architecture

- Flutter / Dart application.
- Hive local on-device persistence.
- fl_chart visualizations.
- pdf / printing for report generation.
- flutter_local_notifications and timezone support for local reminders.
- Localization infrastructure is included.

The repository README contains local setup and build instructions. The current version is 0.5.0+1.

## Verification completed

The owner reports the following checks on the locally built Android release APK:

- Flutter dependency resolution completed.
- Flutter tests: 11 passed.
- Flutter analyze: no errors; 74 warnings/information-level findings remain and should be triaged before a production release.
- Android release APK build succeeded; reported output size was approximately 57 MB.
- Manual device checks passed for onboarding/launch, cycle logging and invalid-date rejection, estimate updates, symptom patterns, medication records, PDF generation/opening, and persistence after restarting the app.

**Latest independently verified CI evidence (28 December 2026):** GitHub Actions run [#6](https://github.com/WTiebebedigha22/lunora/actions/runs/52376751026), commit `46918cfdb3344151916d45e86075527917625d2d`, passed dependency installation, localization generation, Dart analysis, all 11 tests, and Android debug APK build using Flutter 3.50.4 / Dart 3.14.4. This is not a signed production release build or an iOS build. The Android compiler emitted Java source/target 8 obsolescence warnings.

**Still awaiting owner confirmation:** actual notification delivery and the visible lock-screen notification wording on the test device. The implementation uses generic text ("A reminder from Lunora" / "You have a reminder. Open Lunora to view it."), but delivery has not yet been confirmed by the manual test.

## Release-readiness items for buyer / release engineer

The current Android project is configured for prototype testing, not final store publication:

1. The Android application ID is still `com.example.lunora`. A buyer should select and register the final package identifier before publishing.
2. The Gradle release build currently signs with the debug signing configuration. Production signing must be configured with a buyer-controlled keystore and kept out of source control.
3. Review and triage the 74 analyzer warnings/information findings.
4. Complete the notification delivery test on target Android versions and confirm permission behavior.
5. Complete a final dependency, privacy-disclosure, accessibility, and platform policy review.
6. Confirm store declarations, age rating, screenshots, privacy labels, and legal documents before submission.
7. iOS release packaging/signing and device testing require macOS/Xcode and remain separate release work.

## Privacy and data handling — current documented design

The product documentation describes local Hive storage, no account requirement, no cloud backup, and user-initiated PDF sharing. The current direct dependency list does not include an analytics or crash-reporting SDK. This is a preliminary source/configuration review, not a completed third-party SDK or platform privacy audit. Buyers should independently verify the complete dependency tree and store privacy declarations.

Source inspection confirms that the Hive database is opened without an app-managed encryption cipher. Local health records are therefore not app-encrypted at rest in this version. This limitation is disclosed in `legal/PRIVACY_POLICY.md`; device-level security remains important. The full dependency licence/network review and manual privacy tests are still outstanding.

Uninstalling the app or losing access to the device may result in loss of local records. The PDF export is not a complete data backup.

## Repository and handover

- Repository: https://github.com/WTiebebedigha22/lunora
- Default branch: `main`
- Current repository visibility at time of review: public.
- License in repository: proprietary / all rights reserved.
- Product contact in current legal drafts: wtiebebedigha@gmail.com

The final acquisition agreement should explicitly identify the transferred repositories, source code, design assets, brand assets, domains (if any), documentation, signing/release materials (if any), and any third-party components that remain under their own licences. Do not assume third-party package licences or platform accounts transfer with the source code.

## Commercial evidence and disclosures

No verified user count, revenue, subscription income, retention, clinical validation, or store traction has been supplied for this brief. These should not be represented as existing traction. The available evidence is the working prototype, repository, automated test results, manual owner testing, and genuine product screenshots.

## Suggested buyer handover checklist

- [ ] Agree exclusive asset scope and purchase price.
- [ ] Verify ownership and provenance of all code, graphics, fonts, copy, and other assets.
- [ ] Review third-party package and asset licences.
- [ ] Transfer repository ownership and any separately agreed brand/domain assets.
- [ ] Provide source build instructions and a clean buyer-controlled build.
- [ ] Configure buyer-owned Android/iOS identifiers, signing credentials, and store accounts.
- [ ] Transfer or replace contact details and legal notices.
- [ ] Sign an IP assignment / acquisition agreement and record payment and handover.

---

This brief is an accurate prototype disclosure document, not a valuation, legal opinion, clinical validation, or guarantee of store approval. The legal terms and acquisition agreement should receive jurisdiction-specific review before signing.
