import 'package:equatable/equatable.dart';

enum WorkPlanStatus { active, closed }

class WorkPlan extends Equatable {
  final String workPlanId;
  final String monthYear;
  final WorkPlanStatus status;

  const WorkPlan({
    required this.workPlanId,
    required this.monthYear,
    required this.status,
  });

  @override
  List<Object?> get props => [workPlanId, monthYear, status];

  WorkPlan copyWith({
    String? workPlanId,
    String? monthYear,
    WorkPlanStatus? status,
  }) {
    return WorkPlan(
      workPlanId: workPlanId ?? this.workPlanId,
      monthYear: monthYear ?? this.monthYear,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'workPlanId': workPlanId,
      'monthYear': monthYear,
      'status': status.toString().split('.').last,
    };
  }

  factory WorkPlan.fromMap(Map<String, dynamic> map) {
    return WorkPlan(
      workPlanId: map['workPlanId'],
      monthYear: map['monthYear'],
      status: WorkPlanStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => WorkPlanStatus.active,
      ),
    );
  }
}
