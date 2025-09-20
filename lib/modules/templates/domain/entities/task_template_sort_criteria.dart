import 'package:equatable/equatable.dart';

enum TaskTemplateSortBy {
  title,
  date,
  priority,
  // Add other sortable fields here as needed
}

enum SortDirection { asc, desc }

class TaskTemplateSortCriteria extends Equatable {
  final TaskTemplateSortBy sortBy;
  final SortDirection sortDirection;

  const TaskTemplateSortCriteria({
    this.sortBy = TaskTemplateSortBy.title,
    this.sortDirection = SortDirection.asc, // Default to ascending
  });

  TaskTemplateSortCriteria copyWith({
    TaskTemplateSortBy? sortBy,
    SortDirection? sortDirection,
  }) {
    return TaskTemplateSortCriteria(
      sortBy: sortBy ?? this.sortBy,
      sortDirection: sortDirection ?? this.sortDirection,
    );
  }

  @override
  List<Object?> get props => [sortBy, sortDirection];
}
