import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:rrule/rrule.dart';
import 'package:ucigenda/core/utils/uuid_generator.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/planning/domain/services/task_generation_service.dart';
import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';

import 'task_generation_service_test.mocks.dart';

@GenerateMocks([TaskRepository, RecurrenceExceptionRepository, UuidGenerator])
void main() {
  late TaskGenerationService service;
  late MockTaskRepository mockTaskRepository;
  late MockRecurrenceExceptionRepository mockRecurrenceExceptionRepository;
  late MockUuidGenerator mockUuidGenerator;

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockRecurrenceExceptionRepository = MockRecurrenceExceptionRepository();
    mockUuidGenerator = MockUuidGenerator();
    service = TaskGenerationService(
      mockTaskRepository,
      mockRecurrenceExceptionRepository,
      mockUuidGenerator,
    );
  });

  group('TaskGenerationService', () {
    final tTaskTemplate = TaskTemplate(
      taskTemplateId: 'template1',
      noteGroupId: 'noteGroup1',
      title: 'Daily Task',
      date: DateTime(2025),
      rrule: RecurrenceRule(frequency: Frequency.daily, count: 5),
      isScheduled: true,
      isActive: true,
      color: Color(Colors.green.toARGB32()),
      priority: TaskPriority.doFirst,
    );

    final tConcreteTask = Task(
      taskId: 'task1',
      taskTemplateId: 'template1',
      noteGroupId: 'noteGroup1',
      title: 'Concrete Task',
      date: DateTime(2025, 1, 2),
      color: Color(Colors.orange.toARGB32()),
    );

    final tRecurrenceException = RecurrenceException(
      recurrenceExceptionId: 'exception1',
      taskTemplateId: 'template1',
      originalDate: DateTime(2025, 1, 3),
      isUserGenerated: true,
    );

    test(
      'should generate tasks correctly with concrete tasks and exceptions',
      () async {
        // Arrange
        when(
          mockTaskRepository.getTasks(),
        ).thenAnswer((_) async => [tConcreteTask]);
        when(
          mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
        ).thenAnswer((_) async => [tRecurrenceException]);
        when(mockUuidGenerator.generateV4()).thenReturn('new_uuid');

        final startDate = DateTime(2025);
        final endDate = DateTime(2025, 1, 5);

        // Act
        final result = await service.generateTasks(
          tTaskTemplate,
          startDate,
          endDate,
        );

        // Assert
        // Expected: 4 tasks. 3 virtual (Jan 1, 4, 5) + 1 concrete (Jan 2).
        // The recurrence on Jan 3 is cancelled by the exception.
        expect(result.length, 4);

        // Check concrete task is present
        expect(
          result.any((task) => task.taskId == tConcreteTask.taskId),
          isTrue,
        );

        // Check virtual tasks are present and correctly generated
        expect(
          result.any(
            (task) => task.date == DateTime(2025) && task.taskId == 'new_uuid',
          ),
          isTrue,
        );
        expect(
          result.any(
            (task) =>
                task.date == DateTime(2025, 1, 4) && task.taskId == 'new_uuid',
          ),
          isTrue,
        );
        expect(
          result.any(
            (task) =>
                task.date == DateTime(2025, 1, 5) && task.taskId == 'new_uuid',
          ),
          isTrue,
        );

        // Check cancelled date is not present
        expect(
          result.any((task) => task.date == DateTime(2025, 1, 3)),
          isFalse,
        );

        verify(mockTaskRepository.getTasks()).called(1);
        verify(
          mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
        ).called(1);
        verify(
          mockUuidGenerator.generateV4(),
        ).called(3); // Called for each virtual task
        verifyNoMoreInteractions(mockTaskRepository);
        verifyNoMoreInteractions(mockRecurrenceExceptionRepository);
        verifyNoMoreInteractions(mockUuidGenerator);
      },
    );

    test(
      'should generate only virtual tasks if no concrete tasks or exceptions',
      () async {
        // Arrange
        when(mockTaskRepository.getTasks()).thenAnswer((_) async => []);
        when(
          mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
        ).thenAnswer((_) async => []);
        when(mockUuidGenerator.generateV4()).thenReturn('new_uuid');

        final startDate = DateTime(2025);
        final endDate = DateTime(2025, 1, 5);

        // Act
        final result = await service.generateTasks(
          tTaskTemplate,
          startDate,
          endDate,
        );

        // Assert
        expect(result.length, 5);
        expect(result.every((task) => task.taskId == 'new_uuid'), isTrue);
        verify(mockTaskRepository.getTasks()).called(1);
        verify(
          mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
        ).called(1);
        verify(mockUuidGenerator.generateV4()).called(5);
        verifyNoMoreInteractions(mockTaskRepository);
        verifyNoMoreInteractions(mockRecurrenceExceptionRepository);
        verifyNoMoreInteractions(mockUuidGenerator);
      },
    );

    test(
      'should return empty list if no rrule and no concrete tasks',
      () async {
        // Arrange
        final tTaskTemplateNoRrule = TaskTemplate(
          taskTemplateId: 'template2',
          noteGroupId: 'noteGroup2',
          title: 'One-time Task',
          date: DateTime(2025),
          isScheduled: true,
          isActive: true,
          priority: TaskPriority.schedule,
          color: Color(Colors.purple.toARGB32()),
        );
        when(mockTaskRepository.getTasks()).thenAnswer((_) async => []);
        when(
          mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
        ).thenAnswer((_) async => []);

        final startDate = DateTime(2025);
        final endDate = DateTime(2025, 1, 5);

        // Act
        final result = await service.generateTasks(
          tTaskTemplateNoRrule,
          startDate,
          endDate,
        );

        // Assert
        expect(result, isEmpty);
        verify(mockTaskRepository.getTasks()).called(1);
        verify(
          mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
        ).called(1);
        verifyNoMoreInteractions(mockTaskRepository);
        verifyNoMoreInteractions(mockRecurrenceExceptionRepository);
        verifyNoMoreInteractions(mockUuidGenerator);
      },
    );

    test('should handle date range correctly', () async {
      // Arrange
      when(mockTaskRepository.getTasks()).thenAnswer((_) async => []);
      when(
        mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
      ).thenAnswer((_) async => []);
      when(mockUuidGenerator.generateV4()).thenReturn('new_uuid');

      final startDate = DateTime(2025, 1, 2);
      final endDate = DateTime(2025, 1, 4);

      // Act
      final result = await service.generateTasks(
        tTaskTemplate,
        startDate,
        endDate,
      );

      // Assert
      expect(result.length, 3); // Occurrences for Jan 2, 3, 4
      expect(result.any((task) => task.date == DateTime(2025)), isFalse);
      expect(result.any((task) => task.date == DateTime(2025, 1, 2)), isTrue);
      expect(result.any((task) => task.date == DateTime(2025, 1, 3)), isTrue);
      expect(result.any((task) => task.date == DateTime(2025, 1, 4)), isTrue);
      expect(result.any((task) => task.date == DateTime(2025, 1, 5)), isFalse);
    });

    test('should prioritize concrete tasks over virtual and exceptions', () async {
      // Arrange
      final tConcreteTask2 = Task(
        taskId: 'task2',
        taskTemplateId: 'template1',
        noteGroupId: 'noteGroup1',
        title: 'Concrete Task 2',
        date: DateTime(2025, 1, 3),
        color: Color(Colors.yellow.toARGB32()),
      );
      when(
        mockTaskRepository.getTasks(),
      ).thenAnswer((_) async => [tConcreteTask, tConcreteTask2]);
      when(
        mockRecurrenceExceptionRepository.getRecurrenceExceptions(),
      ).thenAnswer((_) async => [tRecurrenceException]);
      when(mockUuidGenerator.generateV4()).thenReturn('new_uuid');

      final startDate = DateTime(2025);
      final endDate = DateTime(2025, 1, 5);

      // Act
      final result = await service.generateTasks(
        tTaskTemplate,
        startDate,
        endDate,
      );

      // Assert
      // Expected: 5 tasks. 3 virtual (Jan 1, 4, 5) + 2 concrete (Jan 2, 3).
      // The concrete task on Jan 3 overrides the recurrence exception for that same date.
      expect(result.length, 5);

      // Check concrete tasks are present
      expect(result.any((task) => task.taskId == tConcreteTask.taskId), isTrue);
      expect(
        result.any((task) => task.taskId == tConcreteTask2.taskId),
        isTrue,
      );

      // Check virtual tasks are present
      expect(
        result.any(
          (task) => task.date == DateTime(2025) && task.taskId == 'new_uuid',
        ),
        isTrue,
      );
      expect(
        result.any(
          (task) =>
              task.date == DateTime(2025, 1, 4) && task.taskId == 'new_uuid',
        ),
        isTrue,
      );
      expect(
        result.any(
          (task) =>
              task.date == DateTime(2025, 1, 5) && task.taskId == 'new_uuid',
        ),
        isTrue,
      );

      // Check cancelled date is not present unless overridden by concrete task
      expect(
        result.any(
          (task) =>
              task.date == DateTime(2025, 1, 3) &&
              task.taskId == tConcreteTask2.taskId,
        ),
        isTrue,
      );
    });
  });
}
