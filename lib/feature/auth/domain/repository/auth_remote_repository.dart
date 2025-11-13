import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/domain/entities/user_entity.dart';

abstract class AuthRemoteRepository {
  Future<Either<Failure, UserEntity>> login(String email, String password);
  Future<Either<Failure, void>> register(
    String email,
    String name,
    String password,
  );

  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserEntity>> googleSignIn();
  Future<Either<Failure, void>> requestResetToken(String email);
  Future<Either<Failure, void>> updateUser(
    String email,
    String otp,
    String password,
  );
}
