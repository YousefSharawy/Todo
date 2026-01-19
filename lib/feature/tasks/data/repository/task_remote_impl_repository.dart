import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import '../../../../core/error/failure.dart';
import '../../domain/repository/task_remote_repository.dart';
import '../mappers/tasks_mapper.dart';
import '../models/task_model.dart';
import '../source/remote/tasks_remote_data_source.dart';

@Injectable(as: TaskRemoteRepository)
class TaskRemoteRepositoryImpl implements TaskRemoteRepository {
  final TasksRemoteDataSource remoteDataSource;

  TaskRemoteRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, TaskEntity>> addNewTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      final result = await remoteDataSource.addNewTask(taskModel);
      return Right(result.toEntity());
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getAllTasks(String userId) async {
    try {
      final result = await remoteDataSource.getAllTasks(userId);
      return Right(result.map((model) => model.toEntity()).toList());
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTodayIncompleteTasks(
      String userId) async {
    try {
      final result = await remoteDataSource.getTodayIncompleteTasks(userId);
      return Right(result.map((model) => model.toEntity()).toList());
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksByDateAndStatus(
    String userId,
    DateTime date,
    bool isCompleted,
  ) async {
    try {
      final result = await remoteDataSource.getTasksByDateAndStatus(
        userId,
        date,
        isCompleted,
      );
      return Right(result.map((model) => model.toEntity()).toList());
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getIncompleteTasks(
      String userId) async {
    try {
      final result = await remoteDataSource.getIncompleteTasks(userId);
      return Right(result.map((model) => model.toEntity()).toList());
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      final result = await remoteDataSource.updateTask(taskModel);
      return Right(result.toEntity());
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String taskId) async {
    try {
      await remoteDataSource.deleteTask(taskId);
      return const Right(null);
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> getTaskById(String taskId) async {
    try {
      final result = await remoteDataSource.getTaskById(taskId);
      if (result != null) {
        return Right(result.toEntity());
      } else {
        return Left(Failure('Task not found'));
      }
    } on RemoteException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Stream<Either<Failure, List<TaskEntity>>> getTasksStream(
      String userId) async* {
    try {
      await for (final models in remoteDataSource.getTasksStream(userId)) {
        final entities = models.map((model) => model.toEntity()).toList();
        yield Right(entities);
      }
    } on RemoteException catch (e) {
      yield Left(Failure(e.message));
    } catch (e) {
      yield Left(Failure(e.toString()));
    }
  }
}