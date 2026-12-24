import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_localizations.dart';
import 'theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.shell, super.key});
  final StatefulNavigationShell shell;
  @override
  Widget build(BuildContext context) {
    final s = AppLocalizations.of(context)!;
    final isGlass = Theme.of(context).extension<MoodColors>()?.isGlass ?? false;
    return Scaffold(
      // StatefulNavigationShell owns an IndexedStack of branch navigators.
      // Keep it mounted: replacing it with AnimatedSwitcher can deactivate
      // inherited dependents during route transitions on Android.
      body: shell,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: isGlass ? 24 : 0, sigmaY: isGlass ? 24 : 0),
              child: NavigationBar(
                selectedIndex: shell.currentIndex,
                onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
                destinations: [
                  NavigationDestination(icon: const Icon(Icons.space_dashboard_outlined), selectedIcon: const Icon(Icons.space_dashboard_rounded), label: s.home),
                  NavigationDestination(icon: const Icon(Icons.auto_stories_outlined), selectedIcon: const Icon(Icons.auto_stories_rounded), label: s.library),
                  NavigationDestination(icon: const Icon(Icons.style_outlined), selectedIcon: const Icon(Icons.style_rounded), label: s.practice),
                  NavigationDestination(icon: const Icon(Icons.event_note_outlined), selectedIcon: const Icon(Icons.event_note_rounded), label: s.planner),
                  NavigationDestination(icon: const Icon(Icons.person_outline_rounded), selectedIcon: const Icon(Icons.person_rounded), label: s.profile),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
