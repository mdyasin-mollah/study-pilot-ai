# Setup

Requirements: Flutter 3.38.5, Dart bundled with Flutter, Java 17 and Android SDK.

Commands:
```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs --force-jit
flutter gen-l10n
dart format lib test
flutter analyze
flutter test
flutter run
```

Phone workflow: push a branch, open GitHub Actions, inspect CI and download the debug APK artifact. Termux is optional for Git operations; no local Android SDK is needed to use CI artifacts.

No service credentials are required for Phase 1. Supabase and LLM secrets must be configured server-side in later phases.
