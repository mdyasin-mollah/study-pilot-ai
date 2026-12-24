# StudyPilot AI

A bilingual, offline-first study workspace built with Flutter for students.

## Current features
- English and Bangla interface.
- Eight selectable colour themes with system/light/dark modes.
- Responsive Material 3 navigation and animated screen transitions.
- Local subjects and notes library.
- Persistent flashcards with reveal, mastered and review-again states.
- Study planner with due dates and completion tracking.
- Local-first Drift SQLite database.

## Run locally
1. Install Flutter stable and Android Studio.
2. Run `flutter pub get`.
3. Generate local database code: `dart run build_runner build --delete-conflicting-outputs`.
4. Generate localization: `flutter gen-l10n`.
5. Run: `flutter run`.

The CI workflow generates the Android platform folder on its runner, then analyzes, tests and builds a debug APK artifact.

## Product status
This is an actively developed foundation, not yet a complete AI study product. PDF/OCR, secure cloud sync, AI tutor, generated learning materials, focus analytics, backup/restore and signed release packaging remain on the roadmap. No cloud AI capability is presented as live until a secure backend is configured.

See `docs/` for architecture, database, privacy, testing and release plans.
