import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_pilot_ai/core/database.dart';
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());
  test('subject create and archive', () async {
    await db.createSubject(id: 's1', name: 'Accounting', colorValue: 0xFF5146E5);
    expect((await db.watchSubjects().first).single.name, 'Accounting');
    await db.archiveSubject('s1');
    expect(await db.watchSubjects().first, isEmpty);
  });
  test('note create and delete', () async {
    await db.createNote(id: 'n1', title: 'Assets', content: 'Assets are resources.');
    expect(await db.watchNotes().first, hasLength(1));
    await db.deleteNote('n1');
    expect(await db.watchNotes().first, isEmpty);
  });
}
