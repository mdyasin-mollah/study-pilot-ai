import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../core/providers.dart';

class PlannerPage extends ConsumerWidget {
  const PlannerPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final db = ref.read(databaseProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Planner'), actions: [IconButton(onPressed: () => _addTask(context, ref), icon: const Icon(Icons.add_rounded))]),
      body: tasks.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Could not load your plan: $e')),
        data: (items) {
          final done = items.where((t) => t.completed).length;
          final open = items.length - done;
          return ListView(padding: const EdgeInsets.fromLTRB(20, 6, 20, 28), children: [
            Text('Plan with purpose.', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 5),
            Text('Turn your next study session into one clear, doable step.', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 19),
            const _FocusTimer(),
            const SizedBox(height: 16),
            Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF16A889), Color(0xFF8BD8B5)]), borderRadius: BorderRadius.circular(25)), child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('YOUR STUDY PLAN', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                SizedBox(height: 7),
                Text('Show up.\nKeep moving.', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, height: 1.15)),
              ])),
              Column(children: [Text('$open', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)), const Text('To do', style: TextStyle(color: Colors.white70, fontSize: 11))]),
            ])),
            const SizedBox(height: 14),
            ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: items.isEmpty ? 0 : done / items.length, minHeight: 8)),
            const SizedBox(height: 7),
            Text(done.toString() + ' of ' + items.length.toString() + ' tasks completed', style: theme.textTheme.bodySmall),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Your tasks', style: theme.textTheme.titleLarge), TextButton.icon(onPressed: () => _addTask(context, ref), icon: const Icon(Icons.add), label: const Text('Add task'))]),
            if (items.isEmpty)
              Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(22), border: Border.all(color: theme.dividerColor)), child: Column(children: [
                Icon(Icons.event_available_rounded, size: 42, color: theme.colorScheme.primary),
                const SizedBox(height: 10),
                Text('A clear plan feels lighter', style: theme.textTheme.titleMedium),
                const SizedBox(height: 5),
                const Text('Add a topic, assignment or revision task. It will stay saved on this device.', textAlign: TextAlign.center),
                const SizedBox(height: 14),
                FilledButton.icon(onPressed: () => _addTask(context, ref), icon: const Icon(Icons.add), label: const Text('Create a task')),
              ]))
            else
              ...items.map((task) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Container(
                decoration: BoxDecoration(color: theme.cardTheme.color, borderRadius: BorderRadius.circular(19), border: Border.all(color: theme.dividerColor)),
                child: ListTile(
                  leading: Checkbox(value: task.completed, onChanged: (v) => db.setTaskCompleted(task.id, v ?? false)),
                  title: Text(task.title, style: TextStyle(fontWeight: FontWeight.w700, decoration: task.completed ? TextDecoration.lineThrough : null)),
                  subtitle: Text(task.dueAt == null ? 'No due date' : 'Due ' + _dateLabel(task.dueAt!)),
                  trailing: IconButton(onPressed: () => db.deleteTask(task.id), icon: const Icon(Icons.delete_outline_rounded)),
                ),
              ))),
          ]);
        },
      ),
    );
  }
  Future<void> _addTask(BuildContext context, WidgetRef ref) async {
    final title = TextEditingController();
    DateTime? due;
    final result = await showDialog<(String, DateTime?)>(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, setState) => AlertDialog(
      title: const Text('Add study task'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: title, autofocus: true, maxLength: 180, decoration: const InputDecoration(labelText: 'What do you want to study?')),
        const SizedBox(height: 12),
        OutlinedButton.icon(onPressed: () async {
          final picked = await showDatePicker(context: ctx, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 3650)), initialDate: DateTime.now());
          if (picked != null) setState(() => due = picked);
        }, icon: const Icon(Icons.calendar_today_rounded), label: Text(due == null ? 'Add due date (optional)' : _dateLabel(due!))),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(ctx, (title.text.trim(), due)), child: const Text('Save task'))],
    )));
    title.dispose();
    if (result == null || result.$1.isEmpty) return;
    await ref.read(databaseProvider).createTask(id: const Uuid().v4(), title: result.$1, dueAt: result.$2);
  }
  static String _dateLabel(DateTime value) => value.day.toString().padLeft(2, '0') + '/' + value.month.toString().padLeft(2, '0') + '/' + value.year.toString();
}


class _FocusTimer extends StatefulWidget {
  const _FocusTimer();
  @override
  State<_FocusTimer> createState() => _FocusTimerState();
}

class _FocusTimerState extends State<_FocusTimer> {
  static const _sessionLength = 25 * 60;
  int _remaining = _sessionLength;
  Timer? _timer;
  bool get _running => _timer?.isActive ?? false;

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      setState(() {});
      return;
    }
    if (_remaining == 0) _remaining = _sessionLength;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaining <= 1) {
        timer.cancel();
        setState(() => _remaining = 0);
      } else {
        setState(() => _remaining--);
      }
    });
    setState(() {});
  }

  void _reset() {
    _timer?.cancel();
    setState(() => _remaining = _sessionLength);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_remaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remaining % 60).toString().padLeft(2, '0');
    final progress = 1 - (_remaining / _sessionLength);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(children: [
        SizedBox(
          width: 66,
          height: 66,
          child: Stack(alignment: Alignment.center, children: [
            CircularProgressIndicator(value: progress, strokeWidth: 5, backgroundColor: theme.colorScheme.primary.withValues(alpha: .12)),
            Text('$minutes:$seconds', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, fontFeatures: [FontFeature.tabularFigures()])),
          ]),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Focus session', style: theme.textTheme.titleMedium),
          Text(_remaining == 0 ? 'Session complete — nice work!' : 'A calm 25-minute focus block', style: theme.textTheme.bodySmall),
        ])),
        IconButton.filledTonal(onPressed: _toggle, icon: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded)),
        IconButton(onPressed: _reset, icon: const Icon(Icons.refresh_rounded)),
      ]),
    );
  }
}
