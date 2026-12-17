import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/app/routes/app_routes.dart';
import 'package:field_service/app/routes/app_pages.dart';

void main() {
  group('Routing Tests', () {
    test('initial route is splash', () {
      expect(AppPages.initial, equals(AppRoutes.splash));
    });

    test('required routes are configured in AppPages', () {
      final routeNames = AppPages.routes.map((page) => page.name).toList();

      expect(routeNames, contains(AppRoutes.splash));
      expect(routeNames, contains(AppRoutes.login));
      expect(routeNames, contains(AppRoutes.home));
    });

    test('AppRoutes constants match expected path patterns', () {
      expect(AppRoutes.splash, equals('/splash'));
      expect(AppRoutes.login, equals('/login'));
      expect(AppRoutes.home, equals('/home'));
      expect(AppRoutes.jobs, equals('/jobs'));
      expect(AppRoutes.map, equals('/map'));
      expect(AppRoutes.customers, equals('/customers'));
      expect(AppRoutes.attendance, equals('/attendance'));
      expect(AppRoutes.expenses, equals('/expenses'));
      expect(AppRoutes.team, equals('/team'));
      expect(AppRoutes.analytics, equals('/analytics'));
      expect(AppRoutes.notifications, equals('/notifications'));
      expect(AppRoutes.profile, equals('/profile'));
      expect(AppRoutes.settings, equals('/settings'));
    });
  });
}
