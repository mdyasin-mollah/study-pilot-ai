import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
class PracticePage extends StatelessWidget {
  const PracticePage({super.key});
  @override
  Widget build(BuildContext context) {
    final s = AppLocalizations.of(context)!;
    return Scaffold(appBar: AppBar(title: Text(s.practice)), body: Center(child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.psychology_alt_outlined, size: 52, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 16),
        Text(s.practiceRoadmap, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Chip(label: Text(s.phaseInProgress)),
      ]),
    )));
  }
}
