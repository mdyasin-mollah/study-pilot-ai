import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers.dart';
import '../../core/widgets/glass_surface.dart';
import '../../l10n/app_localizations.dart';
import '../settings/settings.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);
    final subjects = ref.watch(subjectsProvider);
    final notes = ref.watch(notesProvider);
    final hour = DateTime.now().hour;
    final greeting = settings.language == 'bn'
      ? (hour < 12 ? 'শুভ সকাল' : hour < 17 ? 'শুভ অপরাহ্ণ' : 'শুভ সন্ধ্যা')
      : (hour < 12 ? 'Good morning' : hour < 17 ? 'Good afternoon' : 'Good evening');
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final gradient = [theme.colorScheme.primary, theme.colorScheme.secondary];
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          Container(width: 34, height: 34, decoration: BoxDecoration(gradient: LinearGradient(colors: gradient), borderRadius: BorderRadius.circular(11)), child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 19)),
          const SizedBox(width: 10),
          Text(s.appTitle),
        ]),
        actions: [IconButton(onPressed: () => context.go('/profile'), icon: const Icon(Icons.account_circle_outlined))],
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 6, 20, 28), children: [
        Text(greeting, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: accent)),
        const SizedBox(height: 5),
        Text(settings.language == 'bn' ? 'আজ কী শিখবে?' : 'Ready for a little progress?', style: theme.textTheme.headlineMedium),
        const SizedBox(height: 19),
        _HeroGoal(goal: settings.goal, seed: accent, gradient: gradient, onTap: () => context.go('/profile')),
        const SizedBox(height: 22),
        Row(children: [
          Expanded(child: _MetricCard(label: s.subjects, icon: Icons.auto_stories_rounded, value: subjects.maybeWhen(data: (v) => v.length.toString(), orElse: () => '—'), tint: theme.colorScheme.primary)),
          const SizedBox(width: 12),
          Expanded(child: _MetricCard(label: s.notes, icon: Icons.sticky_note_2_rounded, value: notes.maybeWhen(data: (v) => v.length.toString(), orElse: () => '—'), tint: theme.colorScheme.secondary)),
        ]),
        const SizedBox(height: 25),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(settings.language == 'bn' ? 'তোমার লাইব্রেরি' : 'Your library', style: theme.textTheme.titleLarge),
          TextButton(onPressed: () => context.go('/library'), child: Text(s.library)),
        ]),
        subjects.when(
          loading: () => const LinearProgressIndicator(),
          error: (_, __) => Text(settings.language == 'bn' ? 'বিষয় লোড করা যায়নি' : 'Could not load subjects.'),
          data: (items) => items.isEmpty
            ? _EmptyLibrary(onTap: () => context.go('/library'), title: s.noSubjects, subtitle: s.noSubjectsHint, button: s.addSubject)
            : SizedBox(height: 126, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: items.length.clamp(0, 8), separatorBuilder: (_, __) => const SizedBox(width: 12), itemBuilder: (context, i) {
                final item = items[i];
                final colors = [const Color(0xFF7189F8), const Color(0xFF35B99B), const Color(0xFFFFA45C), const Color(0xFFE47BC4)];
                final color = colors[i % colors.length];
                return Container(width: 178, padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: color.withValues(alpha: .11), borderRadius: BorderRadius.circular(22), border: Border.all(color: color.withValues(alpha: .18))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.menu_book_rounded, color: color),
                  const Spacer(),
                  Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  Text(s.savedLocally, style: theme.textTheme.bodySmall),
                ]));
              })),
        ),
        const SizedBox(height: 25),
        Text(settings.language == 'bn' ? 'দ্রুত শুরু করো' : 'Quick start', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _QuickAction(icon: Icons.add_rounded, title: s.addNote, color: const Color(0xFF35B99B), onTap: () => context.go('/library'))),
          const SizedBox(width: 10),
          Expanded(child: _QuickAction(icon: Icons.style_rounded, title: s.practice, color: const Color(0xFFE47BC4), onTap: () => context.go('/practice'))),
          const SizedBox(width: 10),
          Expanded(child: _QuickAction(icon: Icons.event_available_rounded, title: s.planner, color: const Color(0xFFFFA45C), onTap: () => context.go('/planner'))),
        ]),
      ]),
    );
  }
}

class _HeroGoal extends StatelessWidget {
  const _HeroGoal({required this.goal, required this.seed, required this.gradient, required this.onTap});
  final int goal;
  final Color seed;
  final List<Color> gradient;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(28),
    child: Container(
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: gradient), boxShadow: [BoxShadow(color: seed.withValues(alpha: .22), blurRadius: 24, offset: const Offset(0, 12))]),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('YOUR DAILY INTENTION', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          Text('$goal min', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: -1)),
          const Text('A little every day adds up.', style: TextStyle(color: Colors.white, fontSize: 12)),
          const SizedBox(height: 14),
          Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8), decoration: BoxDecoration(color: Colors.white.withValues(alpha: .2), borderRadius: BorderRadius.circular(12)), child: const Text('Adjust goal  →', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11))),
        ])),
        const SizedBox(width: 12),
        Container(width: 92, height: 92, decoration: BoxDecoration(color: Colors.white.withValues(alpha: .16), shape: BoxShape.circle, border: Border.all(color: Colors.white38, width: 1.5)), child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 42)),
      ]),
    ),
  );
}
class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.icon, required this.value, required this.tint});
  final String label, value;
  final IconData icon;
  final Color tint;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(23), border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: .7))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Container(width: 37, height: 37, decoration: BoxDecoration(color: tint.withValues(alpha: .13), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: tint, size: 19)),
    const SizedBox(height: 13),
    Text(value, style: Theme.of(context).textTheme.headlineMedium),
    Text(label, style: Theme.of(context).textTheme.bodySmall),
  ]));
}
class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.title, required this.color, required this.onTap});
  final IconData icon; final String title; final Color color; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20), child: Container(padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8), decoration: BoxDecoration(color: color.withValues(alpha: .1), borderRadius: BorderRadius.circular(20)), child: Column(children: [Icon(icon, color: color, size: 23), const SizedBox(height: 7), Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))])));
}
class _EmptyLibrary extends StatelessWidget {
  const _EmptyLibrary({required this.onTap, required this.title, required this.subtitle, required this.button});
  final VoidCallback onTap; final String title, subtitle, button;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(22), border: Border.all(color: Theme.of(context).dividerColor)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: Theme.of(context).textTheme.titleMedium), const SizedBox(height: 4), Text(subtitle), const SizedBox(height: 10), FilledButton.tonalIcon(onPressed: onTap, icon: const Icon(Icons.add), label: Text(button))]));
}
