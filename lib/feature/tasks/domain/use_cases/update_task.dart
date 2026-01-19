import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import '../repository/task_remote_repository.dart';

@injectable
class UpdateTask {
  final TaskRemoteRepository tasksRemoteDataSource;
  
  UpdateTask(this.tasksRemoteDataSource);
  
  Future<Either<Failure, TaskEntity>> call(TaskEntity task) {
    return tasksRemoteDataSource.updateTask(task);
  }
}