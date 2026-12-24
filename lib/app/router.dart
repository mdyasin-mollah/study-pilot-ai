import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/settings/settings.dart';
import '../features/onboarding/onboarding.dart';
import '../features/home/home.dart';
import '../features/library/library.dart';
import '../features/practice/practice.dart';
import '../features/planner/planner.dart';
import '../features/profile/profile.dart';
import '../features/account/account.dart';
import 'shell.dart';
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(settingsProvider, (a, b) => refresh.value++);
  final router = GoRouter(
    initialLocation: '/onboarding',
    refreshListenable: refresh,
    redirect: (context, state) {
      final done = ref.read(settingsProvider).onboarded;
      final intro = state.matchedLocation == '/onboarding';
      if (!done && !intro) return '/onboarding';
      if (done && intro) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingPage()),
      GoRoute(path: '/account', builder: (_, __) => const AccountPage()),
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (_, __) => const HomePage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/library', builder: (_, __) => const LibraryPage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/practice', builder: (_, __) => const PracticePage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/planner', builder: (_, __) => const PlannerPage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (_, __) => const ProfilePage())]),
        ],
      ),
    ],
  );
  ref.onDispose(() { router.dispose(); refresh.dispose(); });
  return router;
});
