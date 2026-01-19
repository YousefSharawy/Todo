import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import '../repository/task_remote_repository.dart';

@injectable
class DeleteTask {
final TaskRemoteRepository tasksRemoteDataSource;  
  DeleteTask(this.tasksRemoteDataSource);
  
  Future<Either<Failure, void>> call(String taskId) {
    return tasksRemoteDataSource.deleteTask(taskId);
  }
}