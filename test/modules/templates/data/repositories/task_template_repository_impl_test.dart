import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:ucigenda/core/di/service_locator.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

void main() {
  // Initialize FFI
  sqfliteFfiInit();

  // Use FFI database factory for tests
  databaseFactory = databaseFactoryFfi;

  late TaskTemplateRepository repository;

  setUpAll(() async {
    setupServiceLocator();
    repository = getIt<TaskTemplateRepository>();
  });

  tearDownAll(() async {
    await getIt.reset();
  });

  group('TaskTemplateRepository', () {
    test('insertTaskTemplate and getTaskTemplateById', () async {
      final taskTemplate = TaskTemplate(
        taskTemplateId: 'test_id',
        projectId: 'dummy_project_id',
        noteGroupId: 'note_group_id',
        title: 'Test Task Template',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );

      await repository.insertTaskTemplate(taskTemplate);

      final result = await repository.getTaskTemplateById('test_id');

      expect(result, isNotNull);
      expect(result!.taskTemplateId, 'test_id');
      expect(result.title, 'Test Task Template');
    });

    test('getTaskTemplates', () async {
      final taskTemplate1 = TaskTemplate(
        taskTemplateId: 'test_id_1',
        projectId: 'dummy_project_id',
        noteGroupId: 'note_group_id_1',
        title: 'Test Task Template 1',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );
      final taskTemplate2 = TaskTemplate(
        taskTemplateId: 'test_id_2',
        projectId: 'dummy_project_id',
        noteGroupId: 'note_group_id_2',
        title: 'Test Task Template 2',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );

      await repository.insertTaskTemplate(taskTemplate1);
      await repository.insertTaskTemplate(taskTemplate2);

      final result = await repository.getTaskTemplates();

      expect(result, isNotNull);
      expect(result.length, greaterThanOrEqualTo(2));
    });

    test('updateTaskTemplate', () async {
      final taskTemplate = TaskTemplate(
        taskTemplateId: 'test_id_4',
        projectId: 'dummy_project_id',
        noteGroupId: 'note_group_id_4',
        title: 'Test Task Template 4',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );

      await repository.insertTaskTemplate(taskTemplate);

      final updatedTaskTemplate = taskTemplate.copyWith(title: 'Updated Title');

      await repository.updateTaskTemplate(updatedTaskTemplate);

      final result = await repository.getTaskTemplateById('test_id_4');

      expect(result, isNotNull);
      expect(result!.title, 'Updated Title');
    });

    test('deleteTaskTemplate', () async {
      final taskTemplate = TaskTemplate(
        taskTemplateId: 'test_id_3',
        projectId: 'dummy_project_id',
        noteGroupId: 'note_group_id_3',
        title: 'Test Task Template 3',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );

      await repository.insertTaskTemplate(taskTemplate);

      await repository.deleteTaskTemplate('test_id_3');

      final result = await repository.getTaskTemplateById('test_id_3');

      expect(result, isNull);
    });
  });
}
