import 'package:flutter/material.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/feature/auth/presentation/screens/change_password_screen.dart';
import 'package:todo/feature/auth/presentation/screens/forget_password.dart';
import 'package:todo/feature/auth/presentation/screens/login_screen.dart';
import 'package:todo/feature/auth/presentation/screens/register_screen.dart';
import 'package:todo/feature/home/home_screen.dart';
import 'package:todo/feature/on_boarding/on_boarding_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => OnBoardingScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.sendotp:
        return MaterialPageRoute(
          builder: (_) => ForgetPassword(),
          settings: settings,
        );
      case Routes.confirmPassword:
        return MaterialPageRoute(
          builder: (_) => ChangePasswordScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Page not found')),
          ),
        );
    }
  }
}
