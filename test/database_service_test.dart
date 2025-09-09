import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/core/services/db/sqflite_database_repository.dart';
import 'package:uuid/uuid.dart';

void main() {
  // Initialize FFI
  sqfliteFfiInit();

  // Use FFI database factory for tests
  databaseFactory = databaseFactoryFfi;

  late DatabaseRepository databaseRepository;

  setUp(() {
    databaseRepository = SQFLiteDatabaseRepository.instance;
  });

  tearDown(() async {
    await databaseRepository.close();
  });

  test('Database can be opened', () async {
    final db = await databaseRepository.database;
    expect(db.isOpen, isTrue);
  });

  test('All tables are created', () async {
    final db = await databaseRepository.database;
    final tables = await db.rawQuery(
      'SELECT name FROM sqlite_master WHERE type="table"',
    );
    final tableNames = tables.map((table) => table['name']).toList();

    expect(tableNames, contains('Projects'));
    expect(tableNames, contains('WorkPlans'));
    expect(tableNames, contains('TaskTemplates'));
    expect(tableNames, contains('SubtaskTemplates'));
    expect(tableNames, contains('Tasks'));
    expect(tableNames, contains('Subtasks'));
    expect(tableNames, contains('Tags'));
    expect(tableNames, contains('TaskTemplateTags'));
    expect(tableNames, contains('TaskTags'));
    expect(tableNames, contains('Notes'));
    expect(tableNames, contains('Attachments'));
    expect(tableNames, contains('RecurrenceExceptions'));
  });

  group('Projects table CRUD operations', () {
    test('Insert a project', () async {
      final projectId = const Uuid().v4();
      final result = await databaseRepository.insert('Projects', {
        'projectId': projectId,
        'name': 'Test Project',
        'color': 4282649087,
      });

      expect(result, isNotNull);
    });

    test('Query projects', () async {
      final projectId = const Uuid().v4();
      await databaseRepository.insert('Projects', {
        'projectId': projectId,
        'name': 'Test Project 2',
        'color': 4282649087,
      });

      final result = await databaseRepository.query('Projects');
      expect(result, isA<List<Map<String, Object?>>>());
      expect(result.length, greaterThan(0));
    });

    test('Update a project', () async {
      final projectId = const Uuid().v4();
      await databaseRepository.insert('Projects', {
        'projectId': projectId,
        'name': 'Test Project 3',
        'color': 4282649087,
      });

      const updatedName = 'Updated Project Name';
      final result = await databaseRepository.update(
        'Projects',
        {'name': updatedName},
        where: 'projectId = ?',
        whereArgs: [projectId],
      );

      expect(result, 1);

      final updatedProject = await databaseRepository.query(
        'Projects',
        where: 'projectId = ?',
        whereArgs: [projectId],
      );

      expect(updatedProject.first['name'], updatedName);
    });

    test('Delete a project', () async {
      final projectId = const Uuid().v4();
      await databaseRepository.insert('Projects', {
        'projectId': projectId,
        'name': 'Test Project 4',
        'color': 4282649087,
      });

      final result = await databaseRepository.delete(
        'Projects',
        where: 'projectId = ?',
        whereArgs: [projectId],
      );

      expect(result, 1);

      final deletedProject = await databaseRepository.query(
        'Projects',
        where: 'projectId = ?',
        whereArgs: [projectId],
      );

      expect(deletedProject, isEmpty);
    });
  });
}
