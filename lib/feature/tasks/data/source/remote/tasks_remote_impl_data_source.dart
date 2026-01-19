import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/task_model.dart';
import 'tasks_remote_data_source.dart';

@Injectable(as: TasksRemoteDataSource)
class TasksRemoteImplDataSource implements TasksRemoteDataSource {
  final String tableName = 'tasks';

  SupabaseClient get supabaseClient => Supabase.instance.client;

  @override
  Future<TaskModel> addNewTask(TaskModel task) async {
    try {
      final response = await supabaseClient
          .from(tableName)
          .insert(task.toJson())
          .select()
          .single();

      return TaskModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }

  @override
  Future<List<TaskModel>> getAllTasks(String userId) async {
    try {
      final response = await supabaseClient
          .from(tableName)
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => TaskModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get tasks: $e');
    }
  }

  @override
  Future<List<TaskModel>> getTodayIncompleteTasks(String userId) async {
    try {
      // Get today's date range (start and end of day)
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final response = await supabaseClient
          .from(tableName)
          .select()
          .eq('user_id', userId)
          .eq('is_completed', false)
          .gte('created_at', startOfDay.toIso8601String())
          .lte('created_at', endOfDay.toIso8601String())
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => TaskModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get today\'s incomplete tasks: $e');
    }
  }

  @override
  Future<List<TaskModel>> getTasksByDateAndStatus(
    String userId,
    DateTime date,
    bool isCompleted,
  ) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      final response = await supabaseClient
          .from(tableName)
          .select()
          .eq('user_id', userId)
          .eq('is_completed', isCompleted)
          .gte('created_at', startOfDay.toIso8601String())
          .lte('created_at', endOfDay.toIso8601String())
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => TaskModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get tasks by date and status: $e');
    }
  }

  @override
  Future<List<TaskModel>> getIncompleteTasks(String userId) async {
    try {
      final response = await supabaseClient
          .from(tableName)
          .select()
          .eq('user_id', userId)
          .eq('is_completed', false)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => TaskModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get incomplete tasks: $e');
    }
  }

  @override
  Stream<List<TaskModel>> getTasksStream(String userId) {
    try {
      return supabaseClient
          .from(tableName)
          .stream(primaryKey: ['task_id'])
          .eq('user_id', userId)
          .order('created_at', ascending: false)
          .map((data) => data.map((json) => TaskModel.fromJson(json)).toList());
    } catch (e) {
      throw Exception('Failed to get tasks stream: $e');
    }
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    try {
      // Prepare the update data
      final updateData = {
        'task_title': task.title,
        'task_description': task.description,
        'due_date': task.dueDate.toIso8601String(),
        'due_time': task.dueTime,
        'sub_tasks': task.subtasksEnabled,
        'stages_name': task.subtasks, 
        'stages_status': task.subtasksStatus, 
        'is_completed': task.isCompleted,
      };

      final response = await supabaseClient
          .from(tableName)
          .update(updateData)
          .eq('task_id', task.taskId ?? "")
          .select()
          .single();

      return TaskModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update task: $e');
    }
  }

  @override
  Future<void> deleteTask(String taskId) async {
    try {
      await supabaseClient.from(tableName).delete().eq('task_id', taskId);
    } catch (e) {
      throw Exception('Failed to delete task: $e');
    }
  }

  @override
  Future<TaskModel?> getTaskById(String taskId) async {
    try {
      final response = await supabaseClient
          .from(tableName)
          .select()
          .eq('task_id', taskId)
          .single();

      return TaskModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }
}