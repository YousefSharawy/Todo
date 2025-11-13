import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/domain/repository/auth_remote_repository.dart';

@singleton
class RequestOtp {
    final AuthRemoteRepository authRepository;
    RequestOtp(this.authRepository);

  Future<Either<Failure, void>> call (String email) => authRepository.requestResetToken(email);


}