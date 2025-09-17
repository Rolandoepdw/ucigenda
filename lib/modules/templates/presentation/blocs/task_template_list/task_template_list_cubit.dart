import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_templates.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_state.dart';

/// Cubit to manage the state of the TaskTemplate list.
class TaskTemplateListCubit extends Cubit<TaskTemplateListState> {
  final GetTaskTemplates _getTaskTemplatesUseCase;
  TaskTemplateFilterCriteria _currentCriteria =
      const TaskTemplateFilterCriteria();
  TaskTemplateSortCriteria _currentSortCriteria =
      const TaskTemplateSortCriteria(sortBy: TaskTemplateSortBy.title);

  TaskTemplateListCubit({required GetTaskTemplates getTaskTemplatesUseCase})
    : _getTaskTemplatesUseCase = getTaskTemplatesUseCase,
      super(TaskTemplateListInitial());

  /// Fetches the list of task templates.
  Future<void> fetchTemplates({
    TaskTemplateFilterCriteria? criteria,
    TaskTemplateSortCriteria? sortCriteria,
  }) async {
    emit(TaskTemplateListLoading());
    try {
      _currentCriteria = criteria ?? _currentCriteria;
      _currentSortCriteria = sortCriteria ?? _currentSortCriteria;

      final templates = await _getTaskTemplatesUseCase(
        criteria: _currentCriteria,
        sortCriteria: _currentSortCriteria,
      );
      emit(TaskTemplateListLoaded(templates));
    } catch (e) {
      emit(TaskTemplateListError('Failed to load templates: ${e.toString()}'));
    }
  }

  void setQuery(String? query) {
    _currentCriteria = _currentCriteria.copyWith(query: query);
    fetchTemplates();
  }

  void setIsActiveFilter(bool? isActive) {
    _currentCriteria = _currentCriteria.copyWith(isActive: isActive);
    fetchTemplates();
  }

  void setProjectId(String? projectId) {
    _currentCriteria = _currentCriteria.copyWith(projectId: projectId);
    fetchTemplates();
  }

  void setDateRange(DateTime? startDate, DateTime? endDate) {
    _currentCriteria = _currentCriteria.copyWith(
      startDate: startDate,
      endDate: endDate,
    );
    fetchTemplates();
  }

  void setTimeRange({
    TimeOfDay? minStartTime,
    TimeOfDay? maxStartTime,
    TimeOfDay? minEndTime,
    TimeOfDay? maxEndTime,
  }) {
    _currentCriteria = _currentCriteria.copyWith(
      minStartTime: minStartTime,
      maxStartTime: maxStartTime,
      minEndTime: minEndTime,
      maxEndTime: maxEndTime,
    );
    fetchTemplates();
  }

  void setLocation(String? location) {
    _currentCriteria = _currentCriteria.copyWith(location: location);
    fetchTemplates();
  }

  void setIsScheduled(bool? isScheduled) {
    _currentCriteria = _currentCriteria.copyWith(isScheduled: isScheduled);
    fetchTemplates();
  }

  void clearFilters() {
    _currentCriteria = const TaskTemplateFilterCriteria();
    _currentSortCriteria = const TaskTemplateSortCriteria(
      sortBy: TaskTemplateSortBy.title,
    );
    fetchTemplates();
  }

  void clearNonQueryFilters() {
    _currentCriteria = _currentCriteria.copyWith(
      isActive: null,
      projectId: null,
      startDate: null,
      endDate: null,
      minStartTime: null,
      maxStartTime: null,
      minEndTime: null,
      maxEndTime: null,
      location: null,
      isScheduled: null,
    );
    _currentSortCriteria = const TaskTemplateSortCriteria(
      sortBy: TaskTemplateSortBy.title,
    );
    fetchTemplates();
  }

  void setSortCriteria(TaskTemplateSortCriteria sortCriteria) {
    _currentSortCriteria = sortCriteria;
    fetchTemplates();
  }
}
