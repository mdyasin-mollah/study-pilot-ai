import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/firebase_services.dart';
import '../../l10n/app_localizations.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  bool creating = false, busy = false, obscure = true;

  @override
  void dispose() { email.dispose(); password.dispose(); confirm.dispose(); super.dispose(); }

  void message(String value) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));

  Future<void> run(Future<void> Function() action) async {
    if (busy) return;
    setState(() => busy = true);
    try { await action(); }
    on FirebaseAuthException catch (e) {
      if (mounted) message(e.message ?? e.code);
    } catch (e) {
      if (mounted) message(e.toString());
    } finally { if (mounted) setState(() => busy = false); }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLocalizations.of(context)!;
    if (!FirebaseServices.initialized) {
      return Scaffold(appBar: AppBar(title: Text(s.account)), body: Center(
        child: Padding(padding: const EdgeInsets.all(24), child: Text(s.firebaseUnavailable, textAlign: TextAlign.center)),
      ));
    }
    return StreamBuilder<User?>(
      stream: FirebaseServices.auth.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return Scaffold(appBar: AppBar(title: Text(s.account)), body: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary]),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.cloud_sync_rounded, color: Colors.white, size: 35),
                const SizedBox(height: 12),
                Text(s.account, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                Text(s.notSignedIn, style: const TextStyle(color: Colors.white70)),
              ]),
            ),
            const SizedBox(height: 24),
            if (user != null) ...[
              CircleAvatar(radius: 32, child: Text((user.displayName ?? user.email ?? 'S').substring(0, 1).toUpperCase())),
              const SizedBox(height: 12),
              Text(user.displayName ?? user.email ?? 'StudyPilot user', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
              Text(user.email ?? '', textAlign: TextAlign.center),
              const SizedBox(height: 20),
              FilledButton.icon(onPressed: busy ? null : () => run(FirebaseServices.signOut), icon: const Icon(Icons.logout_rounded), label: Text(s.signOut)),
            ] else ...[
              SegmentedButton<bool>(
                segments: [ButtonSegment(value: false, label: Text(s.signIn)), ButtonSegment(value: true, label: Text(s.createAccount))],
                selected: {creating}, onSelectionChanged: (v) => setState(() => creating = v.first),
              ),
              const SizedBox(height: 18),
              TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: s.email, prefixIcon: const Icon(Icons.email_outlined))),
              const SizedBox(height: 12),
              TextField(controller: password, obscureText: obscure, decoration: InputDecoration(labelText: s.password, prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(onPressed: () => setState(() => obscure = !obscure), icon: Icon(obscure ? Icons.visibility : Icons.visibility_off)))),
              if (creating) ...[
                const SizedBox(height: 12),
                TextField(controller: confirm, obscureText: true, decoration: InputDecoration(labelText: s.confirmPassword)),
              ],
              const SizedBox(height: 18),
              SizedBox(width: double.infinity, child: FilledButton(
                onPressed: busy ? null : () {
                  if (email.text.trim().isEmpty || password.text.isEmpty) { message(s.requiredField); return; }
                  if (creating && password.text != confirm.text) { message(s.passwordMismatch); return; }
                  run(() async {
                    if (creating) { await FirebaseServices.register(email.text, password.text); }
                    else { await FirebaseServices.signIn(email.text, password.text); }
                  });
                },
                child: busy ? const CircularProgressIndicator() : Text(creating ? s.createAccount : s.signIn),
              )),
              Align(alignment: Alignment.centerRight, child: TextButton(
                onPressed: busy ? null : () {
                  if (email.text.trim().isEmpty) { message(s.requiredField); return; }
                  run(() => FirebaseServices.sendPasswordReset(email.text));
                }, child: Text(s.forgotPassword),
              )),
              const SizedBox(height: 8),
              OutlinedButton.icon(onPressed: busy ? null : () => run(() async { await FirebaseServices.signInWithGoogle(); }), icon: const Icon(Icons.g_mobiledata_rounded, size: 28), label: Text(s.googleSignIn)),
            ],
            const SizedBox(height: 20),
            Text('Your study records remain available offline. Cloud account is optional.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
          ],
        ));
      },
    );
  }
}
