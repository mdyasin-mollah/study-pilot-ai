# Agent Guide

Read docs/PRODUCT_SPEC.md, docs/ARCHITECTURE.md and docs/PROGRESS.md before making changes.

Architecture: Flutter, Riverpod, go_router, Drift/SQLite and SharedPreferences. Keep feature code under lib/features, shared infrastructure under lib/core, routes/theme under lib/app and translations in lib/l10n.

Conventions: immutable state; typed providers; database access through providers/repositories; all user-facing strings in ARB; no fake data or dead buttons; clearly label unfinished features; keep secrets and user documents out of Git.

Database: schema in lib/core/database.dart. Increment schemaVersion for changes, add migration code and tests, and preserve existing user data.

Commands:
```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs --force-jit
flutter gen-l10n
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
```

Do not claim tests/builds passed without actual output. Update docs/PROGRESS.md and docs/KNOWN_ISSUES.md each session. Implement vertical slices and keep every phase runnable.
