import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/domain/entities/user_entity.dart';
import 'package:todo/feature/auth/domain/repository/auth_remote_repository.dart';

@singleton
class GoogleSignIn {
  final AuthRemoteRepository authRepository;
  GoogleSignIn(this.authRepository);
   Future<Either<Failure, UserEntity>> call() => authRepository.googleSignIn();
}