import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';

abstract class TaskTemplateDataSource {
  Future<List<TaskTemplate>> getTaskTemplates({
    TaskTemplateFilterCriteria? criteria,
    TaskTemplateSortCriteria? sortCriteria,
  });

  Future<TaskTemplate?> getTaskTemplateById(String id);

  Future<void> insertTaskTemplate(TaskTemplate taskTemplate);

  Future<void> updateTaskTemplate(TaskTemplate taskTemplate);

  Future<void> deleteTaskTemplate(String id);
}
