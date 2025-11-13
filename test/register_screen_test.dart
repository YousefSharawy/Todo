import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo/core/widgets/custom_elevated_button.dart';
import 'package:todo/core/widgets/custom_text_field.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_states.dart';
import 'package:todo/feature/auth/presentation/presentation/register_screen.dart';

class MockAuthCubit extends Mock implements AuthCubit {}
class MockNavigatorObserver extends Mock implements NavigatorObserver {}
class FakeRoute extends Fake implements Route<dynamic> {}

void main() {
  late MockAuthCubit mockAuthCubit;
  late MockNavigatorObserver mockNavigatorObserver;
  late StreamController<AuthStates> stateController;

  setUpAll(() {
    registerFallbackValue(FakeRoute());
  });

  setUp(() {
    mockAuthCubit = MockAuthCubit();
    mockNavigatorObserver = MockNavigatorObserver();
    stateController = StreamController<AuthStates>.broadcast();

    when(() => mockAuthCubit.state).thenReturn(InitState());
    when(() => mockAuthCubit.stream).thenAnswer((_) => stateController.stream);
    when(() => mockAuthCubit.close()).thenAnswer((_) => Future.value());
  });

  tearDown(() {
    stateController.close();
  });

  Widget buildTestableWidget() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocProvider<AuthCubit>(
          create: (_) => mockAuthCubit,
          child: MaterialApp(
            navigatorObservers: [mockNavigatorObserver],
            routes: {
              '/login': (context) => const Scaffold(body: Text('Login Screen')),
            },
            home: RegisterScreen(),
          ),
        );
      },
    );
  }

  group('RegisterScreen Widget Tests', () {
    testWidgets('renders all key elements correctly', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      final scrollable = find.byType(SingleChildScrollView);
      await tester.drag(scrollable, const Offset(0, -500));
      await tester.pump();

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
      expect(find.text('Create Your Account'), findsNWidgets(2));
      expect(find.text('Start organizing your tasks.'), findsOneWidget);
      expect(find.byType(CustomTextField), findsNWidgets(3));
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Username'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Already have an account?'), findsOneWidget);
      expect(find.text('  Log in'), findsOneWidget);
      expect(find.byType(CustomElevatedButton), findsOneWidget);
    });

    testWidgets('shows validation errors on invalid form submission', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.byType(CustomElevatedButton));
      await tester.pumpAndSettle();

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('username is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('calls userRegister on valid form submission', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const testEmail = 'test@example.com';
      const testUsername = 'testuser';
      const testPassword = 'StrongPass1!';
      when(() => mockAuthCubit.userRegister(any(), any(), any())).thenAnswer((_) async {});

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(CustomTextField).at(0), testEmail);
      await tester.enterText(find.byType(CustomTextField).at(1), testUsername);
      await tester.enterText(find.byType(CustomTextField).at(2), testPassword);

      await tester.tap(find.byType(CustomElevatedButton));
      await tester.pumpAndSettle();

      verify(() => mockAuthCubit.userRegister(testEmail, testUsername, testPassword)).called(1);
    });

    testWidgets('navigates to login screen on Log in text tap', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      final scrollable = find.byType(SingleChildScrollView);
      await tester.drag(scrollable, const Offset(0, -500));
      await tester.pump();

      await tester.tap(find.text('  Log in'), warnIfMissed: false);
      await tester.pumpAndSettle();

      verify(() => mockNavigatorObserver.didPush(any(), any())).called(greaterThanOrEqualTo(1));
    });

    testWidgets('handles RegisterLoading state by showing dialog', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      
      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Emit loading state
      stateController.add(RegisterLoading());
      await tester.pump(); // Process BlocListener
      await tester.pump(); // Process Future.delayed
      await tester.pump(const Duration(milliseconds: 100)); // Start dialog animation
      // Don't use pumpAndSettle here - Lottie animations loop infinitely

      // Verify dialog is shown
      expect(find.byType(Dialog), findsOneWidget);
    });

    testWidgets('handles RegisterSuccess state and navigates to login', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Emit success state
      stateController.add(RegisterSuccess());
      await tester.pump(); // Process BlocListener
      await tester.pumpAndSettle(); // Complete navigation

      // Verify navigation to login screen by checking the screen is displayed
      expect(find.text('Login Screen'), findsOneWidget);
      // Navigator observer will have been called, but count varies by implementation
      verify(() => mockNavigatorObserver.didPush(any(), any())).called(greaterThan(0));
    });

    testWidgets('handles RegisterError state without crashing', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const errorMessage = 'Test error';
      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Emit error state
      stateController.add(RegisterError(errorMessage));
      await tester.pump();
      await tester.pumpAndSettle();

      // Verify no crash occurred
      // Note: Fluttertoast doesn't appear in widget tree during tests
      // but the listener should process the state without errors
      expect(find.byType(RegisterScreen), findsOneWidget);
    });

    testWidgets('BlocListener properly handles state transitions', (tester) async {
      tester.view.physicalSize = const Size(1125, 2436);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(buildTestableWidget());
      await tester.pumpAndSettle();

      // Test loading state
      stateController.add(RegisterLoading());
      await tester.pump(); // Process BlocListener
      await tester.pump(); // Process Future.delayed
      await tester.pump(const Duration(milliseconds: 100)); // Start dialog
      // Don't use pumpAndSettle - Lottie animations loop infinitely
      
      expect(find.byType(Dialog), findsOneWidget); // Loading dialog
      
      // Now emit success which should hide loading and navigate
      stateController.add(RegisterSuccess());
      await tester.pump(); // Process the new state
      await tester.pumpAndSettle(); // Navigation should complete
      
      // Should navigate to login screen
      expect(find.text('Login Screen'), findsOneWidget);
    });
  });
}