import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/core/services/db/database_repository.dart';
import 'package:ucigenda/modules/planning/data/datasources/task_local_datasource.dart';
import 'package:ucigenda/modules/planning/data/repositories/task_repository_impl.dart';
import 'package:ucigenda/modules/planning/domain/entities/task.dart';

import 'task_repository_impl_test.mocks.dart';

@GenerateMocks([DatabaseRepository])
void main() {
  late TaskRepositoryImpl repository;
  late TaskLocalDataSource localDataSource;
  late MockDatabaseRepository mockDatabaseRepository;

  setUp(() {
    mockDatabaseRepository = MockDatabaseRepository();
    localDataSource = TaskLocalDataSource(mockDatabaseRepository);
    repository = TaskRepositoryImpl(localDataSource);
  });

  group('TaskRepositoryImpl', () {
    final tTask = Task(
      taskId: '1',
      noteGroupId: 'note1',
      title: 'Test Task',
      date: DateTime.now(),
      color: Color(Colors.red.toARGB32()),
    );
    final tTaskMap = tTask.toMap();

    test('should insert a Task', () async {
      // Arrange
      when(
        mockDatabaseRepository.insert(any, any),
      ).thenAnswer((_) async => Future.value(1));

      // Act
      await repository.insertTask(tTask);

      // Assert
      verify(mockDatabaseRepository.insert('Tasks', tTaskMap));
      verifyNoMoreInteractions(mockDatabaseRepository);
    });

    test('should get a Task by id', () async {
      // Arrange
      when(
        mockDatabaseRepository.query(
          any,
          where: anyNamed('where'),
          whereArgs: anyNamed('whereArgs'),
        ),
      ).thenAnswer((_) async => [tTaskMap]);

      // Act
      final result = await repository.getTaskById(tTask.taskId);

      // Assert
      expect(result, tTask);
      verify(
        mockDatabaseRepository.query(
          'Tasks',
          where: 'taskId = ?',
          whereArgs: [tTask.taskId],
        ),
      );
      verifyNoMoreInteractions(mockDatabaseRepository);
    });

    test('should get all Tasks', () async {
      // Arrange
      when(
        mockDatabaseRepository.query(any),
      ).thenAnswer((_) async => [tTaskMap]);

      // Act
      final result = await repository.getTasks();

      // Assert
      expect(result, [tTask]);
      verify(mockDatabaseRepository.query('Tasks'));
      verifyNoMoreInteractions(mockDatabaseRepository);
    });

    test('should update a Task', () async {
      // Arrange
      when(
        mockDatabaseRepository.update(
          any,
          any,
          where: anyNamed('where'),
          whereArgs: anyNamed('whereArgs'),
        ),
      ).thenAnswer((_) async => Future.value(1));

      // Act
      await repository.updateTask(tTask);

      // Assert
      verify(
        mockDatabaseRepository.update(
          'Tasks',
          tTaskMap,
          where: 'taskId = ?',
          whereArgs: [tTask.taskId],
        ),
      );
      verifyNoMoreInteractions(mockDatabaseRepository);
    });

    test('should delete a Task', () async {
      // Arrange
      when(
        mockDatabaseRepository.delete(
          any,
          where: anyNamed('where'),
          whereArgs: anyNamed('whereArgs'),
        ),
      ).thenAnswer((_) async => Future.value(1));

      // Act
      await repository.deleteTask(tTask.taskId);

      // Assert
      verify(
        mockDatabaseRepository.delete(
          'Tasks',
          where: 'taskId = ?',
          whereArgs: [tTask.taskId],
        ),
      );
      verifyNoMoreInteractions(mockDatabaseRepository);
    });
  });
}
