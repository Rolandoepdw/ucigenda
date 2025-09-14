abstract class TaskDataSource {
  Future<List<Map<String, dynamic>>> getTasks();

  Future<Map<String, dynamic>?> getTaskById(String id);

  Future<void> insertTask(Map<String, dynamic> taskMap);

  Future<void> updateTask(Map<String, dynamic> taskMap);

  Future<void> deleteTask(String id);
}
