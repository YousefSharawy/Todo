import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/domain/repository/task_remote_repository.dart';

@injectable
class GetAllTasks {
  final TaskRemoteRepository tasksRemoteDataSource;

  GetAllTasks(this.tasksRemoteDataSource);

  Future<Either<Failure, List<TaskEntity>>> call(String userId) {
    return tasksRemoteDataSource.getAllTasks(userId);
  }
}
