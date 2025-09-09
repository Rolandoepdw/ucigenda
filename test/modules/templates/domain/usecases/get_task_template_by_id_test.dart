import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_template_by_id.dart';

import 'get_task_template_by_id_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository])
void main() {
  late GetTaskTemplateById usecase;
  late MockTaskTemplateRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskTemplateRepository();
    usecase = GetTaskTemplateById(mockRepository);
  });

  group('GetTaskTemplateById', () {
    test('should get a TaskTemplate by id from the repository', () async {
      // Arrange
      const tId = '1';
      final tTaskTemplate = TaskTemplate(
        taskTemplateId: tId,
        noteGroupId: 'note1',
        title: 'Task 1',
        date: DateTime.now(),
        isScheduled: true,
        isActive: true,
      );
      when(
        mockRepository.getTaskTemplateById(any),
      ).thenAnswer((_) async => tTaskTemplate);

      // Act
      final result = await usecase(tId);

      // Assert
      expect(result, tTaskTemplate);
      verify(mockRepository.getTaskTemplateById(tId));
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return null when no TaskTemplate is found', () async {
      // Arrange
      const tId = '1';
      when(
        mockRepository.getTaskTemplateById(any),
      ).thenAnswer((_) async => null);

      // Act
      final result = await usecase(tId);

      // Assert
      expect(result, isNull);
      verify(mockRepository.getTaskTemplateById(tId));
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
