import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';
import 'package:ucigenda/modules/planning/domain/repositories/task_repository.dart';
import 'package:ucigenda/modules/planning/domain/usecases/delete_task.dart';
import 'package:ucigenda/modules/planning/domain/usecases/get_task_by_id.dart';
import 'package:ucigenda/modules/planning/domain/usecases/get_tasks.dart';
import 'package:ucigenda/modules/planning/domain/usecases/insert_task.dart';
import 'package:ucigenda/modules/planning/domain/usecases/update_task.dart';

import 'task_usecases_test.mocks.dart';

@GenerateMocks([TaskRepository])
void main() {
  late MockTaskRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskRepository();
  });

  group('Task Use Cases', () {
    final tTask = Task(
      taskId: '1',
      noteGroupId: 'note1',
      title: 'Test Task',
      date: DateTime.now(),
      color: Colors.blue,
    );

    //------------------------------------------------------------------ Get by ID
    group('GetTaskById', () {
      late GetTaskById usecase;

      setUp(() {
        usecase = GetTaskById(mockRepository);
      });

      test('should get a Task by id from the repository', () async {
        // Arrange
        when(mockRepository.getTaskById(any)).thenAnswer((_) async => tTask);

        // Act
        final result = await usecase(tTask.taskId);

        // Assert
        expect(result, tTask);
        verify(mockRepository.getTaskById(tTask.taskId));
        verifyNoMoreInteractions(mockRepository);
      });

      test('should return null when no Task is found', () async {
        // Arrange
        when(mockRepository.getTaskById(any)).thenAnswer((_) async => null);

        // Act
        final result = await usecase(tTask.taskId);

        // Assert
        expect(result, isNull);
        verify(mockRepository.getTaskById(tTask.taskId));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Get All
    group('GetTasks', () {
      late GetTasks usecase;

      setUp(() {
        usecase = GetTasks(mockRepository);
      });

      test('should get a list of Tasks from the repository', () async {
        // Arrange
        final tTasks = [tTask];
        when(mockRepository.getTasks()).thenAnswer((_) async => tTasks);

        // Act
        final result = await usecase();

        // Assert
        expect(result, tTasks);
        verify(mockRepository.getTasks());
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Insert
    group('InsertTask', () {
      late InsertTask usecase;

      setUp(() {
        usecase = InsertTask(mockRepository);
      });

      test('should insert a Task into the repository', () async {
        // Arrange
        when(
          mockRepository.insertTask(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tTask);

        // Assert
        verify(mockRepository.insertTask(tTask));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Update
    group('UpdateTask', () {
      late UpdateTask usecase;

      setUp(() {
        usecase = UpdateTask(mockRepository);
      });

      test('should update a Task in the repository', () async {
        // Arrange
        when(
          mockRepository.updateTask(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tTask);

        // Assert
        verify(mockRepository.updateTask(tTask));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Delete
    group('DeleteTask', () {
      late DeleteTask usecase;

      setUp(() {
        usecase = DeleteTask(mockRepository);
      });

      test('should delete a Task from the repository', () async {
        // Arrange
        when(
          mockRepository.deleteTask(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tTask.taskId);

        // Assert
        verify(mockRepository.deleteTask(tTask.taskId));
        verifyNoMoreInteractions(mockRepository);
      });
    });
  });
}
