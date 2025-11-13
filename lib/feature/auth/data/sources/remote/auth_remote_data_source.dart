import 'package:todo/core/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<void> register(
    String email,
    String name,
    String password,
  );
  Future<UserModel> login(String email, String password);
  Future<void> logout();
    Future<UserModel> signInWithGoogle();
    Future <void> requestResetToken(String email);
      Future<void> updateUser (String email,String otp,String password);

}
