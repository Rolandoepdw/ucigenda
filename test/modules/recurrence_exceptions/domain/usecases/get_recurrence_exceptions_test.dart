import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/entities/recurrence_exception.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/repositories/recurrence_exception_repository.dart';
import 'package:ucigenda/modules/recurrence_exceptions/domain/usecases/get_recurrence_exceptions.dart';

import 'get_recurrence_exceptions_test.mocks.dart';

@GenerateMocks([RecurrenceExceptionRepository])
void main() {
  late GetRecurrenceExceptions usecase;
  late MockRecurrenceExceptionRepository mockRepository;

  setUp(() {
    mockRepository = MockRecurrenceExceptionRepository();
    usecase = GetRecurrenceExceptions(mockRepository);
  });

  group('GetRecurrenceExceptions', () {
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
}
