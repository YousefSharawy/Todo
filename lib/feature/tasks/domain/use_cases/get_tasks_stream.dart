// get_tasks_stream.dart
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/tasks/domain/entities/task_entity.dart';

import '../repository/task_remote_repository.dart';

@injectable
class GetTasksStream {
  final TaskRemoteRepository repository;

  GetTasksStream(this.repository);

  Stream<Either<Failure, List<TaskEntity>>> call(String userId) {
    return repository.getTasksStream(userId);
  }
}