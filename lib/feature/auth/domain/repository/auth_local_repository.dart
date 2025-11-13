import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failure.dart';

abstract class AuthLocalRepository {
  Future<Either<Failure, bool>> userStayLoggedIn();
}
