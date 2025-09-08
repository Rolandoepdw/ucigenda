import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/usecases/get_recurrence_exception_by_id.dart';

import 'get_recurrence_exception_by_id_test.mocks.dart';

@GenerateMocks([RecurrenceExceptionRepository])
void main() {
  late GetRecurrenceExceptionById usecase;
  late MockRecurrenceExceptionRepository mockRepository;

  setUp(() {
    mockRepository = MockRecurrenceExceptionRepository();
    usecase = GetRecurrenceExceptionById(mockRepository);
  });

  group('GetRecurrenceExceptionById', () {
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
}
