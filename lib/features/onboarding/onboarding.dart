import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../settings/settings.dart';

class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);
    final palette = AppTheme.palette(settings.palette);
    return Scaffold(
      body: Stack(children: [
        Positioned(top: -100, right: -80, child: Container(width: 280, height: 280, decoration: BoxDecoration(shape: BoxShape.circle, color: palette.seed.withValues(alpha: .09)))),
        Positioned(bottom: -130, left: -80, child: Container(width: 300, height: 300, decoration: BoxDecoration(shape: BoxShape.circle, color: palette.gradient.last.withValues(alpha: .12)))),
        SafeArea(child: Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(padding: const EdgeInsets.all(26), child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 76, height: 76, decoration: BoxDecoration(gradient: LinearGradient(colors: palette.gradient), borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: palette.seed.withValues(alpha: .25), blurRadius: 24, offset: const Offset(0, 10))]), child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 38)),
            const SizedBox(height: 32),
            Text(s.onboardingTitle, style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 13),
            Text(s.onboardingBody, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 30),
            Text(s.language, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            SegmentedButton<String>(segments: const [ButtonSegment(value: 'en', label: Text('English')), ButtonSegment(value: 'bn', label: Text('বাংলা'))], selected: {settings.language}, onSelectionChanged: (v) => ref.read(settingsProvider.notifier).setLanguage(v.first)),
            const SizedBox(height: 24),
            Text('Choose your vibe', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            SizedBox(height: 44, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: AppTheme.palettes.length, separatorBuilder: (_, __) => const SizedBox(width: 10), itemBuilder: (_, i) {
              final item = AppTheme.palettes[i];
              return InkWell(onTap: () => ref.read(settingsProvider.notifier).setPalette(item.id), borderRadius: BorderRadius.circular(16), child: AnimatedContainer(duration: const Duration(milliseconds: 200), width: 44, decoration: BoxDecoration(gradient: LinearGradient(colors: item.gradient), borderRadius: BorderRadius.circular(15), border: Border.all(color: settings.palette == item.id ? Theme.of(context).colorScheme.onSurface : Colors.transparent, width: 2)), child: settings.palette == item.id ? const Icon(Icons.check_rounded, color: Colors.white) : null));
            })),
            const SizedBox(height: 30),
            SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () => ref.read(settingsProvider.notifier).finishOnboarding(), icon: const Icon(Icons.arrow_forward_rounded), label: Text(s.startStudying))),
            const SizedBox(height: 15),
            Center(child: Text(s.localFirst, style: Theme.of(context).textTheme.bodySmall)),
          ])),
        ))),
      ]),
    );
  }
}
