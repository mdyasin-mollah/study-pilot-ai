import 'package:flutter/material.dart';

enum StudyMood { light, dark, comfort, glass }

extension StudyMoodStyle on StudyMood {
  String get id => name;
  static StudyMood fromId(String? value) => StudyMood.values.firstWhere(
    (mood) => mood.id == value,
    orElse: () => StudyMood.light,
  );
}

abstract final class AppTheme {
  static const _ink = Color(0xFF182235);
  static const _muted = Color(0xFF68758B);
  static const _line = Color(0xFFE7EAF1);

  static ThemeData build(StudyMood mood) {
    final Color seed;
    final Color background;
    final Color surface;
    final Color elevated;
    final Color foreground;
    final Color muted;
    final Color border;
    final bool dark;
    final bool glass;

    switch (mood) {
      case StudyMood.light:
        seed = const Color(0xFF536DFE);
        background = const Color(0xFFF5F7FC);
        surface = Colors.white;
        elevated = const Color(0xFFFFFFFF);
        foreground = _ink;
        muted = _muted;
        border = _line;
        dark = false;
        glass = false;
      case StudyMood.dark:
        seed = const Color(0xFF9AAEFF);
        background = const Color(0xFF05070D);
        surface = const Color(0xFF10141E);
        elevated = const Color(0xFF171D2A);
        foreground = const Color(0xFFF1F4FC);
        muted = const Color(0xFFA4AEC2);
        border = const Color(0xFF252D3D);
        dark = true;
        glass = false;
      case StudyMood.comfort:
        seed = const Color(0xFF987044);
        background = const Color(0xFFF3EBDD);
        surface = const Color(0xFFFBF5E9);
        elevated = const Color(0xFFFFF9EF);
        foreground = const Color(0xFF392F25);
        muted = const Color(0xFF82715F);
        border = const Color(0xFFE7DCCB);
        dark = false;
        glass = false;
      case StudyMood.glass:
        seed = const Color(0xFFB8C8FF);
        background = const Color(0xFF10172A);
        surface = const Color(0xB82A3857);
        elevated = const Color(0xCC344566);
        foreground = const Color(0xFFF4F6FF);
        muted = const Color(0xFFC0CAE0);
        border = const Color(0x66DCE5FF);
        dark = true;
        glass = true;
    }

    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: dark ? Brightness.dark : Brightness.light,
      surface: surface,
      primary: seed,
      onPrimary: dark ? const Color(0xFF10172A) : Colors.white,
      onSurface: foreground,
      outline: border,
    );
    final radius = BorderRadius.circular(22);
    final base = ThemeData(
      useMaterial3: true,
      brightness: dark ? Brightness.dark : Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: glass ? Colors.transparent : background,
      visualDensity: VisualDensity.standard,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: glass ? Colors.transparent : background,
        foregroundColor: foreground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: foreground, fontSize: 21, fontWeight: FontWeight.w800,
          letterSpacing: -.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: glass ? 0 : (mood == StudyMood.light ? 1 : 0),
        shadowColor: Colors.black.withValues(alpha: .08),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: border, width: glass ? 1 : .7),
        ),
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: elevated,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: seed, width: 1.6)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      ),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      )),
      outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: BorderSide(color: border),
      )),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: glass ? const Color(0xCC1D2942) : surface,
        indicatorColor: seed.withValues(alpha: .18),
        labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
          color: foreground, fontSize: 11,
          fontWeight: states.contains(WidgetState.selected) ? FontWeight.w800 : FontWeight.w500,
        )),
      ),
      textTheme: ThemeData(brightness: dark ? Brightness.dark : Brightness.light)
          .textTheme.apply(bodyColor: foreground, displayColor: foreground).copyWith(
        headlineLarge: TextStyle(fontSize: 32, height: 1.12, letterSpacing: -1.1, fontWeight: FontWeight.w900, color: foreground),
        headlineMedium: TextStyle(fontSize: 27, height: 1.15, letterSpacing: -.8, fontWeight: FontWeight.w800, color: foreground),
        titleLarge: TextStyle(fontSize: 19, letterSpacing: -.3, fontWeight: FontWeight.w800, color: foreground),
        bodyMedium: TextStyle(fontSize: 14, height: 1.5, color: muted),
      ),
      extensions: [MoodColors(background: background, surface: surface, elevated: elevated, foreground: foreground, muted: muted, border: border, isGlass: glass)],
    );
    return base;
  }
}

@immutable
class MoodColors extends ThemeExtension<MoodColors> {
  const MoodColors({required this.background, required this.surface, required this.elevated, required this.foreground, required this.muted, required this.border, required this.isGlass});
  final Color background, surface, elevated, foreground, muted, border;
  final bool isGlass;
  @override
  MoodColors copyWith({Color? background, Color? surface, Color? elevated, Color? foreground, Color? muted, Color? border, bool? isGlass}) => MoodColors(
    background: background ?? this.background, surface: surface ?? this.surface,
    elevated: elevated ?? this.elevated, foreground: foreground ?? this.foreground,
    muted: muted ?? this.muted, border: border ?? this.border, isGlass: isGlass ?? this.isGlass,
  );
  @override
  MoodColors lerp(ThemeExtension<MoodColors>? other, double t) {
    if (other is! MoodColors) return this;
    return MoodColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      elevated: Color.lerp(elevated, other.elevated, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      border: Color.lerp(border, other.border, t)!,
      isGlass: t < .5 ? isGlass : other.isGlass,
    );
  }
}
