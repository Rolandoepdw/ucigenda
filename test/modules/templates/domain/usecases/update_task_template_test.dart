import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/update_task_template.dart';

import 'update_task_template_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository])
void main() {
  late UpdateTaskTemplate usecase;
  late MockTaskTemplateRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskTemplateRepository();
    usecase = UpdateTaskTemplate(mockRepository);
  });

  group('UpdateTaskTemplate', () {
    test('should update a TaskTemplate in the repository', () async {
      // Arrange
      final tTaskTemplate = TaskTemplate(
        taskTemplateId: '1',
        noteGroupId: 'note1',
        title: 'Task 1',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );
      when(
        mockRepository.updateTaskTemplate(any),
      ).thenAnswer((_) async => Future.value(null));

      // Act
      await usecase(tTaskTemplate);

      // Assert
      verify(mockRepository.updateTaskTemplate(tTaskTemplate));
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
