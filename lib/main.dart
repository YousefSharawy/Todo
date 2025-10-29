import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/core/di/service_locator.dart';
import 'package:todo/core/routes/route_generator.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/core/shared/app_theme.dart';
import 'package:todo/core/shared/bloc_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await Supabase.initialize(
    url: 'https://etuncppyuzfgnbxyswxx.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV0dW5jcHB5dXpmZ25ieHlzd3h4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE2NzE4NTEsImV4cCI6MjA3NzI0Nzg1MX0.0GdqAL8XN47C5AEkBeXNu_EXMHNtebTsGySdMCmvAlE',
  );
  configureDependencies();
  runApp(const ToDoistApp());
}

class ToDoistApp extends StatelessWidget {
  const ToDoistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      splitScreenMode: true,
      minTextAdapt: true,
      child: MaterialApp(
        initialRoute: Routes.onBoarding,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RouteGenerator.generateRoute,
        theme: AppTheme.lightTheme,
      ),
    );
  }
}
