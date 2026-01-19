import '../../domain/entities/task_entity.dart';
import '../models/task_model.dart';

extension TasksMapper on TaskModel {
  TaskEntity toEntity() => TaskEntity(
    taskId: taskId,
    userId: userId ?? "", 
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