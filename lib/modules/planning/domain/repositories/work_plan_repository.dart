import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';

abstract class WorkPlanRepository {
  Future<WorkPlan?> getWorkPlanById(String id);

  Future<List<WorkPlan>> getWorkPlans();

  Future<void> insertWorkPlan(WorkPlan workPlan);

  Future<void> updateWorkPlan(WorkPlan workPlan);

  Future<void> deleteWorkPlan(String id);
}
