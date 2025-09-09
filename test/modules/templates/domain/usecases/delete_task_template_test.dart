import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/delete_task_template.dart';

import 'delete_task_template_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository])
void main() {
  late DeleteTaskTemplate usecase;
  late MockTaskTemplateRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskTemplateRepository();
    usecase = DeleteTaskTemplate(mockRepository);
  });

  group('DeleteTaskTemplate', () {
    test('should delete a TaskTemplate from the repository', () async {
      // Arrange
      const tId = '1';
      when(
        mockRepository.deleteTaskTemplate(any),
      ).thenAnswer((_) async => Future.value(null));

      // Act
      await usecase(tId);

      // Assert
      verify(mockRepository.deleteTaskTemplate(tId));
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
