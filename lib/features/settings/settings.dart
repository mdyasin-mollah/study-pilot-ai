import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/theme.dart';

class SettingsState {
  const SettingsState({this.language = 'en', this.mood = StudyMood.light, this.goal = 60, this.onboarded = false});
  final String language;
  final StudyMood mood;
  final int goal;
  final bool onboarded;
  SettingsState copyWith({String? language, StudyMood? mood, int? goal, bool? onboarded}) =>
    SettingsState(language: language ?? this.language, mood: mood ?? this.mood, goal: goal ?? this.goal, onboarded: onboarded ?? this.onboarded);
}

final settingsProvider = StateNotifierProvider<SettingsController, SettingsState>((ref) => SettingsController());

class SettingsController extends StateNotifier<SettingsState> {
  SettingsController() : super(const SettingsState()) { unawaited(_load()); }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final legacyTheme = prefs.getString('theme');
    final legacyMood = legacyTheme == 'dark' ? 'dark' : 'light';
    state = SettingsState(
      language: prefs.getString('language') ?? 'en',
      mood: StudyMoodStyle.fromId(prefs.getString('mood') ?? legacyMood),
      goal: prefs.getInt('goal') ?? 60,
      onboarded: prefs.getBool('onboarded') ?? false,
    );
  }
  Future<void> setLanguage(String value) async {
    state = state.copyWith(language: value);
    await (await SharedPreferences.getInstance()).setString('language', value);
  }
  Future<void> setMood(StudyMood value) async {
    state = state.copyWith(mood: value);
    await (await SharedPreferences.getInstance()).setString('mood', value.id);
  }
  Future<void> setGoal(int value) async {
    state = state.copyWith(goal: value);
    await (await SharedPreferences.getInstance()).setInt('goal', value);
  }
  Future<void> finishOnboarding() async {
    state = state.copyWith(onboarded: true);
    await (await SharedPreferences.getInstance()).setBool('onboarded', true);
  }
}
