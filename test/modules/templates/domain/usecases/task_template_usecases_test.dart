import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/delete_task_template.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_template_by_id.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_templates.dart';
import 'package:ucigenda/modules/templates/domain/usecases/insert_task_template.dart';
import 'package:ucigenda/modules/templates/domain/usecases/update_task_template.dart';

import 'task_template_usecases_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository])
void main() {
  late MockTaskTemplateRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskTemplateRepository();
  });

  group('Task Template Use Cases', () {
    //------------------------------------------------------------------ Delete
    group('DeleteTaskTemplate', () {
      late DeleteTaskTemplate usecase;

      setUp(() {
        usecase = DeleteTaskTemplate(mockRepository);
      });

      test('should delete a TaskTemplate from the repository', () async {
        // Arrange
        const tId = '1';
        when(
          mockRepository.deleteTaskTemplate(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tId);

        // Assert
        verify(mockRepository.deleteTaskTemplate(tId));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Get by ID
    group('GetTaskTemplateById', () {
      late GetTaskTemplateById usecase;

      setUp(() {
        usecase = GetTaskTemplateById(mockRepository);
      });

      test('should get a TaskTemplate by id from the repository', () async {
        // Arrange
        const tId = '1';
        final tTaskTemplate = TaskTemplate(
          taskTemplateId: tId,
          noteGroupId: 'note1',
          title: 'Task 1',
          date: DateTime.now(),
          isActive: true,
          isScheduled: true,
          color: Colors.red,
          description: 'Task description',
        );
        when(
          mockRepository.getTaskTemplateById(any),
        ).thenAnswer((_) async => tTaskTemplate);

        // Act
        final result = await usecase(tId);

        // Assert
        expect(result, tTaskTemplate);
        verify(mockRepository.getTaskTemplateById(tId));
        verifyNoMoreInteractions(mockRepository);
      });

      test('should return null when no TaskTemplate is found', () async {
        // Arrange
        const tId = '1';
        when(
          mockRepository.getTaskTemplateById(any),
        ).thenAnswer((_) async => null);

        // Act
        final result = await usecase(tId);

        // Assert
        expect(result, isNull);
        verify(mockRepository.getTaskTemplateById(tId));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Get All
    group('GetTaskTemplates', () {
      late GetTaskTemplates usecase;

      setUp(() {
        usecase = GetTaskTemplates(mockRepository);
      });

      test('should get a list of TaskTemplates from the repository', () async {
        // Arrange
        final tTaskTemplates = [
          TaskTemplate(
            taskTemplateId: '1',
            noteGroupId: 'note1',
            title: 'Task 1',
            date: DateTime.now(),
            isActive: true,
            isScheduled: true,
            color: Colors.red,
            description: 'Task description',
          ),
          TaskTemplate(
            taskTemplateId: '2',
            noteGroupId: 'note2',
            title: 'Task 2',
            date: DateTime.now(),
            isActive: true,
            isScheduled: true,
            color: Colors.blue,
            description: 'Task description 2',
          ),
        ];
        when(
          mockRepository.getTaskTemplates(),
        ).thenAnswer((_) async => tTaskTemplates);

        // Act
        final result = await usecase();

        // Assert
        expect(result, tTaskTemplates);
        verify(mockRepository.getTaskTemplates());
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Insert
    group('InsertTaskTemplate', () {
      late InsertTaskTemplate usecase;

      setUp(() {
        usecase = InsertTaskTemplate(mockRepository);
      });

      test('should insert a TaskTemplate into the repository', () async {
        // Arrange
        final tTaskTemplate = TaskTemplate(
          taskTemplateId: '1',
          noteGroupId: 'note1',
          title: 'Task 1',
          date: DateTime.now(),
          isActive: true,
          isScheduled: true,
          color: Colors.red,
          description: 'Task description',
        );
        when(
          mockRepository.insertTaskTemplate(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tTaskTemplate);

        // Assert
        verify(mockRepository.insertTaskTemplate(tTaskTemplate));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Update
    group('UpdateTaskTemplate', () {
      late UpdateTaskTemplate usecase;

      setUp(() {
        usecase = UpdateTaskTemplate(mockRepository);
      });

      test('should update a TaskTemplate in the repository', () async {
        // Arrange
        final tTaskTemplate = TaskTemplate(
          taskTemplateId: '1',
          noteGroupId: 'note1',
          title: 'Task 1',
          date: DateTime.now(),
          isActive: true,
          isScheduled: true,
          color: Colors.red,
          description: 'Task description',
        );
        when(
          mockRepository.updateTaskTemplate(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tTaskTemplate);

        // Assert
        verify(mockRepository.updateTaskTemplate(tTaskTemplate));
        verifyNoMoreInteractions(mockRepository);
      });
    });
  });
}
