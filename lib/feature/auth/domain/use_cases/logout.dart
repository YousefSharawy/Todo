import 'package:dartz/dartz.dart';

import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/domain/repository/auth_remote_repository.dart';
@singleton
class Logout {
  AuthRemoteRepository authRepository;

  Logout(this.authRepository);

  Future<Either<Failure, void>> call() => authRepository.logout();
}
