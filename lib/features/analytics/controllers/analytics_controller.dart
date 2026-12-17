import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';

class AnalyticsController extends GetxController {
  final selectedRange = 'This Month'.obs;
  final ranges = ['Today', 'This Week', 'This Month', 'Quarterly'];

  final totalJobsCount = 0.obs;
  final completedJobsCount = 0.obs;
  final pendingJobsCount = 0.obs;
  final overdueJobsCount = 0.obs;
  final completionRate = 0.0.obs;
  final totalReimbursements = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    calculateMetrics();
  }

  void setRange(String range) {
    selectedRange.value = range;
    calculateMetrics();
  }

  void calculateMetrics() {
    final jobs = MockDatabase.jobs;
    totalJobsCount.value = jobs.length;
    completedJobsCount.value = jobs.where((j) => j.status == JobStatus.completed).length;
    pendingJobsCount.value = jobs.where((j) => j.status == JobStatus.pending).length;
    overdueJobsCount.value = jobs.where((j) => j.status == JobStatus.overdue).length;

    if (totalJobsCount.value > 0) {
      completionRate.value = (completedJobsCount.value / totalJobsCount.value) * 100;
    }

    final expenses = MockDatabase.expenses;
    totalReimbursements.value = expenses
        .where((e) => e.status == 'Approved')
        .fold(0.0, (sum, e) => sum + e.amount);
  }
}
