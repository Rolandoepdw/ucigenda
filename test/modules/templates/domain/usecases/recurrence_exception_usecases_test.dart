import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/delete_recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_recurrence_exception_by_id.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_recurrence_exceptions.dart';
import 'package:ucigenda/modules/templates/domain/usecases/insert_recurrence_exception.dart';
import 'package:ucigenda/modules/templates/domain/usecases/update_recurrence_exception.dart';

import 'recurrence_exception_usecases_test.mocks.dart';

@GenerateMocks([RecurrenceExceptionRepository])
void main() {
  late MockRecurrenceExceptionRepository mockRepository;

  setUp(() {
    mockRepository = MockRecurrenceExceptionRepository();
  });

  group('Recurrence Exception Use Cases', () {
    //------------------------------------------------------------------- Delete
    group('DeleteRecurrenceException', () {
      late DeleteRecurrenceException usecase;

      setUp(() {
        usecase = DeleteRecurrenceException(mockRepository);
      });

      test('should delete a RecurrenceException from the repository', () async {
        // Arrange
        const tId = '1';
        when(
          mockRepository.deleteRecurrenceException(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tId);

        // Assert
        verify(mockRepository.deleteRecurrenceException(tId));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //---------------------------------------------------------------- Get by ID
    group('GetRecurrenceExceptionById', () {
      late GetRecurrenceExceptionById usecase;

      setUp(() {
        usecase = GetRecurrenceExceptionById(mockRepository);
      });

      test(
        'should get a RecurrenceException by id from the repository',
        () async {
          // Arrange
          const tId = '1';
          final tRecurrenceException = RecurrenceException(
            recurrenceExceptionId: tId,
            taskTemplateId: 'task1',
            originalDate: DateTime.now(),
            isUserGenerated: true,
          );
          when(
            mockRepository.getRecurrenceExceptionById(any),
          ).thenAnswer((_) async => tRecurrenceException);

          // Act
          final result = await usecase(tId);

          // Assert
          expect(result, tRecurrenceException);
          verify(mockRepository.getRecurrenceExceptionById(tId));
          verifyNoMoreInteractions(mockRepository);
        },
      );

      test('should return null when no RecurrenceException is found', () async {
        // Arrange
        const tId = '1';
        when(
          mockRepository.getRecurrenceExceptionById(any),
        ).thenAnswer((_) async => null);

        // Act
        final result = await usecase(tId);

        // Assert
        expect(result, isNull);
        verify(mockRepository.getRecurrenceExceptionById(tId));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------ Get All
    group('GetRecurrenceExceptions', () {
      late GetRecurrenceExceptions usecase;

      setUp(() {
        usecase = GetRecurrenceExceptions(mockRepository);
      });

      test(
        'should get a list of RecurrenceExceptions from the repository',
        () async {
          // Arrange
          final tRecurrenceExceptions = [
            RecurrenceException(
              recurrenceExceptionId: '1',
              taskTemplateId: 'task1',
              originalDate: DateTime.now(),
              isUserGenerated: true,
            ),
            RecurrenceException(
              recurrenceExceptionId: '2',
              taskTemplateId: 'task2',
              originalDate: DateTime.now(),
              isUserGenerated: false,
            ),
          ];
          when(
            mockRepository.getRecurrenceExceptions(),
          ).thenAnswer((_) async => tRecurrenceExceptions);

          // Act
          final result = await usecase();

          // Assert
          expect(result, tRecurrenceExceptions);
          verify(mockRepository.getRecurrenceExceptions());
          verifyNoMoreInteractions(mockRepository);
        },
      );
    });

    //------------------------------------------------------------------- Insert
    group('InsertRecurrenceException', () {
      late InsertRecurrenceException usecase;

      setUp(() {
        usecase = InsertRecurrenceException(mockRepository);
      });

      test('should insert a RecurrenceException into the repository', () async {
        // Arrange
        final tRecurrenceException = RecurrenceException(
          recurrenceExceptionId: '1',
          taskTemplateId: 'task1',
          originalDate: DateTime.now(),
          isUserGenerated: true,
        );
        when(
          mockRepository.insertRecurrenceException(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tRecurrenceException);

        // Assert
        verify(mockRepository.insertRecurrenceException(tRecurrenceException));
        verifyNoMoreInteractions(mockRepository);
      });
    });

    //------------------------------------------------------------------- Update
    group('UpdateRecurrenceException', () {
      late UpdateRecurrenceException usecase;

      setUp(() {
        usecase = UpdateRecurrenceException(mockRepository);
      });

      test('should update a RecurrenceException in the repository', () async {
        // Arrange
        final tRecurrenceException = RecurrenceException(
          recurrenceExceptionId: '1',
          taskTemplateId: 'task1',
          originalDate: DateTime.now(),
          isUserGenerated: true,
        );
        when(
          mockRepository.updateRecurrenceException(any),
        ).thenAnswer((_) async => Future.value(null));

        // Act
        await usecase(tRecurrenceException);

        // Assert
        verify(mockRepository.updateRecurrenceException(tRecurrenceException));
        verifyNoMoreInteractions(mockRepository);
      });
    });
  });
}
