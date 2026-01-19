import '../../models/task_model.dart';

abstract class TasksRemoteDataSource {
  Future<TaskModel> addNewTask(TaskModel task);
  Future<List<TaskModel>> getAllTasks(String userId);
  Future<List<TaskModel>> getTodayIncompleteTasks(String userId);
  Future<List<TaskModel>> getTasksByDateAndStatus(
    String userId,
    DateTime date,
    bool isCompleted,
  );
  Future<List<TaskModel>> getIncompleteTasks(String userId);
  Future<TaskModel> updateTask(TaskModel task);
  Future<void> deleteTask(String taskId);
  Future<TaskModel?> getTaskById(String taskId);
  Stream<List<TaskModel>> getTasksStream(String userId);
}