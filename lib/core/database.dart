import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

class Subjects extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  IntColumn get colorValue => integer().withDefault(const Constant(0xFF5146E5))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  @override
  Set<Column<Object>> get primaryKey => {id};
}

class StudyNotes extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withLength(min: 1, max: 160)();
  TextColumn get content => text()();
  TextColumn get subjectId => text().nullable().references(Subjects, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Flashcards extends Table {
  TextColumn get id => text()();
  TextColumn get front => text().withLength(min: 1, max: 240)();
  TextColumn get back => text().withLength(min: 1, max: 1000)();
  BoolColumn get mastered => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  @override
  Set<Column<Object>> get primaryKey => {id};
}

class StudyTasks extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withLength(min: 1, max: 180)();
  DateTimeColumn get dueAt => dateTime().nullable()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Subjects, StudyNotes, Flashcards, StudyTasks])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'study_pilot_local'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(flashcards);
        await m.createTable(studyTasks);
      }
    },
    beforeOpen: (details) async => customStatement('PRAGMA foreign_keys = ON'),
  );

  Stream<List<Subject>> watchSubjects() => (select(subjects)..where((r) => r.archived.equals(false))..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).watch();
  Stream<List<StudyNote>> watchNotes() => (select(studyNotes)..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).watch();
  Stream<List<Flashcard>> watchFlashcards() => (select(flashcards)..orderBy([(r) => OrderingTerm.desc(r.createdAt)])).watch();
  Stream<List<StudyTask>> watchTasks() => (select(studyTasks)..orderBy([(r) => OrderingTerm.asc(r.dueAt)])).watch();

  Future<void> createSubject({required String id, required String name, required int colorValue}) =>
    into(subjects).insert(SubjectsCompanion.insert(id: id, name: name.trim(), colorValue: Value(colorValue)));
  Future<void> archiveSubject(String id) => (update(subjects)..where((r) => r.id.equals(id))).write(const SubjectsCompanion(archived: Value(true)));
  Future<void> deleteSubject(String id) => (delete(subjects)..where((r) => r.id.equals(id))).go();
  Future<void> createNote({required String id, required String title, required String content}) =>
    into(studyNotes).insert(StudyNotesCompanion.insert(id: id, title: title.trim(), content: content.trim()));
  Future<void> deleteNote(String id) => (delete(studyNotes)..where((r) => r.id.equals(id))).go();

  Future<void> createFlashcard({required String id, required String front, required String back}) =>
    into(flashcards).insert(FlashcardsCompanion.insert(id: id, front: front.trim(), back: back.trim()));
  Future<void> setFlashcardMastered(String id, bool value) =>
    (update(flashcards)..where((r) => r.id.equals(id))).write(FlashcardsCompanion(mastered: Value(value)));
  Future<void> deleteFlashcard(String id) => (delete(flashcards)..where((r) => r.id.equals(id))).go();

  Future<void> createTask({required String id, required String title, DateTime? dueAt}) =>
    into(studyTasks).insert(StudyTasksCompanion.insert(id: id, title: title.trim(), dueAt: Value(dueAt)));
  Future<void> setTaskCompleted(String id, bool value) =>
    (update(studyTasks)..where((r) => r.id.equals(id))).write(StudyTasksCompanion(completed: Value(value)));
  Future<void> deleteTask(String id) => (delete(studyTasks)..where((r) => r.id.equals(id))).go();
}
