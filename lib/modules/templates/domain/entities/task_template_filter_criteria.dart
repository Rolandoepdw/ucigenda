import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart'; // Import for TimeOfDay
import 'package:ucigenda/modules/templates/domain/entities/task_priority.dart';

class _Sentinel {
  const _Sentinel();
}

const _sentinel = _Sentinel();

class TaskTemplateFilterCriteria extends Equatable {
  final String? query;
  final bool? isActive;
  final String? projectId;
  final List<TaskPriority>? priorities;
  final DateTime? startDate;
  final DateTime? endDate;
  final TimeOfDay? minStartTime;
  final TimeOfDay? maxStartTime;
  final TimeOfDay? minEndTime;
  final TimeOfDay? maxEndTime;
  final String? location;
  final bool? isScheduled;

  const TaskTemplateFilterCriteria({
    this.query,
    this.isActive,
    this.projectId,
    this.priorities,
    this.startDate,
    this.endDate,
    this.minStartTime,
    this.maxStartTime,
    this.minEndTime,
    this.maxEndTime,
    this.location,
    this.isScheduled,
  });

  TaskTemplateFilterCriteria copyWith({
    Object? query = _sentinel,
    Object? isActive = _sentinel,
    Object? projectId = _sentinel,
    Object? priorities = _sentinel,
    Object? startDate = _sentinel,
    Object? endDate = _sentinel,
    Object? minStartTime = _sentinel,
    Object? maxStartTime = _sentinel,
    Object? minEndTime = _sentinel,
    Object? maxEndTime = _sentinel,
    Object? location = _sentinel,
    Object? isScheduled = _sentinel,
  }) {
    return TaskTemplateFilterCriteria(
      query: query == _sentinel ? this.query : query as String?,
      isActive: isActive == _sentinel ? this.isActive : isActive as bool?,
      projectId: projectId == _sentinel ? this.projectId : projectId as String?,
      priorities: priorities == _sentinel
          ? this.priorities
          : priorities as List<TaskPriority>?,
      startDate: startDate == _sentinel
          ? this.startDate
          : startDate as DateTime?,
      endDate: endDate == _sentinel ? this.endDate : endDate as DateTime?,
      minStartTime: minStartTime == _sentinel
          ? this.minStartTime
          : minStartTime as TimeOfDay?,
      maxStartTime: maxStartTime == _sentinel
          ? this.maxStartTime
          : maxStartTime as TimeOfDay?,
      minEndTime: minEndTime == _sentinel
          ? this.minEndTime
          : minEndTime as TimeOfDay?,
      maxEndTime: maxEndTime == _sentinel
          ? this.maxEndTime
          : maxEndTime as TimeOfDay?,
      location: location == _sentinel ? this.location : location as String?,
      isScheduled: isScheduled == _sentinel
          ? this.isScheduled
          : isScheduled as bool?,
    );
  }

  @override
  List<Object?> get props => [
    query,
    isActive,
    projectId,
    priorities,
    startDate,
    endDate,
    minStartTime,
    maxStartTime,
    minEndTime,
    maxEndTime,
    location,
    isScheduled,
  ];
}
