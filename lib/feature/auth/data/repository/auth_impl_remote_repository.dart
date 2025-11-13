import 'package:dartz/dartz.dart';

import 'package:injectable/injectable.dart';

import 'package:todo/core/error/app_exceptions.dart';
import 'package:todo/core/error/failure.dart';
import 'package:todo/feature/auth/data/mappers/user_mapper.dart';
import 'package:todo/feature/auth/data/sources/remote/auth_remote_data_source.dart';
import 'package:todo/feature/auth/domain/entities/user_entity.dart';
import 'package:todo/feature/auth/domain/repository/auth_remote_repository.dart';

@Singleton(as: AuthRemoteRepository)
class AuthImplRemoteRepository implements AuthRemoteRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthImplRemoteRepository(this.authRemoteDataSource);

  @override
  Future<Either<Failure, UserEntity>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await authRemoteDataSource.login(email, password);
      return Right(response.toEntity());
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
  }

  @override
  Future<Either<Failure, void>> register(
    String email,
    String name,
    String password,
  ) async {
    try {
      await authRemoteDataSource.register(
        email,
        name,
        password,
       
      );
      return Right(null);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await authRemoteDataSource.logout();
      return Right(null);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
  }
  
  @override
  Future<Either<Failure, UserEntity>> googleSignIn() async {
    
 try {
     final response = await authRemoteDataSource.signInWithGoogle();
      return Right(response.toEntity());
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }  }
    
      @override
      Future<Either<Failure, void>> requestResetToken(String email) async {
 try {
      await authRemoteDataSource.requestResetToken(email);
      return Right(null);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }      }
    
      @override
      Future<Either<Failure, void>> updateUser(String email, String otp,String password) async{
     try {
      await authRemoteDataSource.updateUser(email,otp,password);
      return Right(null);
    } on RemoteException catch (exception) {
      return Left(Failure(exception.message));
    }
      }
    
      
}
