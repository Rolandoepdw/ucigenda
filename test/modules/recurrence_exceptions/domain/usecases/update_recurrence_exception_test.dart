import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/usecases/update_recurrence_exception.dart';

import 'update_recurrence_exception_test.mocks.dart';

@GenerateMocks([RecurrenceExceptionRepository])
void main() {
  late UpdateRecurrenceException usecase;
  late MockRecurrenceExceptionRepository mockRepository;

  setUp(() {
    mockRepository = MockRecurrenceExceptionRepository();
    usecase = UpdateRecurrenceException(mockRepository);
  });

  group('UpdateRecurrenceException', () {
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
}
