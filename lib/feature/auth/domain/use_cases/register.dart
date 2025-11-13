import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/domain/repository/auth_remote_repository.dart';

@singleton
class Register {
  final AuthRemoteRepository authRepository;
  Register(this.authRepository);

  Future<Either<Failure, void>> call(
    String email,
    String name,
    String password,
   
  ) => authRepository.register(email, name, password,);
}
