import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_pilot_ai/app/theme.dart';

void main() {
  test('only the four requested moods are available', () {
    expect(StudyMood.values.map((mood) => mood.id), ['light', 'dark', 'comfort', 'glass']);
  });
  for (final mood in StudyMood.values) {
    test('${mood.name} mood builds a Material 3 theme', () {
      final theme = AppTheme.build(mood);
      expect(theme.useMaterial3, isTrue);
      expect(theme.extension<MoodColors>(), isNotNull);
    });
  }
  test('glass mood uses transparent scaffold and glass surfaces', () {
    final theme = AppTheme.build(StudyMood.glass);
    expect(theme.scaffoldBackgroundColor, Colors.transparent);
    expect(theme.extension<MoodColors>()!.isGlass, isTrue);
  });
  test('comfort mood uses a light warm palette', () {
    final theme = AppTheme.build(StudyMood.comfort);
    expect(theme.brightness, Brightness.light);
    expect(theme.scaffoldBackgroundColor, const Color(0xFFF3EBDD));
  });
}
