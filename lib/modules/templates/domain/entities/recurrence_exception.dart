import 'package:equatable/equatable.dart';

class RecurrenceException extends Equatable {
  final String recurrenceExceptionId;
  final String taskTemplateId;
  final DateTime originalDate;
  final bool isUserGenerated;

  const RecurrenceException({
    required this.recurrenceExceptionId,
    required this.taskTemplateId,
    required this.originalDate,
    required this.isUserGenerated,
  });

  @override
  List<Object?> get props => [
    recurrenceExceptionId,
    taskTemplateId,
    originalDate,
    isUserGenerated,
  ];

  RecurrenceException copyWith({
    String? recurrenceExceptionId,
    String? taskTemplateId,
    DateTime? originalDate,
    bool? isUserGenerated,
  }) {
    return RecurrenceException(
      recurrenceExceptionId:
          recurrenceExceptionId ?? this.recurrenceExceptionId,
      taskTemplateId: taskTemplateId ?? this.taskTemplateId,
      originalDate: originalDate ?? this.originalDate,
      isUserGenerated: isUserGenerated ?? this.isUserGenerated,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'recurrenceExceptionId': recurrenceExceptionId,
      'taskTemplateId': taskTemplateId,
      'originalDate': originalDate.toIso8601String(),
      'isUserGenerated': isUserGenerated ? 1 : 0,
    };
  }

  factory RecurrenceException.fromMap(Map<String, dynamic> map) {
    return RecurrenceException(
      recurrenceExceptionId: map['recurrenceExceptionId'] as String,
      taskTemplateId: map['taskTemplateId'] as String,
      originalDate: DateTime.parse(map['originalDate'] as String),
      isUserGenerated: (map['isUserGenerated'] as int) == 1,
    );
  }

  @override
  String toString() {
    return 'RecurrenceException(id: $recurrenceExceptionId, originalDate: $originalDate)';
  }

  @override
  // ignore: hash_and_equals
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecurrenceException &&
          runtimeType == other.runtimeType &&
          recurrenceExceptionId == other.recurrenceExceptionId;
}
