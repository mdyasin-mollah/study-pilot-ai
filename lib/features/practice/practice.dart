import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../core/providers.dart';
import '../../core/widgets/glass_surface.dart';

class PracticePage extends ConsumerWidget {
  const PracticePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cards = ref.watch(flashcardsProvider);
    final db = ref.read(databaseProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Practice'), actions: [IconButton(onPressed: () => _addCard(context, ref), icon: const Icon(Icons.add_rounded))]),
      body: cards.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Could not load cards: $e')),
        data: (items) {
          final mastered = items.where((c) => c.mastered).length;
          final due = items.length - mastered;
          return ListView(padding: const EdgeInsets.fromLTRB(20, 6, 20, 28), children: [
            Text('Make it stick.', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 5),
            Text('Build a small deck and review it whenever you have a moment.', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 19),
            Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF8067F5), Color(0xFFE47BC4)]), borderRadius: BorderRadius.circular(25)), child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('YOUR REVISION DECK', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                SizedBox(height: 7),
                Text('Little steps.\nLasting recall.', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.15)),
              ])),
              Column(children: [Text('$due', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)), const Text('To review', style: TextStyle(color: Colors.white70, fontSize: 11))]),
            ])),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(child: _Stat(value: items.length.toString(), label: 'Total cards', icon: Icons.style_rounded)),
              const SizedBox(width: 10),
              Expanded(child: _Stat(value: '$mastered', label: 'Mastered', icon: Icons.check_circle_rounded)),
            ]),
            const SizedBox(height: 25),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Your flashcards', style: theme.textTheme.titleLarge), TextButton.icon(onPressed: () => _addCard(context, ref), icon: const Icon(Icons.add), label: const Text('Add'))]),
            if (items.isEmpty)
              Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(22), border: Border.all(color: theme.dividerColor)), child: Column(children: [
                Icon(Icons.style_rounded, size: 42, color: theme.colorScheme.primary),
                const SizedBox(height: 10),
                Text('Your deck starts here', style: theme.textTheme.titleMedium),
                const SizedBox(height: 5),
                const Text('Add a question on the front and its answer on the back. Cards are saved on this device.', textAlign: TextAlign.center),
                const SizedBox(height: 14),
                FilledButton.icon(onPressed: () => _addCard(context, ref), icon: const Icon(Icons.add), label: const Text('Create first card')),
              ]))
            else
              ...items.map((card) => Padding(padding: const EdgeInsets.only(bottom: 11), child: _CardTile(front: card.front, back: card.back, mastered: card.mastered, onMastered: (v) => db.setFlashcardMastered(card.id, v), onDelete: () => db.deleteFlashcard(card.id)))),
          ]);
        },
      ),
    );
  }

  Future<void> _addCard(BuildContext context, WidgetRef ref) async {
    final front = TextEditingController();
    final back = TextEditingController();
    final result = await showDialog<(String, String)>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('New flashcard'),
      content: SizedBox(width: 420, child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: front, autofocus: true, maxLength: 240, decoration: const InputDecoration(labelText: 'Front · question or term')),
        const SizedBox(height: 10),
        TextField(controller: back, minLines: 2, maxLines: 5, maxLength: 1000, decoration: const InputDecoration(labelText: 'Back · answer or explanation')),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(ctx, (front.text.trim(), back.text.trim())), child: const Text('Save card'))],
    ));
    front.dispose(); back.dispose();
    if (result == null || result.$1.isEmpty || result.$2.isEmpty) return;
    await ref.read(databaseProvider).createFlashcard(id: const Uuid().v4(), front: result.$1, back: result.$2);
  }
}
class _CardTile extends StatefulWidget {
  const _CardTile({required this.front, required this.back, required this.mastered, required this.onMastered, required this.onDelete});
  final String front, back; final bool mastered; final ValueChanged<bool> onMastered; final VoidCallback onDelete;
  @override
  State<_CardTile> createState() => _CardTileState();
}
class _CardTileState extends State<_CardTile> {
  bool back = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassSurface(
      padding: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => setState(() => back = !back),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text(back ? 'ANSWER' : 'QUESTION', style: TextStyle(color: theme.colorScheme.primary, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
              const Spacer(),
              if (widget.mastered) const Icon(Icons.check_circle_rounded, color: Color(0xFF25A985)),
              PopupMenuButton<String>(onSelected: (_) => widget.onDelete(), itemBuilder: (_) => const [PopupMenuItem(value: 'delete', child: Text('Delete card'))]),
            ]),
            const SizedBox(height: 12),
            AnimatedSwitcher(duration: const Duration(milliseconds: 220), child: Text(back ? widget.back : widget.front, key: ValueKey(back), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
            const SizedBox(height: 8),
            Row(children: [
              Text('Tap to flip', style: theme.textTheme.bodySmall),
              const Spacer(),
              TextButton(onPressed: () => widget.onMastered(!widget.mastered), child: Text(widget.mastered ? 'Review again' : 'I know this')),
            ]),
          ]),
        ),
      ),
    );
  }
}
class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, required this.icon});
  final String value, label; final IconData icon;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(20), border: Border.all(color: Theme.of(context).dividerColor)), child: Row(children: [Icon(icon, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: Theme.of(context).textTheme.titleLarge), Text(label, style: Theme.of(context).textTheme.bodySmall)])]));
}
