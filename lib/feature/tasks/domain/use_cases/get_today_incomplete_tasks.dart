import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/domain/repository/task_remote_repository.dart';

@injectable
class GetTodayIncompleteTask {
  final TaskRemoteRepository repository;

  GetTodayIncompleteTask(this.repository);

  Future<Either<Failure, List<TaskEntity>>> call(String userId) async {
    return await repository.getTodayIncompleteTasks(userId);
  }
}