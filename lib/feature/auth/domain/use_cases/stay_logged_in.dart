import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/domain/repository/auth_local_repository.dart';

@singleton
class StayLoggedIn {
  final AuthLocalRepository authLocalRepository;

  StayLoggedIn(this.authLocalRepository);

  Future<Either<Failure, bool>> call() =>
      authLocalRepository.userStayLoggedIn();
}
