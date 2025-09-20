import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:rrule/rrule.dart';
import 'package:ucigenda/core/utils/date_time_utils.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';

class TaskTemplate extends Equatable {
  final String taskTemplateId;
  final String? projectId;
  final String noteGroupId;
  final String title;
  final String? description;
  final RecurrenceRule? rrule;
  final TaskPriority priority;
  final DateTime date;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final String? location;
  final Color color;
  final bool isScheduled;
  final bool isActive;

  const TaskTemplate({
    required this.taskTemplateId,
    required this.noteGroupId,
    required this.title,
    required this.priority,
    required this.date,
    required this.isScheduled,
    required this.isActive,
    required this.color,
    this.projectId,
    this.description,
    this.rrule,
    this.startTime,
    this.endTime,
    this.location,
  });

  @override
  List<Object?> get props => [
    taskTemplateId,
    projectId,
    noteGroupId,
    title,
    description,
    rrule,
    priority,
    date,
    startTime,
    endTime,
    location,
    color,
    isScheduled,
    isActive,
  ];

  TaskTemplate copyWith({
    String? taskTemplateId,
    String? projectId,
    String? noteGroupId,
    String? title,
    String? description,
    RecurrenceRule? rrule,
    TaskPriority? priority,
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    String? location,
    Color? color,
    bool? isScheduled,
    bool? isActive,
  }) {
    return TaskTemplate(
      taskTemplateId: taskTemplateId ?? this.taskTemplateId,
      projectId: projectId ?? this.projectId,
      noteGroupId: noteGroupId ?? this.noteGroupId,
      title: title ?? this.title,
      description: description ?? this.description,
      rrule: rrule ?? this.rrule,
      priority: priority ?? this.priority,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      location: location ?? this.location,
      color: color ?? this.color,
      isScheduled: isScheduled ?? this.isScheduled,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'taskTemplateId': taskTemplateId,
      'projectId': projectId,
      'noteGroupId': noteGroupId,
      'title': title,
      'description': description,
      'rrule': rrule?.toString(),
      'priority': priority.value,
      'date': date.toIso8601String(),
      'startTime': DateTimeUtils.toMinutesSinceMidnight(startTime),
      'endTime': DateTimeUtils.toMinutesSinceMidnight(endTime),
      'location': location,
      'color': color.toARGB32(),
      'isScheduled': isScheduled ? 1 : 0,
      'isActive': isActive ? 1 : 0,
    };
  }

  factory TaskTemplate.fromMap(Map<String, dynamic> map) {
    return TaskTemplate(
      taskTemplateId: map['taskTemplateId'] as String,
      projectId: map['projectId'] as String?,
      noteGroupId: map['noteGroupId'] as String,
      title: map['title'] as String,
      description: map['description'] as String?,
      rrule: map['rrule'] != null
          ? RecurrenceRule.fromString(map['rrule'])
          : null,
      priority: TaskPriority.fromValue(map['priority'] as int),
      date: DateTime.parse(map['date'] as String),
      startTime: DateTimeUtils.fromMinutesSinceMidnight(
        map['startTime'] as int?,
      ),
      endTime: DateTimeUtils.fromMinutesSinceMidnight(map['endTime'] as int?),
      location: map['location'] as String?,
      color: Color(map['color'] as int),
      isScheduled: (map['isScheduled'] as int) == 1,
      isActive: (map['isActive'] as int) == 1,
    );
  }

  /// Returns a TaskPriority value based on the Eisenhower matrix.
  static TaskPriority getEisenhowerPriority({
    required bool isImportant,
    required bool isUrgent,
  }) {
    if (isImportant && isUrgent) {
      return TaskPriority.doFirst;
    } else if (isImportant && !isUrgent) {
      return TaskPriority.schedule;
    } else if (!isImportant && isUrgent) {
      return TaskPriority.delegate;
    } else {
      return TaskPriority.eliminate;
    }
  }

  /// Returns whether the task is considered important based on its priority.
  bool get isImportant {
    return priority == TaskPriority.doFirst ||
        priority == TaskPriority.schedule;
  }

  /// Returns whether the task is considered urgent based on its priority.
  bool get isUrgent {
    return priority == TaskPriority.doFirst ||
        priority == TaskPriority.delegate;
  }

  @override
  String toString() {
    return 'TaskTemplate: $title';
  }

  @override
  // ignore: hash_and_equals
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskTemplate &&
          runtimeType == other.runtimeType &&
          taskTemplateId == other.taskTemplateId;
}
