import 'task_model.dart';

class SupabaseTaskService {
  Future<List<TaskModel>> getTasks() async {
    return [];
  }

  Future<void> addTask(TaskModel task) async {}

  Future<void> toggleTask({
    required String id,
    required bool isCompleted,
  }) async {}

  Future<void> deleteTask(String id) async {}
}