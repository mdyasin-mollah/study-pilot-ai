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
    // Keep local-first study features available when Firebase Console setup
    // or network services are unavailable. Auth UI will show the real state.
    debugPrint('Firebase initialization failed: $error');
    debugPrintStack(stackTrace: stack);
  }
  try {
    await NotificationService.initialize();
    await NotificationService.requestPermission();
    await NotificationService.scheduleStudyReminders();
  } catch (error) {
    debugPrint('Notification setup failed: $error');
  }
  runApp(const ProviderScope(child: StudyPilotApp()));
}
