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
@DriftDatabase(tables: [Subjects, StudyNotes])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'study_pilot_local'));
  @override
  int get schemaVersion => 1;
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    beforeOpen: (details) async => customStatement('PRAGMA foreign_keys = ON'),
  );
  Stream<List<Subject>> watchSubjects() => (select(subjects)..where((r) => r.archived.equals(false))..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).watch();
  Stream<List<StudyNote>> watchNotes() => (select(studyNotes)..orderBy([(r) => OrderingTerm.desc(r.updatedAt)])).watch();
  Future<void> createSubject({required String id, required String name, required int colorValue}) =>
    into(subjects).insert(SubjectsCompanion.insert(id: id, name: name.trim(), colorValue: Value(colorValue)));
  Future<void> archiveSubject(String id) => (update(subjects)..where((r) => r.id.equals(id))).write(const SubjectsCompanion(archived: Value(true)));
  Future<void> deleteSubject(String id) => (delete(subjects)..where((r) => r.id.equals(id))).go();
  Future<void> createNote({required String id, required String title, required String content}) =>
    into(studyNotes).insert(StudyNotesCompanion.insert(id: id, title: title.trim(), content: content.trim()));
  Future<void> deleteNote(String id) => (delete(studyNotes)..where((r) => r.id.equals(id))).go();
}
