import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'core/firebase_services.dart';
import 'core/notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    FirebaseServices.initialized = true;
  } catch (error, stack) {
    // Offline-first study screens remain usable if a cloud service is disabled.
    debugPrint('Firebase initialization failed: $error');
    debugPrintStack(stackTrace: stack);
  }
  try {
    await NotificationService.initialize();
  } catch (error) {
    debugPrint('Notification setup failed: $error');
  }
  runApp(const ProviderScope(child: StudyPilotApp()));
}
