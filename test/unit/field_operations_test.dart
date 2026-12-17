import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/features/dashboard/controllers/dashboard_controller.dart';
import 'package:field_service/features/attendance/controllers/attendance_controller.dart';
import 'package:field_service/features/jobs/controllers/jobs_controller.dart';
import 'package:field_service/features/job_details/controllers/job_details_controller.dart';
import 'package:field_service/core/mock_data/mock_models.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('DashboardController Tests', () {
    test('loads KPIs and technician info properly', () {
      final controller = Get.put(DashboardController());
      expect(controller.technician.value.name, equals('Rajesh Kumar'));
      expect(controller.pendingJobsCount.value, greaterThan(0));
      expect(controller.completedJobsCount.value, greaterThan(0));
      expect(controller.todayJobs, isNotEmpty);
    });

    test('togglePunchStatus alternates attendance punch state', () {
      final controller = Get.put(DashboardController());
      final initial = controller.isPunchedIn.value;
      controller.togglePunchStatus();
      expect(controller.isPunchedIn.value, equals(!initial));
    });
  });

  group('AttendanceController Tests', () {
    test('punch out updates working record and shifts status', () {
      final controller = Get.put(AttendanceController());
      expect(controller.isPunchedIn.value, isTrue);

      controller.punchOut();
      expect(controller.isPunchedIn.value, isFalse);
      expect(controller.punchOutTime.value, isNotNull);

      controller.punchIn();
      expect(controller.isPunchedIn.value, isTrue);
    });
  });

  group('JobsController Tests', () {
    test('loads 25 static demo jobs', () {
      final controller = Get.put(JobsController());
      expect(controller.allJobs.length, equals(25));
    });

    test('search filters jobs by title and customer', () {
      final controller = Get.put(JobsController());
      controller.onSearchChanged('Adani');
      expect(controller.filteredJobs, isNotEmpty);
      expect(controller.filteredJobs.first.customerName, contains('Adani'));
    });

    test('filtering by status returns matching subsets', () {
      final controller = Get.put(JobsController());
      controller.setFilter('Completed');
      for (var j in controller.filteredJobs) {
        expect(j.status, equals(JobStatus.completed));
      }
    });
  });

  group('JobDetailsController Tests', () {
    test('toggleChecklistItem updates checklist completion and status', () {
      final controller = Get.put(JobDetailsController());
      final initialItemState = controller.job.value.checklist.first.isCompleted;

      controller.toggleChecklistItem(0);
      expect(controller.job.value.checklist.first.isCompleted, equals(!initialItemState));
    });

    test('startJob transitions status to inProgress', () {
      final controller = Get.put(JobDetailsController());
      controller.startJob();
      expect(controller.job.value.status, equals(JobStatus.inProgress));
    });
  });
}
