import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';

abstract class TaskTemplateRepository {
  Future<List<TaskTemplate>> getTaskTemplates();

  Future<TaskTemplate?> getTaskTemplateById(String id);

  Future<void> insertTaskTemplate(TaskTemplate taskTemplate);

  Future<void> updateTaskTemplate(TaskTemplate taskTemplate);

  Future<void> deleteTaskTemplate(String id);
}
