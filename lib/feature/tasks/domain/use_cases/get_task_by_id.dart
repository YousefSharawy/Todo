import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import '../repository/task_remote_repository.dart';

@injectable
class GetTaskById {
  final TaskRemoteRepository tasksRemoteDataSource;
  
  GetTaskById(this.tasksRemoteDataSource);
  
  Future<Either<Failure, TaskEntity>> call(String taskId) {
    return tasksRemoteDataSource.getTaskById(taskId);
  }
}