import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/delete_task_template.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_template_by_id.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_templates.dart';
import 'package:ucigenda/modules/templates/domain/usecases/insert_task_template.dart';
import 'package:ucigenda/modules/templates/domain/usecases/update_task_template.dart';

import 'task_template_usecases_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository, TaskRepository])
void main() {
  late MockTaskTemplateRepository mockTaskTemplateRepository;
  late MockTaskRepository mockTaskRepository;

  setUp(() {
    mockTaskTemplateRepository = MockTaskTemplateRepository();
    mockTaskRepository = MockTaskRepository();
  });

  group('Task Template Use Cases', () {
    //------------------------------------------------------------------ Delete
    group('DeleteTaskTemplate', () {
      late DeleteTaskTemplate usecase;

      setUp(() {
        usecase = DeleteTaskTemplate(
          mockTaskTemplateRepository,
          mockTaskRepository,
        );
      });

      test(
        'should delete a TaskTemplate when it is not used in any work plan',
        () async {
          // Arrange
          const tId = '1';
          when(
            mockTaskRepository.hasTasksInWorkPlan(any),
          ).thenAnswer((_) async => false);
          when(
            mockTaskTemplateRepository.deleteTaskTemplate(any),
          ).thenAnswer((_) async => Future.value());

          // Act
          await usecase(tId);

          // Assert
          verify(mockTaskRepository.hasTasksInWorkPlan(tId));
          verify(mockTaskTemplateRepository.deleteTaskTemplate(tId));
          verifyNoMoreInteractions(mockTaskRepository);
          verifyNoMoreInteractions(mockTaskTemplateRepository);
        },
      );

      test(
        'should throw TemplateInUseException when deleting a template in use',
        () async {
          // Arrange
          const tId = '1';
          when(
            mockTaskRepository.hasTasksInWorkPlan(any),
          ).thenAnswer((_) async => true);

          // Act
          final call = usecase(tId);

          // Assert
          expect(() => call, throwsA(isA<TemplateInUseException>()));
          verify(mockTaskRepository.hasTasksInWorkPlan(tId));
          verifyNoMoreInteractions(mockTaskRepository);
          verifyNoMoreInteractions(mockTaskTemplateRepository);
        },
      );
    });

    //------------------------------------------------------------------ Get by ID
    group('GetTaskTemplateById', () {
      late GetTaskTemplateById usecase;

      setUp(() {
        usecase = GetTaskTemplateById(mockTaskTemplateRepository);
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
          priority: TaskPriority.doFirst,
          color: Colors.red,
          description: 'Task description',
        );
        when(
          mockTaskTemplateRepository.getTaskTemplateById(any),
        ).thenAnswer((_) async => tTaskTemplate);

        // Act
        final result = await usecase(tId);

        // Assert
        expect(result, tTaskTemplate);
        verify(mockTaskTemplateRepository.getTaskTemplateById(tId));
        verifyNoMoreInteractions(mockTaskTemplateRepository);
      });

      test('should return null when no TaskTemplate is found', () async {
        // Arrange
        const tId = '1';
        when(
          mockTaskTemplateRepository.getTaskTemplateById(any),
        ).thenAnswer((_) async => null);

        // Act
        final result = await usecase(tId);

        // Assert
        expect(result, isNull);
        verify(mockTaskTemplateRepository.getTaskTemplateById(tId));
        verifyNoMoreInteractions(mockTaskTemplateRepository);
      });
    });

    //------------------------------------------------------------------ Get All
    group('GetTaskTemplates', () {
      late GetTaskTemplates usecase;

      setUp(() {
        usecase = GetTaskTemplates(mockTaskTemplateRepository);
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
            priority: TaskPriority.doFirst,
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
            priority: TaskPriority.doFirst,
            color: Colors.blue,
            description: 'Task description 2',
          ),
        ];
        when(
          mockTaskTemplateRepository.getTaskTemplates(),
        ).thenAnswer((_) async => tTaskTemplates);

        // Act
        final result = await usecase();

        // Assert
        expect(result, tTaskTemplates);
        verify(mockTaskTemplateRepository.getTaskTemplates());
        verifyNoMoreInteractions(mockTaskTemplateRepository);
      });
    });

    //------------------------------------------------------------------ Insert
    group('InsertTaskTemplate', () {
      late InsertTaskTemplate usecase;

      setUp(() {
        usecase = InsertTaskTemplate(mockTaskTemplateRepository);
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
          priority: TaskPriority.eliminate,
          color: Colors.red,
          description: 'Task description',
        );
        when(
          mockTaskTemplateRepository.insertTaskTemplate(any),
        ).thenAnswer((_) async => Future.value());

        // Act
        await usecase(tTaskTemplate);

        // Assert
        verify(mockTaskTemplateRepository.insertTaskTemplate(tTaskTemplate));
        verifyNoMoreInteractions(mockTaskTemplateRepository);
      });
    });

    //------------------------------------------------------------------ Update
    group('UpdateTaskTemplate', () {
      late UpdateTaskTemplate usecase;

      setUp(() {
        usecase = UpdateTaskTemplate(mockTaskTemplateRepository);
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
          priority: TaskPriority.delegate,
          color: Colors.red,
          description: 'Task description',
        );
        when(
          mockTaskTemplateRepository.updateTaskTemplate(any),
        ).thenAnswer((_) async => Future.value());

        // Act
        await usecase(tTaskTemplate);

        // Assert
        verify(mockTaskTemplateRepository.updateTaskTemplate(tTaskTemplate));
        verifyNoMoreInteractions(mockTaskTemplateRepository);
      });
    });
  });
}
