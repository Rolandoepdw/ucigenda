import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:ucigenda/core/utils/date_time_utils.dart';
import 'package:ucigenda/core/utils/uuid_generator.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template.dart';

@immutable
class Task extends Equatable {
  final String taskId;
  final String? taskTemplateId;
  final String? projectId;
  final String? workPlanId;
  final String noteGroupId;
  final String title;
  final String? description;
  final DateTime date;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final String? location;
  final Color color;
  final bool isCompleted;
  final bool wasAdded;
  final bool wasModified;
  final bool wasDeleted;

  const Task({
    required this.taskId,
    required this.noteGroupId,
    required this.title,
    required this.date,
    required this.color,
    this.taskTemplateId,
    this.projectId,
    this.workPlanId,
    this.description,
    this.startTime,
    this.endTime,
    this.location,
    this.isCompleted = false,
    this.wasAdded = false,
    this.wasModified = false,
    this.wasDeleted = false,
  });

  Task copyWith({
    String? taskId,
    String? taskTemplateId,
    String? projectId,
    String? workPlanId,
    String? noteGroupId,
    String? title,
    String? description,
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    String? location,
    Color? color,
    bool? isCompleted,
    bool? wasAdded,
    bool? wasModified,
    bool? wasDeleted,
  }) {
    return Task(
      taskId: taskId ?? this.taskId,
      taskTemplateId: taskTemplateId ?? this.taskTemplateId,
      projectId: projectId ?? this.projectId,
      workPlanId: workPlanId ?? this.workPlanId,
      noteGroupId: noteGroupId ?? this.noteGroupId,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      location: location ?? this.location,
      color: color ?? this.color,
      isCompleted: isCompleted ?? this.isCompleted,
      wasAdded: wasAdded ?? this.wasAdded,
      wasModified: wasModified ?? this.wasModified,
      wasDeleted: wasDeleted ?? this.wasDeleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'taskId': taskId,
      'taskTemplateId': taskTemplateId,
      'projectId': projectId,
      'workPlanId': workPlanId,
      'noteGroupId': noteGroupId,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'startTime': DateTimeUtils.toMinutesSinceMidnight(startTime),
      'endTime': DateTimeUtils.toMinutesSinceMidnight(endTime),
      'location': location,
      'color': color.toARGB32(),
      'isCompleted': isCompleted ? 1 : 0,
      'wasAdded': wasAdded ? 1 : 0,
      'wasModified': wasModified ? 1 : 0,
      'wasDeleted': wasDeleted ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      taskId: map['taskId'],
      taskTemplateId: map['taskTemplateId'],
      projectId: map['projectId'],
      workPlanId: map['workPlanId'],
      noteGroupId: map['noteGroupId'],
      title: map['title'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      startTime: DateTimeUtils.fromMinutesSinceMidnight(
        map['startTime'] as int?,
      ),
      endTime: DateTimeUtils.fromMinutesSinceMidnight(map['endTime'] as int?),
      location: map['location'],
      color: Color(map['color'] as int),
      isCompleted: map['isCompleted'] == 1,
      wasAdded: map['wasAdded'] == 1,
      wasModified: map['wasModified'] == 1,
      wasDeleted: map['wasDeleted'] == 1,
    );
  }

  factory Task.fromTemplate({
    required TaskTemplate template,
    required DateTime date,
    required String workPlanId,
    required UuidGenerator uuidGenerator,
  }) {
    return Task(
      taskId: uuidGenerator.generateV4(),
      taskTemplateId: template.taskTemplateId,
      projectId: template.projectId,
      workPlanId: workPlanId,
      noteGroupId: template.noteGroupId,
      title: template.title,
      description: template.description,
      date: date,
      startTime: template.startTime,
      endTime: template.endTime,
      location: template.location,
      color: template.color,
    );
  }

  @override
  List<Object?> get props => [
    taskId,
    taskTemplateId,
    projectId,
    workPlanId,
    noteGroupId,
    title,
    description,
    date,
    startTime,
    endTime,
    location,
    color,
    isCompleted,
    wasAdded,
    wasModified,
    wasDeleted,
  ];
}
