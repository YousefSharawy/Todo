import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/data/sources/local/auth_local_data_source.dart';
import 'package:todo/feature/auth/domain/repository/auth_local_repository.dart';


@Singleton(as: AuthLocalRepository)
class AuthImplLocalRepository implements AuthLocalRepository {
  final AuthLocalDataSource _localDataSource;

  AuthImplLocalRepository(this._localDataSource);

  @override
  Future<Either<Failure, bool>> userStayLoggedIn() async {
    try {
      final result = await _localDataSource.userStayHome();
      return Right(result);
    } on LocalException catch (e) {
      return Left(Failure(e.message));
    }
  }
}
