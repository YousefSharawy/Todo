import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/data/latest_10y.dart' as tz;
import 'package:todo/core/di/service_locator.dart';
import 'package:todo/core/routes/route_generator.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/core/shared/app_theme.dart';
import 'package:todo/core/shared/bloc_observer.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/settings/presentation/services/settings_service.dart';
import 'package:todo/feature/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Supabase.initialize(
    url: '${dotenv.env['SUPABASEURL']}',
    anonKey: '${dotenv.env['SUPABASEANNONKEY']}',
  );
  configureDependencies();
  final prefs = await SharedPreferences.getInstance();
  final stayLoggedIn = prefs.getBool("stayHome") ?? false;
  runApp(ToDoistApp(isStayLoggedIn: stayLoggedIn));
}

class ToDoistApp extends StatelessWidget {
  const ToDoistApp({super.key, required this.isStayLoggedIn});
  final bool isStayLoggedIn;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      splitScreenMode: true,
      minTextAdapt: true,
      ensureScreenSize: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<AuthCubit>(), lazy: false),
            BlocProvider(create: (context) => getIt<TasksCubit>(), lazy: false),
          ],
          child: MaterialApp(
            onUnknownRoute: (settings) {
              Future.microtask(() => exit(0));
              return MaterialPageRoute(builder: (_) => const SizedBox.shrink());
            },
            initialRoute: isStayLoggedIn ? Routes.navbar : Routes.onBoarding,
            debugShowCheckedModeBanner: false,
            onGenerateRoute: RouteGenerator.generateRoute,
            theme: AppTheme.lightTheme,
          ),
        );
      },
    );
  }
}
