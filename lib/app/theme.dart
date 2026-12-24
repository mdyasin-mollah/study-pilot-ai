import 'package:flutter/material.dart';

class StudyPalette {
  const StudyPalette({required this.id, required this.name, required this.seed, required this.gradient});
  final String id;
  final String name;
  final Color seed;
  final List<Color> gradient;
}

abstract final class AppTheme {
  static const palettes = <StudyPalette>[
    StudyPalette(id: 'ocean', name: 'Ocean', seed: Color(0xFF5577F5), gradient: [Color(0xFF5577F5), Color(0xFF69C8E8)]),
    StudyPalette(id: 'aurora', name: 'Aurora', seed: Color(0xFF8067F5), gradient: [Color(0xFF8067F5), Color(0xFFE47BC4)]),
    StudyPalette(id: 'sunset', name: 'Sunset', seed: Color(0xFFFF805D), gradient: [Color(0xFFFF805D), Color(0xFFFFC36B)]),
    StudyPalette(id: 'mint', name: 'Mint', seed: Color(0xFF16A889), gradient: [Color(0xFF16A889), Color(0xFF8BD8B5)]),
    StudyPalette(id: 'rose', name: 'Rose', seed: Color(0xFFE45D91), gradient: [Color(0xFFE45D91), Color(0xFFFFA8A8)]),
    StudyPalette(id: 'midnight', name: 'Midnight', seed: Color(0xFF5C78B8), gradient: [Color(0xFF293D70), Color(0xFF667DB6)]),
    StudyPalette(id: 'lavender', name: 'Lavender', seed: Color(0xFF9A83E8), gradient: [Color(0xFF9A83E8), Color(0xFFC8A9F0)]),
    StudyPalette(id: 'citrus', name: 'Citrus', seed: Color(0xFF8AAB32), gradient: [Color(0xFF8AAB32), Color(0xFFE3C65C)]),
  ];

  static StudyPalette palette(String id) => palettes.firstWhere((p) => p.id == id, orElse: () => palettes.first);

  static ThemeData build(Brightness brightness, String paletteId) {
    final dark = brightness == Brightness.dark;
    final selected = palette(paletteId);
    final scheme = ColorScheme.fromSeed(
      seedColor: selected.seed,
      brightness: brightness,
      surface: dark ? const Color(0xFF151B2B) : const Color(0xFFFFFEFF),
    );
    final ink = dark ? const Color(0xFFF4F5FC) : const Color(0xFF1B2032);
    final muted = dark ? const Color(0xFFA6AEC4) : const Color(0xFF747B91);
    final line = dark ? const Color(0xFF2B344A) : const Color(0xFFE9EAF2);
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? const Color(0xFF0D1220) : const Color(0xFFF5F6FC),
      visualDensity: VisualDensity.standard,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: dark ? const Color(0xFF0D1220) : const Color(0xFFF5F6FC),
        foregroundColor: ink,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w800, letterSpacing: -.5),
      ),
      cardTheme: CardThemeData(
        color: dark ? const Color(0xFF151B2B) : Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: BorderSide(color: line.withValues(alpha: .75))),
      ),
      dividerTheme: DividerThemeData(color: line, thickness: 1, space: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark ? const Color(0xFF1C2437) : const Color(0xFFF3F4FA),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: BorderSide(color: selected.seed, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 16),
      ),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: .1),
      )),
      outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
        side: BorderSide(color: line),
      )),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: dark ? const Color(0xFF151B2B) : Colors.white,
        indicatorColor: selected.seed.withValues(alpha: .14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(fontSize: 11, fontWeight: states.contains(WidgetState.selected) ? FontWeight.w800 : FontWeight.w500)),
      ),
      textTheme: ThemeData(brightness: brightness).textTheme.apply(bodyColor: ink, displayColor: ink).copyWith(
        headlineLarge: TextStyle(fontSize: 32, height: 1.12, letterSpacing: -1.1, fontWeight: FontWeight.w900, color: ink),
        headlineMedium: TextStyle(fontSize: 27, height: 1.15, letterSpacing: -.8, fontWeight: FontWeight.w800, color: ink),
        titleLarge: TextStyle(fontSize: 19, letterSpacing: -.3, fontWeight: FontWeight.w800, color: ink),
        bodyMedium: TextStyle(fontSize: 14, height: 1.5, color: muted),
      ),
    );
    return base;
  }
}
