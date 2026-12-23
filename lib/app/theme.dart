import 'package:flutter/material.dart';
abstract final class AppTheme {
  static ThemeData get light => _make(Brightness.light);
  static ThemeData get dark => _make(Brightness.dark);
  static ThemeData _make(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(seedColor: dark ? const Color(0xFFA49BFF) : const Color(0xFF5146E5), brightness: brightness, surface: dark ? const Color(0xFF182135) : Colors.white);
    final text = dark ? const Color(0xFFF3F5FB) : const Color(0xFF172033);
    final border = dark ? const Color(0xFF303B52) : const Color(0xFFE1E5EE);
    return ThemeData(
      useMaterial3: true, brightness: brightness, colorScheme: scheme,
      scaffoldBackgroundColor: dark ? const Color(0xFF0E1424) : const Color(0xFFF6F7FB),
      appBarTheme: AppBarTheme(backgroundColor: dark ? const Color(0xFF0E1424) : const Color(0xFFF6F7FB), foregroundColor: text, elevation: 0),
      cardTheme: CardThemeData(color: dark ? const Color(0xFF182135) : Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: border))),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: const Size(48, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
      navigationBarTheme: NavigationBarThemeData(backgroundColor: dark ? const Color(0xFF182135) : Colors.white, indicatorColor: scheme.primary.withValues(alpha: 0.12)),
      textTheme: ThemeData(brightness: brightness).textTheme.apply(bodyColor: text, displayColor: text),
    );
  }
}
