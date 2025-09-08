import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/usecases/insert_recurrence_exception.dart';

import 'insert_recurrence_exception_test.mocks.dart';

@GenerateMocks([RecurrenceExceptionRepository])
void main() {
  late InsertRecurrenceException usecase;
  late MockRecurrenceExceptionRepository mockRepository;

  setUp(() {
    mockRepository = MockRecurrenceExceptionRepository();
    usecase = InsertRecurrenceException(mockRepository);
  });

  group('InsertRecurrenceException', () {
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
}
