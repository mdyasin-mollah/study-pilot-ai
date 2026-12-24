import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();
  static final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  static const _messages = [
    'একটু একটু করে এগোলেই বড় লক্ষ্য পূরণ হয়। আজকের পড়াটা শুরু করো! 📚',
    'তুমি যতটা ভাবছ, তার চেয়েও বেশি পারবে। আজ ২৫ মিনিট নিজের জন্য রাখো। ✨',
    'আজকের ছোট্ট চেষ্টা, আগামী দিনের আত্মবিশ্বাস। চালিয়ে যাও! 🌱',
    'বিরতি নাও, পানি খাও, তারপর আবার মন দিয়ে পড়ায় ফিরো। 💙',
  ];

  static Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(const InitializationSettings(android: android));
    final platform = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await platform?.createNotificationChannel(const AndroidNotificationChannel(
      'study_motivation', 'Study motivation',
      description: 'Gentle reminders to keep your study habit going.',
      importance: Importance.high,
    ));
  }

  static Future<bool> requestPermission() async {
    final platform = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    return await platform?.requestNotificationsPermission() ?? false;
  }

  static Future<void> enableDailyReminders() async {
    if (!await requestPermission()) {
      throw StateError('Notification permission was not granted.');
    }
    await scheduleStudyReminders();
  }

  static Future<void> scheduleStudyReminders() async {
    final platform = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (platform == null) return;
    const details = NotificationDetails(android: AndroidNotificationDetails(
      'study_motivation', 'Study motivation',
      channelDescription: 'Gentle reminders to keep your study habit going.',
      importance: Importance.high, priority: Priority.defaultPriority,
      icon: '@mipmap/ic_launcher',
    ));
    final day = DateTime.now().day;
    await _plugin.periodicallyShow(
      7301, 'Your future self will thank you ✨',
      _messages[day % _messages.length], RepeatInterval.daily, details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
    await _plugin.cancel(7302);
  }

  static Future<void> cancelStudyReminders() async {
    await _plugin.cancel(7301);
    await _plugin.cancel(7302);
  }

  static Future<void> showTestNotification({bool bangla = false}) => _plugin.show(
    7303, bangla ? 'চালিয়ে যাও! 🌟' : 'You are doing great! 🌟',
    bangla ? 'আজকের ছোট্ট পড়াটাও তোমার অগ্রগতি।' : 'Even a short study session is progress.',
    const NotificationDetails(android: AndroidNotificationDetails(
      'study_motivation', 'Study motivation',
      channelDescription: 'Gentle reminders to keep your study habit going.',
      importance: Importance.high, priority: Priority.high,
    )),
  );
}
