import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';
import 'package:ucigenda/modules/templates/domain/usecases/get_task_templates.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_state.dart';

/// Cubit to manage the state of the TaskTemplate list.
class TaskTemplateListCubit extends Cubit<TaskTemplateListState> {
  final GetTaskTemplates _getTaskTemplatesUseCase;
  TaskTemplateFilterCriteria _filterCriteria =
      const TaskTemplateFilterCriteria();
  TaskTemplateSortCriteria _sortCriteria = const TaskTemplateSortCriteria();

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
      _filterCriteria = criteria ?? _filterCriteria;
      _sortCriteria = sortCriteria ?? _sortCriteria;

      final templates = await _getTaskTemplatesUseCase(
        criteria: _filterCriteria,
        sortCriteria: _sortCriteria,
      );
      emit(TaskTemplateListLoaded(templates));
    } catch (e) {
      emit(TaskTemplateListError('Failed to load templates: ${e.toString()}'));
    }
  }

  void setQuery(String? query) {
    _filterCriteria = _filterCriteria.copyWith(query: query);
    fetchTemplates();
  }

  void clearFilters() {
    _filterCriteria = const TaskTemplateFilterCriteria();
    _sortCriteria = const TaskTemplateSortCriteria();
    fetchTemplates();
  }

  void clearNonQueryFilters() {
    _filterCriteria = _filterCriteria.copyWith(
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
    _sortCriteria = const TaskTemplateSortCriteria();
    fetchTemplates();
  }

  TaskTemplateFilterCriteria get filterCriteria => _filterCriteria;

  TaskTemplateSortCriteria get sortCriteria => _sortCriteria;
}
