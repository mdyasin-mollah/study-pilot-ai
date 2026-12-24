import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Firebase client configuration for the registered Android app.
/// These identifiers are public Firebase client configuration, not server secrets.
abstract final class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('StudyPilot Firebase web configuration is not registered.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Firebase is currently configured for Android only.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAvIBA-G2gY57xOZTCG7COAICfdWTUf3M0',
    appId: '1:97138201416:android:4f1653aac13a72fb51197d',
    messagingSenderId: '97138201416',
    projectId: 'studypilot-a',
    storageBucket: 'studypilot-a.firebasestorage.app',
  );
}
