# StudyPilot AI

**Learn. Practice. Master.**

An offline-first study workspace for Bangladeshi college and university students, HSC learners and admission candidates.

## Current implementation

Phase 1 foundation is on the feature branch `feat/phase-1-foundation`:
- Flutter + Material 3 app shell with five state-preserving tabs
- English and Bengali localization via ARB
- First-run onboarding
- Persistent language, theme and daily-goal preferences
- Drift/SQLite local subjects and notes
- Home dashboard based on real local records
- Subject creation, archive and deletion; note creation and deletion
- Database unit tests and GitHub Actions debug APK CI

Practice and Planner tabs are intentionally labelled as in development. AI Tutor is not active until a secure backend is configured. No demo AI answers or invented study statistics are shown.

## Run

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter analyze
flutter test
flutter run
```

## CI and Android

GitHub Actions generates the Android project in the runner, resolves packages, generates Drift/localization code, formats, analyzes, tests and builds a debug APK. Download the artifact from the successful workflow run.

## Architecture and roadmap

See [AGENTS.md](AGENTS.md) and the docs folder:
- Product scope: [docs/PRODUCT_SPEC.md](docs/PRODUCT_SPEC.md)
- Architecture: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- Setup: [docs/SETUP.md](docs/SETUP.md)
- Privacy: [docs/PRIVACY.md](docs/PRIVACY.md)
- Progress and known limitations: [docs/PROGRESS.md](docs/PROGRESS.md), [docs/KNOWN_ISSUES.md](docs/KNOWN_ISSUES.md)

Supabase, OCR, AI provider and signing credentials are intentionally not committed. Backend and AI features will be added only with server-side secrets, authorization, quotas and explicit document-upload consent.
