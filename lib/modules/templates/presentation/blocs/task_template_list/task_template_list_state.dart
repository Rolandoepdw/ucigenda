import 'package:equatable/equatable.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';

/// Base class for the states of TaskTemplateListCubit.
abstract class TaskTemplateListState extends Equatable {
  const TaskTemplateListState();

  @override
  List<Object> get props => [];
}

/// The initial state.
class TaskTemplateListInitial extends TaskTemplateListState {}

/// State indicating that templates are being loaded.
class TaskTemplateListLoading extends TaskTemplateListState {}

/// State indicating that templates have been successfully loaded.
class TaskTemplateListLoaded extends TaskTemplateListState {
  final List<TaskTemplate> templates;

  const TaskTemplateListLoaded(this.templates);

  @override
  List<Object> get props => [templates];
}

/// State indicating that an error occurred while loading templates.
class TaskTemplateListError extends TaskTemplateListState {
  final String message;

  const TaskTemplateListError(this.message);

  @override
  List<Object> get props => [message];
}
