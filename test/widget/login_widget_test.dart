import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/app/routes/app_pages.dart';
import 'package:field_service/app/routes/app_routes.dart';
import 'package:field_service/features/authentication/controllers/auth_controller.dart';
import 'package:field_service/features/authentication/repositories/auth_repository.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
    Get.put<AuthRepository>(MockAuthRepository());
    Get.put(AuthController(authRepository: Get.find<AuthRepository>()));
  });

  group('LoginScreen Widget Tests', () {
    testWidgets('renders all login inputs and demo credentials info', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: AppRoutes.login,
          getPages: AppPages.routes,
        ),
      );

      expect(find.text('Sign In'), findsWidgets);
      expect(find.text('Email Address'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Forgot Password?'), findsOneWidget);
      expect(find.text('Quick Demo Login (Rajesh Kumar)'), findsOneWidget);
      expect(find.text('Demo Credentials'), findsOneWidget);
    });

    testWidgets('tapping Forgot Password opens reset password bottom sheet', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: AppRoutes.login,
          getPages: AppPages.routes,
        ),
      );

      await tester.tap(find.text('Forgot Password?'));
      await tester.pumpAndSettle();

      expect(find.text('Reset Password'), findsOneWidget);
      expect(find.text('Registered Email'), findsOneWidget);
      expect(find.text('Send Reset Link'), findsOneWidget);
    });

    testWidgets('tapping Quick Demo Login populates fields and signs in', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: AppRoutes.login,
          getPages: AppPages.routes,
        ),
      );

      final demoButton = find.text('Quick Demo Login (Rajesh Kumar)');
      await tester.ensureVisible(demoButton);
      await tester.tap(demoButton);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      final controller = Get.find<AuthController>();
      expect(controller.emailController.text, equals('demo@fieldserv.com'));
      expect(controller.passwordController.text, equals('demo123'));
    });
  });
}
