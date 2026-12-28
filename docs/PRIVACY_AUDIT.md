# Privacy audit

**Source-review status: 28 December 2026.** This is a source/configuration review, not final release sign-off. Items marked pending require runtime testing, full dependency review, or owner evidence; do not treat this document as proof that every privacy control has been tested.

## Verified source and configuration findings

### Data flow and storage
- App state is stored locally in the Hive box named `lunora`, primarily under key `state_v1`; recovery copies use the `recovery_state_` key prefix.
- The current `Hive.openBox(_boxName)` call does not provide a Hive encryption cipher. **The Hive database is not app-encrypted at rest in this version.** The Privacy Policy now discloses this.
- The app has no account or cloud-sync implementation in the reviewed application source. A source search did not identify app-owned HTTP clients, Firebase Analytics, Crashlytics, or a telemetry SDK. This is not a complete transitive dependency or binary network audit.
- The Insights screen opens external educational sources using `url_launcher`. This hands the URL to an external application/browser; no Lunora health-entry payload is intentionally attached to those links.
- PDF reports are generated and shared through the operating-system sharing/printing flow. Once a user shares or saves a report, its destination and handling are outside Lunora's control.

### Direct dependencies
The direct runtime dependencies in `pubspec.yaml` include:
- `material_ui`
- `cupertino_icons`
- `hive_flutter`
- `intl`
- `fl_chart`
- `pdf`
- `printing`
- `url_launcher`
- `flutter_local_notifications`
- `flutter_timezone`
- `timezone`
- Flutter SDK localization packages

Development dependencies include Flutter test/lint tooling, `flutter_launcher_icons`, and `flutter_native_splash`. The manifest also overrides `archive`. A full direct and transitive dependency licence, vulnerability, and network-behavior review is still pending.

### Permissions and platform configuration
- Android `AndroidManifest.xml` declares `RECEIVE_BOOT_COMPLETED` for restoring scheduled notifications after device restart. The app requests notification permission at runtime through the notifications plugin.
- No Android INTERNET, location, camera, contacts, microphone, or photo-library permission is declared in the reviewed main manifest.
- The reviewed iOS `Info.plist` contains no location, camera, contacts, microphone, or photo-library usage-description strings. Notification authorization is requested through the notifications plugin.
- Confirm the merged Android manifest and final iOS archive permissions during release validation, because plugins and build variants can affect the final package.

## Manual and release checks still pending

- [ ] Verify PDF export contents and confirm the OS share sheet is the only transfer path; test destinations separately.
- [ ] Verify notification permission prompts, scheduling, lock-screen copy, reboot restoration, and cancellation on supported Android/iOS versions.
- [ ] Test Clear all data, app restart, uninstall/reinstall, and storage recovery on real devices.
- [ ] Confirm behavior for device backup/restore and whether platform backups include local health records.
- [ ] Review every direct and transitive package licence and retain third-party notices/SBOM.
- [ ] Complete a dependency vulnerability and network-behavior scan.
- [ ] Inspect final Android merged manifest and iOS archive privacy declarations.
- [ ] Complete store privacy labels/declarations and legal review before publication.
- [ ] Decide whether app-managed at-rest encryption should be implemented before release; if so, design key management and migration/recovery before changing the storage format.
- [ ] Obtain clinician review of educational content; the current clinician-review record is still blank.
- [ ] Complete accessibility testing on TalkBack and VoiceOver; the separate accessibility audit remains a checklist.

## Analytics decision

No analytics or advertising SDK is declared as a direct dependency, and no analytics implementation was identified in the reviewed application source. This is not a guarantee about every transitive dependency or platform service; complete the dependency and binary review before making an unconditional store privacy declaration.
