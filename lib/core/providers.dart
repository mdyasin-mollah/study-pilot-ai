import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
final subjectsProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchSubjects());
final notesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchNotes());
final flashcardsProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchFlashcards());
final tasksProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchTasks());
