import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/app_localizations.dart';
import '../settings/settings.dart';
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppLocalizations.of(context)!;
    final state = ref.watch(settingsProvider);
    final ctrl = ref.read(settingsProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text(s.profile)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Card(child: ListTile(leading: const CircleAvatar(child: Icon(Icons.school)), title: Text(s.appTitle), subtitle: Text(s.localFirst))),
        const SizedBox(height: 20),
        Text(s.settings, style: Theme.of(context).textTheme.titleLarge),
        Card(child: Column(children: [
          ListTile(
            leading: const Icon(Icons.language), title: Text(s.language),
            trailing: DropdownButton<String>(
              value: state.language,
              items: const [DropdownMenuItem(value: 'en', child: Text('English')), DropdownMenuItem(value: 'bn', child: Text('বাংলা'))],
              onChanged: (v) { if (v != null) ctrl.setLanguage(v); },
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.palette_outlined), title: Text(s.theme),
            trailing: DropdownButton<ThemeMode>(
              value: state.themeMode,
              items: [DropdownMenuItem(value: ThemeMode.system, child: Text(s.system)), DropdownMenuItem(value: ThemeMode.light, child: Text(s.light)), DropdownMenuItem(value: ThemeMode.dark, child: Text(s.dark))],
              onChanged: (v) { if (v != null) ctrl.setTheme(v); },
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.flag_outlined), title: Text(s.dailyGoal),
            trailing: DropdownButton<int>(
              value: state.goal,
              items: [30, 45, 60, 90, 120].map((v) => DropdownMenuItem(value: v, child: Text(v.toString() + ' min'))).toList(),
              onChanged: (v) { if (v != null) ctrl.setGoal(v); },
            ),
          ),
        ])),
        const SizedBox(height: 16),
        const Text('StudyPilot AI · 0.1.0', textAlign: TextAlign.center),
      ]),
    );
  }
}
