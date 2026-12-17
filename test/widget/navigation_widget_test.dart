import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/features/customers/views/customers_view.dart';
import 'package:field_service/features/dashboard/views/dashboard_view.dart';
import 'package:field_service/features/jobs/views/jobs_view.dart';
import 'package:field_service/features/map/views/map_view.dart';
import 'package:field_service/features/navigation/bindings/navigation_binding.dart';
import 'package:field_service/features/navigation/controllers/main_navigation_controller.dart';
import 'package:field_service/features/navigation/views/main_navigation_screen.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
    NavigationBinding().dependencies();
  });

  group('MainNavigationScreen Widget Tests', () {
    testWidgets('renders all 5 bottom navigation destinations and Home/Dashboard', (WidgetTester tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: MainNavigationScreen(),
        ),
      );

      final navBar = find.byType(NavigationBar);
      expect(find.descendant(of: navBar, matching: find.text('Home')), findsOneWidget);
      expect(find.descendant(of: navBar, matching: find.text('Jobs')), findsOneWidget);
      expect(find.descendant(of: navBar, matching: find.text('Map')), findsOneWidget);
      expect(find.descendant(of: navBar, matching: find.text('Customers')), findsOneWidget);
      expect(find.descendant(of: navBar, matching: find.text('More')), findsOneWidget);
      expect(find.byType(DashboardView), findsOneWidget);
    });

    testWidgets('tapping Jobs destination switches tab view', (WidgetTester tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: MainNavigationScreen(),
        ),
      );

      final navBar = find.byType(NavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Jobs')));
      await tester.pumpAndSettle();

      final controller = Get.find<MainNavigationController>();
      expect(controller.currentIndex.value, equals(1));
      expect(find.byType(JobsView), findsOneWidget);
    });

    testWidgets('tapping Map destination switches tab view', (WidgetTester tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: MainNavigationScreen(),
        ),
      );

      final navBar = find.byType(NavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Map')));
      await tester.pumpAndSettle();

      final controller = Get.find<MainNavigationController>();
      expect(controller.currentIndex.value, equals(2));
      expect(find.byType(MapView), findsOneWidget);
    });

    testWidgets('tapping Customers destination switches tab view', (WidgetTester tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: MainNavigationScreen(),
        ),
      );

      final navBar = find.byType(NavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('Customers')));
      await tester.pumpAndSettle();

      final controller = Get.find<MainNavigationController>();
      expect(controller.currentIndex.value, equals(3));
      expect(find.byType(CustomersView), findsOneWidget);
    });

    testWidgets('tapping More destination switches tab view to More menu', (WidgetTester tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: MainNavigationScreen(),
        ),
      );

      final navBar = find.byType(NavigationBar);
      await tester.tap(find.descendant(of: navBar, matching: find.text('More')));
      await tester.pumpAndSettle();

      final controller = Get.find<MainNavigationController>();
      expect(controller.currentIndex.value, equals(4));
      expect(find.text('More Options'), findsOneWidget);
      expect(find.text('MODULE DIRECTORY'), findsOneWidget);
    });
  });
}

