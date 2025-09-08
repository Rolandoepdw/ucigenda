import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/usecases/delete_recurrence_exception.dart';

import 'delete_recurrence_exception_test.mocks.dart';

@GenerateMocks([RecurrenceExceptionRepository])
void main() {
  late DeleteRecurrenceException usecase;
  late MockRecurrenceExceptionRepository mockRepository;

  setUp(() {
    mockRepository = MockRecurrenceExceptionRepository();
    usecase = DeleteRecurrenceException(mockRepository);
  });

  group('DeleteRecurrenceException', () {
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
}
