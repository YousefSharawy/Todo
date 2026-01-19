import 'package:flutter/material.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/feature/auth/presentation/screens/change_password_screen.dart';
import 'package:todo/feature/auth/presentation/screens/forget_password.dart';
import 'package:todo/feature/auth/presentation/screens/login_screen.dart';
import 'package:todo/feature/auth/presentation/screens/register_screen.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/add_task_screen.dart';
import 'package:todo/feature/home/custom_circular_reveal_clipper.dart';
import 'package:todo/feature/home/custom_floating_nav_bar.dart';
import 'package:todo/feature/home/home_screen.dart';
import 'package:todo/feature/on_boarding/on_boarding_screen.dart';
import 'package:todo/feature/quotes/presentation/screens/quotes_screen.dart';
import 'package:todo/feature/tasks/presentation/screens/edittask/task_details_screens.dart';

import '../../feature/tasks/domain/entities/task_entity.dart';

class RouteGenerator {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => OnBoardingScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.quote:
        return MaterialPageRoute(builder: (_) => QuotesScreen());
      case Routes.navbar:
        return MaterialPageRoute(builder: (_) => CustomFloatingNavBar());
      case Routes.editTask:
       final task = settings.arguments as TaskEntity; 
        return MaterialPageRoute(builder: (_) => TaskDetailsScreen(task: task));
      case Routes.addTaskScreen:
  return  PageRouteBuilder(
  pageBuilder: (context, animation, secondaryAnimation) => AddTaskScreen(),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.fastOutSlowIn,
    );
    
    return ClipPath(
      clipper: CustomCircularRevealClipper(
        fraction: curvedAnimation.value,
        centerAlignment: Alignment(0.8,0.7), 
      ),
      child: child,
    );
  },
  transitionDuration: Duration(milliseconds: 900),
);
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
    }

    return null;
  }
}