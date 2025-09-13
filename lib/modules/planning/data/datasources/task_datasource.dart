abstract class TaskDataSource {
  Future<Map<String, dynamic>?> getTaskById(String id);

  Future<List<Map<String, dynamic>>> getTasks();

  Future<void> insertTask(Map<String, dynamic> taskMap);

  Future<void> updateTask(Map<String, dynamic> taskMap);

  Future<void> deleteTask(String id);
}
