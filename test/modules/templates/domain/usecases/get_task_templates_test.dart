import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_templates.dart';

import 'get_task_templates_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository])
void main() {
  late GetTaskTemplates usecase;
  late MockTaskTemplateRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskTemplateRepository();
    usecase = GetTaskTemplates(mockRepository);
  });

  group('GetTaskTemplates', () {
    test('should get a list of TaskTemplates from the repository', () async {
      // Arrange
      final tTaskTemplates = [
        TaskTemplate(
          taskTemplateId: '1',
          noteGroupId: 'note1',
          title: 'Task 1',
          date: DateTime.now(),
          isScheduled: true,
          isActive: true,
        ),
        TaskTemplate(
          taskTemplateId: '2',
          noteGroupId: 'note2',
          title: 'Task 2',
          date: DateTime.now(),
          isScheduled: true,
          isActive: true,
        ),
      ];
      when(
        mockRepository.getTaskTemplates(),
      ).thenAnswer((_) async => tTaskTemplates);

      // Act
      final result = await usecase();

      // Assert
      expect(result, tTaskTemplates);
      verify(mockRepository.getTaskTemplates());
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
