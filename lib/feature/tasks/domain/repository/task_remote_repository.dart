import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

abstract class TaskRemoteRepository {
  Future<Either<Failure, TaskEntity>> addNewTask(TaskEntity task);
  Future<Either<Failure, List<TaskEntity>>> getAllTasks(String userId);
  Future<Either<Failure, List<TaskEntity>>> getTodayIncompleteTasks(
      String userId);
  Future<Either<Failure, List<TaskEntity>>> getTasksByDateAndStatus(
    String userId,
    DateTime date,
    bool isCompleted,
  );
  Future<Either<Failure, List<TaskEntity>>> getIncompleteTasks(String userId);
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task);
  Future<Either<Failure, void>> deleteTask(String taskId);
  Future<Either<Failure, TaskEntity>> getTaskById(String taskId);
  Stream<Either<Failure, List<TaskEntity>>> getTasksStream(String userId);
}