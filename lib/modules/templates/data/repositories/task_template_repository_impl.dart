import 'package:ucigenda/modules/templates/data/datasources/task_template_datasource.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';
import 'package:ucigenda/modules/templates/domain/repositories/task_template_repository.dart';

class TaskTemplateRepositoryImpl implements TaskTemplateRepository {
  final TaskTemplateDataSource _dataSource;

  TaskTemplateRepositoryImpl(this._dataSource);

  @override
  Future<void> deleteTaskTemplate(String id) {
    return _dataSource.deleteTaskTemplate(id);
  }

  @override
  Future<TaskTemplate?> getTaskTemplateById(String id) {
    return _dataSource.getTaskTemplateById(id);
  }

  @override
  Future<List<TaskTemplate>> getTaskTemplates({
    TaskTemplateFilterCriteria? criteria,
    TaskTemplateSortCriteria? sortCriteria,
  }) {
    return _dataSource.getTaskTemplates(
      criteria: criteria,
      sortCriteria: sortCriteria,
    );
  }

  @override
  Future<void> insertTaskTemplate(TaskTemplate taskTemplate) {
    return _dataSource.insertTaskTemplate(taskTemplate);
  }

  @override
  Future<void> updateTaskTemplate(TaskTemplate taskTemplate) {
    return _dataSource.updateTaskTemplate(taskTemplate);
  }
}
