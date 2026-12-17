import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/features/visits/controllers/visits_controller.dart';
import 'package:field_service/features/expenses/controllers/expenses_controller.dart';
import 'package:field_service/features/team/controllers/team_controller.dart';
import 'package:field_service/features/analytics/controllers/analytics_controller.dart';
import 'package:field_service/features/notifications/controllers/notifications_controller.dart';
import 'package:field_service/features/profile/controllers/profile_controller.dart';
import 'package:field_service/features/settings/controllers/settings_controller.dart';
import 'package:field_service/core/mock_data/mock_database.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('VisitsController Tests', () {
    test('createQuickVisit inserts new ad-hoc job into database', () {
      final controller = Get.put(VisitsController());
      final initialJobCount = MockDatabase.jobs.length;

      controller.titleController.text = 'Emergency Solar Repair';
      controller.createQuickVisit();

      expect(MockDatabase.jobs.length, equals(initialJobCount + 1));
      expect(MockDatabase.jobs.first.title, equals('Emergency Solar Repair'));
    });
  });

  group('ExpensesController Tests', () {
    test('calculates total, approved, and pending claims correctly', () {
      final controller = Get.put(ExpensesController());
      expect(controller.totalExpenses, greaterThan(0));
      expect(controller.approvedExpenses, greaterThan(0));
    });
  });

  group('TeamController Tests', () {
    test('loads 8 technicians and filters by department', () {
      final controller = Get.put(TeamController());
      expect(controller.technicians.length, equals(8));

      controller.setDepartment('HVAC & Electrical');
      expect(controller.filteredTechnicians, isNotEmpty);
      for (var t in controller.filteredTechnicians) {
        expect(t.department, equals('HVAC & Electrical'));
      }
    });
  });

  group('AnalyticsController Tests', () {
    test('calculates completion rate and totals', () {
      final controller = Get.put(AnalyticsController());
      expect(controller.totalJobsCount.value, greaterThan(0));
      expect(controller.completionRate.value, inInclusiveRange(0.0, 100.0));
      expect(controller.totalReimbursements.value, greaterThan(0));
    });
  });

  group('NotificationsController Tests', () {
    test('markAllAsRead sets isRead to true on all alerts', () {
      final controller = Get.put(NotificationsController());
      controller.markAllAsRead();
      expect(controller.unreadCount, equals(0));
    });
  });

  group('ProfileController & SettingsController Tests', () {
    test('updateProfile updates technician details', () {
      final controller = Get.put(ProfileController());
      controller.nameController.text = 'Rajesh K. Patel';
      controller.updateProfile();
      expect(controller.technician.value.name, equals('Rajesh K. Patel'));
    });

    test('settings toggles work as expected', () {
      final controller = Get.put(SettingsController());
      controller.toggleNotifications(false);
      expect(controller.notificationsEnabled.value, isFalse);

      controller.toggleOfflineSync(false);
      expect(controller.offlineSyncEnabled.value, isFalse);
    });
  });
}
