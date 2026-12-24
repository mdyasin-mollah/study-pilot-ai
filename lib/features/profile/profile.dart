import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../settings/settings.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppLocalizations.of(context)!;
    final state = ref.watch(settingsProvider);
    final ctrl = ref.read(settingsProvider.notifier);
    final palette = AppTheme.palette(state.palette);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: Text(s.profile), actions: [
        Padding(padding: const EdgeInsets.only(right: 18), child: Icon(Icons.tune_rounded, color: palette.seed)),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 28), children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: palette.gradient),
            boxShadow: [BoxShadow(color: palette.seed.withValues(alpha: .22), blurRadius: 28, offset: const Offset(0, 14))],
          ),
          child: Row(children: [
            Container(width: 58, height: 58, decoration: BoxDecoration(color: Colors.white.withValues(alpha: .2), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.school_rounded, color: Colors.white, size: 30)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('StudyPilot AI', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -.5)),
              Text(s.localFirst, style: TextStyle(color: Colors.white.withValues(alpha: .85), fontSize: 13)),
            ])),
            const Icon(Icons.verified_rounded, color: Colors.white70),
          ]),
        ),
        const SizedBox(height: 26),
        _SectionTitle(title: 'Appearance', subtitle: 'Make your study space feel yours'),
        const SizedBox(height: 13),
        Card(child: Padding(padding: const EdgeInsets.all(17), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Color themes', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            itemCount: AppTheme.palettes.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 12, crossAxisSpacing: 10, childAspectRatio: 1.08),
            itemBuilder: (context, index) {
              final item = AppTheme.palettes[index];
              final selected = item.id == state.palette;
              return Semantics(label: item.name, selected: selected, button: true, child: InkWell(
                borderRadius: BorderRadius.circular(17),
                onTap: () => ctrl.setPalette(item.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(17), border: Border.all(color: selected ? item.seed : Theme.of(context).dividerColor, width: selected ? 2 : 1)),
                  child: Column(children: [
                    Expanded(child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: item.gradient)))),
                    const SizedBox(height: 5),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      if (selected) Icon(Icons.check_circle_rounded, color: item.seed, size: 12),
                      Flexible(child: Text(item.name, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700))),
                    ]),
                  ]),
                ),
              ));
            },
          ),
          const SizedBox(height: 16),
          Text('Appearance mode', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.brightness_auto_rounded), label: Text('Auto')),
              ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode_rounded), label: Text('Light')),
              ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode_rounded), label: Text('Dark')),
            ],
            selected: {state.themeMode},
            onSelectionChanged: (v) => ctrl.setTheme(v.first),
          ),
        ]))),
        const SizedBox(height: 24),
        _SectionTitle(title: s.settings, subtitle: 'Your learning preferences'),
        const SizedBox(height: 12),
        Card(child: Column(children: [
          ListTile(leading: const _IconTile(icon: Icons.translate_rounded), title: Text(s.language), trailing: DropdownButton<String>(
            value: state.language,
            underline: const SizedBox.shrink(),
            items: const [DropdownMenuItem(value: 'en', child: Text('English')), DropdownMenuItem(value: 'bn', child: Text('বাংলা'))],
            onChanged: (v) { if (v != null) ctrl.setLanguage(v); },
          )),
          const Divider(indent: 64),
          ListTile(leading: const _IconTile(icon: Icons.flag_rounded), title: Text(s.dailyGoal), trailing: DropdownButton<int>(
            value: state.goal, underline: const SizedBox.shrink(),
            items: [30, 45, 60, 90, 120].map((v) => DropdownMenuItem(value: v, child: Text('$v min'))).toList(),
            onChanged: (v) { if (v != null) ctrl.setGoal(v); },
          )),
          const Divider(indent: 64),
          ListTile(leading: const _IconTile(icon: Icons.storage_rounded), title: const Text('Data & privacy'), subtitle: const Text('Your notes stay on this device'), trailing: const Icon(Icons.chevron_right_rounded)),
        ])),
        const SizedBox(height: 24),
        Center(child: Text('StudyPilot AI · 0.2.0', style: Theme.of(context).textTheme.bodySmall)),
      ]),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 3),
    Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
  ]);
}
class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(width: 38, height: 38, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary.withValues(alpha: .1), borderRadius: BorderRadius.circular(13)), child: Icon(icon, size: 19, color: Theme.of(context).colorScheme.primary));
}
