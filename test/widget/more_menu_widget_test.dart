import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/features/authentication/controllers/auth_controller.dart';
import 'package:field_service/features/authentication/repositories/auth_repository.dart';
import 'package:field_service/features/more/controllers/more_menu_controller.dart';
import 'package:field_service/features/more/views/more_menu_screen.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
    Get.put<AuthRepository>(MockAuthRepository());
    Get.put(AuthController(authRepository: Get.find<AuthRepository>()));
    Get.put(MoreMenuController());
  });

  group('MoreMenuScreen Widget Tests', () {
    testWidgets('renders technician profile card and modules', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const GetMaterialApp(
          home: MoreMenuScreen(),
        ),
      );

      expect(find.text('Rajesh Kumar'), findsOneWidget);
      expect(find.text('Attendance'), findsOneWidget);
      expect(find.text('Routes'), findsOneWidget);
      expect(find.text('Expenses'), findsOneWidget);
      expect(find.text('Team'), findsOneWidget);
      expect(find.text('Analytics'), findsOneWidget);
      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Sign Out'), findsOneWidget);
    });

    testWidgets('tapping Sign Out opens confirmation dialog', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const GetMaterialApp(
          home: MoreMenuScreen(),
        ),
      );

      await tester.tap(find.text('Sign Out'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Sign Out'), findsWidgets);
      expect(find.text('Are you sure you want to sign out of your technician account?'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });
  });
}
