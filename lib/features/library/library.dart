import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../core/providers.dart';
import '../../core/widgets/glass_surface.dart';
import '../../l10n/app_localizations.dart';
class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppLocalizations.of(context)!;
    final subjects = ref.watch(subjectsProvider);
    final notes = ref.watch(notesProvider);
    final db = ref.read(databaseProvider);
    return Scaffold(
      appBar: AppBar(title: Text(s.library), actions: [
        IconButton(tooltip: s.addSubject, onPressed: () => _subjectDialog(context, ref), icon: const Icon(Icons.create_new_folder_outlined)),
        IconButton(tooltip: s.addNote, onPressed: () => _noteDialog(context, ref), icon: const Icon(Icons.note_add_outlined)),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 28), children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF5577F5), Color(0xFF69C8E8)]),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(children: [
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('YOUR KNOWLEDGE SPACE', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
              SizedBox(height: 8),
              Text('Keep everything\nin one place.', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, height: 1.15)),
              SizedBox(height: 6),
              Text('Subjects, notes and ideas — saved locally.', style: TextStyle(color: Colors.white70, fontSize: 11)),
            ])),
            const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 44),
          ]),
        ),
        const SizedBox(height: 22),
        _Heading(title: s.subjects, action: TextButton.icon(onPressed: () => _subjectDialog(context, ref), icon: const Icon(Icons.add), label: Text(s.addSubject))),
        subjects.when(
          loading: () => const LinearProgressIndicator(),
          error: (_, __) => const Text('Could not load subjects.'),
          data: (items) => items.isEmpty
            ? _Empty(title: s.noSubjects, body: s.noSubjectsHint, button: s.addSubject, onTap: () => _subjectDialog(context, ref))
            : Column(children: items.map((x) => GlassSurface(padding: EdgeInsets.zero, child: ListTile(
                leading: const Icon(Icons.book_outlined), title: Text(x.name), subtitle: Text(s.savedLocally),
                trailing: PopupMenuButton<String>(
                  onSelected: (v) async {
                    if (!context.mounted) return;
                    try {
                      if (v == 'archive') {
                        await db.archiveSubject(x.id);
                      } else if (v == 'delete') {
                        await db.deleteSubject(x.id);
                      }
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(v == 'archive' ? s.archive : s.delete)),
                      );
                    } catch (error) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(error.toString())),
                      );
                    }
                  },
                  itemBuilder: (_) => [PopupMenuItem(value: 'archive', child: Text(s.archive)), PopupMenuItem(value: 'delete', child: Text(s.delete))],
                ),
              ))).toList()),
        ),
        const SizedBox(height: 22),
        _Heading(title: s.notes, action: TextButton.icon(onPressed: () => _noteDialog(context, ref), icon: const Icon(Icons.add), label: Text(s.addNote))),
        notes.when(
          loading: () => const LinearProgressIndicator(),
          error: (_, __) => const Text('Could not load notes.'),
          data: (items) => items.isEmpty
            ? _Empty(title: s.noNotes, body: s.noNotesHint, button: s.addNote, onTap: () => _noteDialog(context, ref))
            : Column(children: items.map((x) => GlassSurface(padding: EdgeInsets.zero, child: ListTile(
                leading: const Icon(Icons.description_outlined), title: Text(x.title),
                subtitle: Text(x.content, maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: IconButton(
                  onPressed: () async {
                    if (!context.mounted) return;
                    try {
                      await db.deleteNote(x.id);
                      if (!context.mounted) return;
                      ref.invalidate(notesProvider);
                    } catch (error) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(error.toString())),
                      );
                    }
                  },
                  icon: const Icon(Icons.delete_outline),
                ),
              ))).toList()),
        ),
      ]),
    );
  }
  Future<void> _subjectDialog(BuildContext context, WidgetRef ref) async {
    final s = AppLocalizations.of(context)!;
    final c = TextEditingController();
    final name = await showDialog<String>(context: context, builder: (ctx) => AlertDialog(
      title: Text(s.createSubject),
      content: TextField(controller: c, autofocus: true, maxLength: 100, decoration: InputDecoration(labelText: s.subjectName)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(s.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(s.save)),
      ],
    ));
    c.dispose();
    if (!context.mounted) return;
    if (name == null || name.trim().isEmpty) { return; }
    try {
      await ref.read(databaseProvider).createSubject(
        id: const Uuid().v4(),
        name: name,
        colorValue: 0xFF5146E5,
      );
      if (!context.mounted) return;
      ref.invalidate(subjectsProvider);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }
  Future<void> _noteDialog(BuildContext context, WidgetRef ref) async {
    final s = AppLocalizations.of(context)!;
    final title = TextEditingController();
    final body = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<(String, String)>(context: context, builder: (ctx) => AlertDialog(
      title: Text(s.addNote),
      content: SizedBox(width: 420, child: Form(key: formKey, child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextFormField(controller: title, autofocus: true, maxLength: 160, validator: (v) => (v == null || v.trim().isEmpty) ? s.requiredField : null, decoration: InputDecoration(labelText: s.noteTitle)),
        const SizedBox(height: 10),
        TextFormField(controller: body, minLines: 3, maxLines: 7, validator: (v) => (v == null || v.trim().isEmpty) ? s.requiredField : null, decoration: InputDecoration(labelText: s.noteContent)),
      ]))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(s.cancel)),
        FilledButton(onPressed: () {
          if (formKey.currentState?.validate() ?? false) {
            Navigator.pop(ctx, (title.text.trim(), body.text.trim()));
          }
        }, child: Text(s.save)),
      ],
    ));
    title.dispose();
    body.dispose();
    if (!context.mounted) return;
    if (result == null || result.$1.isEmpty || result.$2.isEmpty) { return; }
    try {
      await ref.read(databaseProvider).createNote(id: const Uuid().v4(), title: result.$1, content: result.$2);
      ref.invalidate(notesProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.noteSaved)));
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${s.noteSaveFailed}: $error')));
      }
    }
  }
}
class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.action});
  final String title;
  final Widget action;
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800))),
    action,
  ]);
}
class _Empty extends StatelessWidget {
  const _Empty({required this.title, required this.body, required this.button, required this.onTap});
  final String title, body, button;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GlassSurface(
    child: Column(children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      Text(body, textAlign: TextAlign.center),
      const SizedBox(height: 10),
      FilledButton.tonalIcon(onPressed: onTap, icon: const Icon(Icons.add), label: Text(button)),
    ]),
  );
}
