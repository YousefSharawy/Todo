import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/feature/auth/domain/entities/user_entity.dart';
import 'package:todo/feature/auth/domain/use_cases/google_sign_in.dart';
import 'package:todo/feature/auth/domain/use_cases/login.dart';
import 'package:todo/feature/auth/domain/use_cases/logout.dart';
import 'package:todo/feature/auth/domain/use_cases/register.dart';
import 'package:todo/feature/auth/domain/use_cases/request_OTP.dart';
import 'package:todo/feature/auth/domain/use_cases/stay_logged_in.dart';
import 'package:todo/feature/auth/domain/use_cases/update_user.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_states.dart';

@singleton
class AuthCubit extends Cubit<AuthStates> {
  AuthCubit(
    this.login,
    this.register,
    this.logout,
    this.stayLoggedIn,
    this.googleSignIn,
    this.requestOtp,
    this.updateUser,
  ) : super(InitState());
  final Login login;
  final Register register;
  final Logout logout;
  final StayLoggedIn stayLoggedIn;
  final GoogleSignIn googleSignIn;
  final RequestOtp requestOtp;
  final UpdateUser updateUser;
  final ValueNotifier<int> remainingSeconds = ValueNotifier<int>(0);
  final ValueNotifier<bool> canResend = ValueNotifier<bool>(true);
  Timer? _timer;

  UserEntity? user;

  void startTimer() {
    canResend.value = false;
    remainingSeconds.value = 60;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }

  Future<void> userLogin(String email, String password) async {
    emit(LoginLoading());
    final result = await login(email, password);
    result.fold(
      (failure) {
        emit(LoginError(failure.message));
      },
      (u) async {
        user = u;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setStringList('user', [user!.name, user!.email]);
        userStayHome();
        emit(LoginSuccess());
      },
    );
  }

  Future<void> userRegister(String email, String name, String password) async {
    emit(RegisterLoading());
    final result = await register(email, name, password);
    result.fold((failure) {
      emit(RegisterError(failure.message));
    }, (_) => emit(RegisterSuccess()));
  }

  Future<void> userLogout() async {
    emit(LogoutLoading());
    final result = await logout();

    result.fold(
      (failure) => emit(LogoutError(failure.message)),
      (_) => emit(LogoutSuccess()),
    );
  }

  Future<void> userStayHome() async {
    emit(StayLoggedInLoading());

    final result = await stayLoggedIn();

    result.fold(
      (failure) {
        emit(StayLoggedInError(failure.message));
      },
      (stay) async {
        emit(StayLoggedInSuccess());
      },
    );
  }

  Future<void> userGoogleSignIn() async {
    emit(GoogleLoginLoading());
    final result = await googleSignIn();
    result.fold((failure) => emit(GoogleLoginError(failure.message)), (
      u,
    ) async {
      user = u;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('user', [user!.name, user!.email]);
      userStayHome();
      emit(GoogleLoginSuccess());
    });
  }

  Future<void> sendOtpToUser(String email) async {
    emit(SendOTPToUserLoading());
    final result = await requestOtp(email);
    result.fold((failure) => emit(SendOTPToUserError(failure.message)), (_) {
      emit(SendOTPToUserSuccss());
    });
  }

  Future<void> updateUserPassword(
    String email,
    String otp,
    String password,
  ) async {
    emit(UpdateUsePasswordLoadding());
    final result = await updateUser(email, otp, password);
    result.fold((failure) => emit(UpdateUsePasswordError(failure.message)), (
      _,
    ) {
      emit(UpdateUsePasswordSuccss());
    });
  }
}
