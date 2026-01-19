import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';
import 'package:todo/feature/tasks/domain/repository/task_remote_repository.dart';

@injectable
class GetTasksByDateAndStatus {
  final TaskRemoteRepository repository;

  GetTasksByDateAndStatus(this.repository);

  Future<Either<Failure, List<TaskEntity>>> call({
    required String userId,
    required DateTime date,
    required bool isCompleted,
  }) async {
    return await repository.getTasksByDateAndStatus(userId, date, isCompleted);
  }
}
