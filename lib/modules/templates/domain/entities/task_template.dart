import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:ucigenda/core/utils/date_time_utils.dart';

class TaskTemplate extends Equatable {
  final String taskTemplateId;
  final String? projectId;
  final String noteGroupId;
  final String title;
  final String? description;
  final String? rrule;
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
    String? rrule,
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
      'rrule': rrule,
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
      rrule: map['rrule'] as String?,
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
