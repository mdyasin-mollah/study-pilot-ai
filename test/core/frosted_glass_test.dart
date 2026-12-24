import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_pilot_ai/app/theme.dart';
import 'package:study_pilot_ai/core/widgets/frosted_glass.dart';

void main() {
  for (final mood in StudyMood.values) {
    testWidgets('FrostedGlass renders in ${mood.name} mood', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.build(mood),
          home: const Scaffold(
            body: FrostedGlass(
              child: Text('Frosted content'),
            ),
          ),
        ),
      );

      expect(find.byType(FrostedGlass), findsOneWidget);
      expect(find.text('Frosted content'), findsOneWidget);
      expect(find.byType(BackdropFilter), findsOneWidget);
      expect(find.byType(ClipRRect), findsOneWidget);
    });
  }
}
