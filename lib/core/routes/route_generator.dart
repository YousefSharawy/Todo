import 'package:flutter/material.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/feature/auth/login_screen.dart';
import 'package:todo/feature/auth/register_screen.dart';
import 'package:todo/feature/on_boarding/on_boarding_screen.dart';


class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) =>  OnBoardingScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) =>  LoginScreen());
      case Routes.register:
        return MaterialPageRoute(builder: (_) =>  RegisterScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(
              title: const Text('Error'),
            ),
            body: const Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}
