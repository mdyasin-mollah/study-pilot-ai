import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  const SettingsState({this.language = 'en', this.themeMode = ThemeMode.system, this.palette = 'ocean', this.goal = 60, this.onboarded = false});
  final String language;
  final ThemeMode themeMode;
  final String palette;
  final int goal;
  final bool onboarded;
  SettingsState copyWith({String? language, ThemeMode? themeMode, String? palette, int? goal, bool? onboarded}) =>
    SettingsState(language: language ?? this.language, themeMode: themeMode ?? this.themeMode, palette: palette ?? this.palette, goal: goal ?? this.goal, onboarded: onboarded ?? this.onboarded);
}

final settingsProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) => SettingsController());

class SettingsController extends StateNotifier<SettingsState> {
  SettingsController() : super(const SettingsState()) { unawaited(_load()); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    state = SettingsState(
      language: p.getString('language') ?? 'en',
      themeMode: ThemeMode.values.firstWhere((e) => e.name == (p.getString('theme') ?? 'system'), orElse: () => ThemeMode.system),
      palette: p.getString('palette') ?? 'ocean',
      goal: p.getInt('goal') ?? 60,
      onboarded: p.getBool('onboarded') ?? false,
    );
  }
  Future<void> setLanguage(String v) async { state = state.copyWith(language: v); await (await SharedPreferences.getInstance()).setString('language', v); }
  Future<void> setTheme(ThemeMode v) async { state = state.copyWith(themeMode: v); await (await SharedPreferences.getInstance()).setString('theme', v.name); }
  Future<void> setPalette(String v) async { state = state.copyWith(palette: v); await (await SharedPreferences.getInstance()).setString('palette', v); }
  Future<void> setGoal(int v) async { state = state.copyWith(goal: v); await (await SharedPreferences.getInstance()).setInt('goal', v); }
  Future<void> finishOnboarding() async { state = state.copyWith(onboarded: true); await (await SharedPreferences.getInstance()).setBool('onboarded', true); }
}
