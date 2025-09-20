import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:ucigenda/core/di/service_locator.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

void main() {
  // Initialize FFI
  sqfliteFfiInit();

  // Use FFI database factory for tests
  databaseFactory = databaseFactoryFfi;

  late TaskTemplateRepository repository;
  late Database db;

  final testProject = {
    'projectId': 'dummy_project_id',
    'name': 'Dummy Project',
  };
  final testTaskTemplate = TaskTemplate(
    taskTemplateId: 'test_id',
    projectId: 'dummy_project_id',
    noteGroupId: 'note_group_id',
    title: 'Test Task Template',
    date: DateTime.now(),
    priority: TaskPriority.delegate,
    isScheduled: true,
    isActive: true,
    color: Color(Colors.red.toARGB32()),
  );

  setUp(() async {
    setupServiceLocator();
    repository = getIt<TaskTemplateRepository>();
    final dbRepo = getIt<DatabaseRepository>();
    db = await dbRepo.database;
    await db.insert(
      'Projects',
      testProject,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  });

  tearDown(() async {
    await db.delete('Projects');
    await db.delete('TaskTemplates');
    await getIt.reset();
  });

  group('TaskTemplateRepository', () {
    test('insertTaskTemplate and getTaskTemplateById', () async {
      await repository.insertTaskTemplate(testTaskTemplate);

      final result = await repository.getTaskTemplateById(
        testTaskTemplate.taskTemplateId,
      );

      expect(result, isNotNull);
      expect(result!.taskTemplateId, testTaskTemplate.taskTemplateId);
      expect(result.title, testTaskTemplate.title);
    });

    test('getTaskTemplates', () async {
      final taskTemplate2 = testTaskTemplate.copyWith(
        taskTemplateId: 'test_id_2',
      );

      await repository.insertTaskTemplate(testTaskTemplate);
      await repository.insertTaskTemplate(taskTemplate2);

      final result = await repository.getTaskTemplates();

      expect(result, isNotNull);
      expect(result.length, 2);
    });

    test('updateTaskTemplate', () async {
      await repository.insertTaskTemplate(testTaskTemplate);

      final updatedTaskTemplate = testTaskTemplate.copyWith(
        title: 'Updated Title',
      );

      await repository.updateTaskTemplate(updatedTaskTemplate);

      final result = await repository.getTaskTemplateById(
        testTaskTemplate.taskTemplateId,
      );

      expect(result, isNotNull);
      expect(result!.title, 'Updated Title');
    });

    test('deleteTaskTemplate', () async {
      await repository.insertTaskTemplate(testTaskTemplate);

      await repository.deleteTaskTemplate(testTaskTemplate.taskTemplateId);

      final result = await repository.getTaskTemplateById(
        testTaskTemplate.taskTemplateId,
      );

      expect(result, isNull);
    });
  });
}
