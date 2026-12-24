# StudyPilot AI

Offline-first bilingual study companion built with Flutter for Bangladeshi students.

## Current features
- English and Bangla UI.
- Four persistent study moods: Light, Dark, Comfort and Glass.
- Drift/SQLite subjects, notes, flashcards and planner tasks.
- Firebase Android initialization and Email/Password account flow.
- Google Sign-In integration (requires Firebase Console OAuth/SHA-1 setup).
- Firestore user-profile sync and Firebase Storage upload helpers.
- User-scoped Firestore and Storage rules.
- Optional daily study motivation notifications.
- GitHub Actions validation and debug APK artifact.

## Run locally
1. Install Flutter stable and Java 17.
2. Run `flutter pub get`.
3. Run `dart run build_runner build --delete-conflicting-outputs --force-jit`.
4. Run `flutter gen-l10n`.
5. Run `flutter run`.

The CI workflow generates the Android platform folder and configures the Firebase Android identity automatically.

## Firebase Console setup required
Enable Email/Password and Google providers, create the Firestore database, enable Storage, deploy the repository rules and register SHA-1/OAuth client credentials for Google sign-in. Firebase configuration values are public client identifiers; never commit service-account credentials or LLM secrets.

PDF import, full local-data cloud sync, persistent focus analytics, encrypted backup/restore and secure AI generation remain under development. No fake AI responses are shown.
