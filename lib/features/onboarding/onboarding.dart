import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/app_localizations.dart';
import '../settings/settings.dart';
class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);
    final color = Theme.of(context).colorScheme.primary;
    return Scaffold(
      body: SafeArea(child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 64, height: 64, decoration: BoxDecoration(color: color.withValues(alpha: .12), borderRadius: BorderRadius.circular(20)), child: Icon(Icons.auto_stories_rounded, size: 34, color: color)),
              const SizedBox(height: 30),
              Text(s.onboardingTitle, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              Text(s.onboardingBody, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 28),
              Text(s.language),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [ButtonSegment(value: 'en', label: Text('English')), ButtonSegment(value: 'bn', label: Text('বাংলা'))],
                selected: {settings.language},
                onSelectionChanged: (v) => ref.read(settingsProvider.notifier).setLanguage(v.first),
              ),
              const SizedBox(height: 28),
              SizedBox(width: double.infinity, child: FilledButton(onPressed: () => ref.read(settingsProvider.notifier).finishOnboarding(), child: Text(s.startStudying))),
              const SizedBox(height: 14),
              Text(s.localFirst, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ))),
    );
  }
}
