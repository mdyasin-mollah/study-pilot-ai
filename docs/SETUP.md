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

The GitHub Actions workflow generates the Android platform folder, then runs `tool/configure_android.py` to set the registered Firebase Android application ID (`com.studypilot.android`), add Google Services Gradle plugin 4.6.0, Firebase BoM 35.3.0 and Analytics, and copy `config/firebase/google-services.json` into the generated app module.

Firebase client config is not a server secret. Restrict its API key in Google Cloud Console. Never commit service-account JSON, private keys or LLM provider secrets.

Before testing cloud features, the Firebase project owner must enable Email/Password and Google sign-in, create the Firestore database, enable Storage, deploy the repository's Firestore/Storage rules, and add SHA-1/OAuth credentials for Google Sign-In. Until these console steps are complete, local study features remain available but cloud features may be unavailable.

For account testing use Profile → Account. For reminders use Profile → Study reminders; reminders are opt-in and Android notification permission is requested only when enabled.
