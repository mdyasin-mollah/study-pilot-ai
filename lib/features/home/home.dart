import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers.dart';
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
    return Scaffold(
      appBar: AppBar(title: Text(s.appTitle), actions: [IconButton(onPressed: () => context.go('/profile'), icon: const Icon(Icons.account_circle_outlined))]),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text(greeting, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(s.welcomeSubtitle),
        const SizedBox(height: 20),
        Card(child: ListTile(
          leading: Icon(Icons.flag_outlined, color: theme.colorScheme.primary),
          title: Text(s.dailyGoal),
          subtitle: Text(settings.goal.toString() + ' min'),
          trailing: IconButton(onPressed: () => context.go('/profile'), icon: const Icon(Icons.tune)),
        )),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: _CountCard(label: s.subjects, icon: Icons.menu_book, value: subjects.maybeWhen(data: (v) => v.length.toString(), orElse: () => '—'))),
          const SizedBox(width: 12),
          Expanded(child: _CountCard(label: s.notes, icon: Icons.sticky_note_2_outlined, value: notes.maybeWhen(data: (v) => v.length.toString(), orElse: () => '—'))),
        ]),
        const SizedBox(height: 24),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(s.subjects, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          TextButton(onPressed: () => context.go('/library'), child: Text(s.library)),
        ]),
        subjects.when(
          loading: () => const LinearProgressIndicator(),
          error: (_, __) => const Text('Could not load subjects.'),
          data: (items) => items.isEmpty
            ? Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.noSubjects, style: theme.textTheme.titleMedium),
                Text(s.noSubjectsHint),
                const SizedBox(height: 10),
                FilledButton.tonalIcon(onPressed: () => context.go('/library'), icon: const Icon(Icons.add), label: Text(s.addSubject)),
              ])))
            : Column(children: items.take(4).map((x) => Card(child: ListTile(leading: const Icon(Icons.book_outlined), title: Text(x.name), onTap: () => context.go('/library')))).toList()),
        ),
        const SizedBox(height: 20),
        Text('Quick actions', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        Wrap(spacing: 8, children: [
          ActionChip(label: Text(s.addNote), avatar: const Icon(Icons.note_add_outlined), onPressed: () => context.go('/library')),
          ActionChip(label: const Text('AI Tutor'), avatar: const Icon(Icons.auto_awesome_outlined), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('AI Tutor requires secure backend setup and is not enabled yet.')))),
        ]),
      ]),
    );
  }
}
class _CountCard extends StatelessWidget {
  const _CountCard({required this.label, required this.icon, required this.value});
  final String label;
  final IconData icon;
  final String value;
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: Theme.of(context).colorScheme.primary),
      const SizedBox(height: 10),
      Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
      Text(label),
    ]),
  ));
}
