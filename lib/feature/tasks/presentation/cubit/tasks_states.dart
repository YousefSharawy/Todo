import 'package:equatable/equatable.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

abstract class TasksStates extends Equatable {
  const TasksStates();

  @override
  List<Object?> get props => [];
}

// Initial State
class TasksInitial extends TasksStates {}

// Loading States
class TasksLoading extends TasksStates {}

class AddTaskLoading extends TasksStates {}

class UpdateTaskLoading extends TasksStates {}

class DeleteTaskLoading extends TasksStates {}

class GetTaskByIdLoading extends TasksStates {}

// Success States
class GetAllTasksSuccess extends TasksStates {
  final List<TaskEntity> tasks;

  const GetAllTasksSuccess(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class AddTaskSuccess extends TasksStates {
  final TaskEntity task;

  const AddTaskSuccess(this.task);

  @override
  List<Object?> get props => [task];
}

class UpdateTaskSuccess extends TasksStates {
  final TaskEntity task;

  const UpdateTaskSuccess(this.task);

  @override
  List<Object?> get props => [task];
}

class DeleteTaskSuccess extends TasksStates {}

class GetTaskByIdSuccess extends TasksStates {
  final TaskEntity task;

  const GetTaskByIdSuccess(this.task);

  @override
  List<Object?> get props => [task];
}

// Error States
class TasksError extends TasksStates {
  final String message;

  const TasksError(this.message);

  @override
  List<Object?> get props => [message];
}