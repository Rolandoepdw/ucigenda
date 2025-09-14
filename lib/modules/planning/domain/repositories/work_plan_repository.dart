import 'package:ucigenda/modules/planning/domain/entities/work_plan.dart';

abstract class WorkPlanRepository {
  Future<List<WorkPlan>> getWorkPlans();

  Future<WorkPlan?> getWorkPlanById(String id);

  Future<void> insertWorkPlan(WorkPlan workPlan);

  Future<void> updateWorkPlan(WorkPlan workPlan);

  Future<void> deleteWorkPlan(String id);
}
