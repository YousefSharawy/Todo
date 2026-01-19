import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

class TaskModel {
  final String? taskId;
  final String? userId;
  final String title;
  final String description;
  final bool subtasksEnabled;
  final DateTime createdAt;
  final List<String> subtasks;
  final DateTime dueDate;
  final String dueTime;
  final List<bool> subtasksStatus;
  final bool isCompleted;

  TaskModel({
    this.taskId,
    this.userId,
    required this.title,
    required this.description,
    required this.subtasksEnabled,
    required this.createdAt,
    required this.subtasks,
    required this.dueDate,
    required this.dueTime,
    required this.subtasksStatus,
    this.isCompleted = false,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      taskId: json['task_id'] as String?, // ✅ Can be null
      userId: json['user_id'] as String?,
      title: json['task_title'] as String,
      description: json['task_description'],
      subtasksEnabled: json['sub_tasks'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      subtasks:
          (json['stages_name'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      dueDate: DateTime.parse(json['due_date'] as String),
      dueTime: json['due_time'] as String? ?? '00:00',
      subtasksStatus:
          (json['stages_status'] as List<dynamic>?)
              ?.map((e) => e as bool)
              .toList() ??
          [],
      isCompleted: json['is_completed'] as bool? ?? false,
    );
  }

  factory TaskModel.fromEntity(TaskEntity entity) {
    return TaskModel(
      taskId: entity.taskId,
      userId: entity.userId,
      title: entity.title,
      description: entity.description,
      subtasksEnabled: entity.subtasksEnabled,
      createdAt: entity.createdAt,
      subtasks: entity.subtasks,
      dueDate: entity.dueDate,
      dueTime: entity.dueTime,
      subtasksStatus: entity.subtasksStatus,
      isCompleted: entity.isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'user_id': userId,
      'task_title': title,
      'task_description': description,
      'sub_tasks': subtasksEnabled,
      'created_at': createdAt.toIso8601String(),
      'stages_name': subtasks,
      'due_date': dueDate.toIso8601String(),
      'due_time': dueTime,
      'stages_status': subtasksStatus,
      'is_completed': isCompleted,
    };

    if (taskId != null) {
      json['task_id'] = taskId;
    }

    return json;
  }

  TaskEntity toEntity() {
    return TaskEntity(
      taskId: taskId,
      userId: userId ?? '',
      title: title,
      description: description,
      subtasksEnabled: subtasksEnabled,
      createdAt: createdAt,
      subtasks: subtasks,
      dueDate: dueDate,
      dueTime: dueTime,
      subtasksStatus: subtasksStatus,
      isCompleted: isCompleted,
    );
  }
}
