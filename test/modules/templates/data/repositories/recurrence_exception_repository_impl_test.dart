import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:ucigenda/core/di/service_locator.dart';
import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

void main() {
  // Initialize FFI
  sqfliteFfiInit();

  // Use FFI database factory for tests
  databaseFactory = databaseFactoryFfi;

  late RecurrenceExceptionRepository repository;
  late TaskTemplateRepository taskTemplateRepository;

  setUpAll(() async {
    setupServiceLocator();
    repository = getIt<RecurrenceExceptionRepository>();
    taskTemplateRepository = getIt<TaskTemplateRepository>();

    // Insert a dummy TaskTemplate to satisfy the foreign key constraint
    final dummyTaskTemplate = TaskTemplate(
      taskTemplateId: 'dummy_task_template_id',
      noteGroupId: 'dummy_note_group_id',
      title: 'Dummy Task Template',
      date: DateTime.now(),
      isScheduled: true,
      priority: TaskPriority.delegate,
      isActive: true,
      color: Colors.red,
    );
    await taskTemplateRepository.insertTaskTemplate(dummyTaskTemplate);
  });

  tearDownAll(() async {
    await getIt.reset();
  });

  group('RecurrenceExceptionRepository', () {
    test('insertRecurrenceException and getRecurrenceExceptionById', () async {
      final recurrenceException = RecurrenceException(
        recurrenceExceptionId: 'test_id',
        taskTemplateId: 'dummy_task_template_id',
        originalDate: DateTime.now(),
        isUserGenerated: true,
      );

      await repository.insertRecurrenceException(recurrenceException);

      final result = await repository.getRecurrenceExceptionById('test_id');

      expect(result, isNotNull);
      expect(result!.recurrenceExceptionId, 'test_id');
      expect(result.taskTemplateId, 'dummy_task_template_id');
    });

    test('getRecurrenceExceptions', () async {
      final recurrenceException1 = RecurrenceException(
        recurrenceExceptionId: 'test_id_1',
        taskTemplateId: 'dummy_task_template_id',
        originalDate: DateTime.now(),
        isUserGenerated: true,
      );
      final recurrenceException2 = RecurrenceException(
        recurrenceExceptionId: 'test_id_2',
        taskTemplateId: 'dummy_task_template_id',
        originalDate: DateTime.now(),
        isUserGenerated: true,
      );

      await repository.insertRecurrenceException(recurrenceException1);
      await repository.insertRecurrenceException(recurrenceException2);

      final result = await repository.getRecurrenceExceptions();

      expect(result, isNotNull);
      expect(result.length, greaterThanOrEqualTo(2));
    });

    test('updateRecurrenceException', () async {
      final recurrenceException = RecurrenceException(
        recurrenceExceptionId: 'test_id_3',
        taskTemplateId: 'dummy_task_template_id',
        originalDate: DateTime.now(),
        isUserGenerated: true,
      );

      await repository.insertRecurrenceException(recurrenceException);

      final updatedRecurrenceException = recurrenceException.copyWith(
        isUserGenerated: false,
      );

      await repository.updateRecurrenceException(updatedRecurrenceException);

      final result = await repository.getRecurrenceExceptionById('test_id_3');

      expect(result, isNotNull);
      expect(result!.isUserGenerated, false);
    });

    test('deleteRecurrenceException', () async {
      final recurrenceException = RecurrenceException(
        recurrenceExceptionId: 'test_id_4',
        taskTemplateId: 'dummy_task_template_id',
        originalDate: DateTime.now(),
        isUserGenerated: true,
      );

      await repository.insertRecurrenceException(recurrenceException);

      await repository.deleteRecurrenceException('test_id_4');

      final result = await repository.getRecurrenceExceptionById('test_id_4');

      expect(result, isNull);
    });
  });
}
