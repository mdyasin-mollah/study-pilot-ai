# StudyPilot AI

An offline-first, bilingual study workspace built with Flutter for Bangladeshi students.

## Current foundation
- English and Bangla interface.
- Four persistent study moods: Light, Dark, Comfort and Glass.
- Material 3 components and animated mood transitions.
- Local subjects, notes, flashcards and study planner.
- 25-minute focus timer UI.
- Drift SQLite storage for study content.

## Run locally
1. Install Flutter stable and Android Studio.
2. Run `flutter pub get`.
3. Generate local database code: `dart run build_runner build --delete-conflicting-outputs`.
4. Generate localization: `flutter gen-l10n`.
5. Run: `flutter run`.

The CI workflow generates the Android platform folder on its runner, then analyzes, tests and builds a debug APK artifact.

## Product status
This is an active offline-first foundation. PDF/OCR import, lifecycle-safe focus sessions, analytics, encrypted backup/restore, Firebase authentication/sync and secure AI services are not yet complete. No cloud AI capability is presented as live until a secure backend is configured.

See `docs/` for architecture, design system, database, privacy, testing and release plans.
