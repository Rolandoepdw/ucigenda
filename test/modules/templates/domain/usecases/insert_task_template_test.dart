import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';
import 'package:ucigenda/modules/templates/domain/usecases/insert_task_template.dart';

import 'insert_task_template_test.mocks.dart';

@GenerateMocks([TaskTemplateRepository])
void main() {
  late InsertTaskTemplate usecase;
  late MockTaskTemplateRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskTemplateRepository();
    usecase = InsertTaskTemplate(mockRepository);
  });

  group('InsertTaskTemplate', () {
    test('should insert a TaskTemplate into the repository', () async {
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
        mockRepository.insertTaskTemplate(any),
      ).thenAnswer((_) async => Future.value(null));

      // Act
      await usecase(tTaskTemplate);

      // Assert
      verify(mockRepository.insertTaskTemplate(tTaskTemplate));
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
