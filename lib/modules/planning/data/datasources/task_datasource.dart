abstract class TaskDataSource {
  Future<List<Map<String, dynamic>>> getTasks();

  Future<Map<String, dynamic>?> getTaskById(String id);

  Future<List<Map<String, dynamic>>> getFutureTasksForTemplate(
    String templateId,
  );

  Future<List<Map<String, dynamic>>> getTasksForWorkPlan(String workPlanId);

  Future<void> insertTask(Map<String, dynamic> taskMap);

  Future<void> bulkInsertTasks(List<Map<String, dynamic>> taskMaps);

  Future<void> updateTask(Map<String, dynamic> taskMap);

  Future<void> bulkUpdateTasks(List<Map<String, dynamic>> taskMaps);

  Future<void> deleteTask(String id);

  Future<void> deleteAllFutureTasksForTemplate(String templateId);

  Future<void> deleteUnmodifiedFutureTasksForTemplate(String templateId);

  Future<bool> hasTasksInWorkPlan(String templateId);
}
