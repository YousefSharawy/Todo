class TaskEntity {
  final String? taskId; 
  final String userId;
  final String title;
  final String description;
  final bool subtasksEnabled;
  final DateTime createdAt;
  final List<String> subtasks;
  final DateTime dueDate;
  final String dueTime;
  final List<bool> subtasksStatus;
  final bool isCompleted;

  TaskEntity({
    this.taskId, 
    required this.userId,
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
}