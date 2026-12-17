import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../app/routes/app_routes.dart';

class DashboardController extends GetxController {
  final technician = MockDatabase.technicians.first.obs;
  final isPunchedIn = true.obs;
  final activeWorkingHours = '3h 42m'.obs;
  
  final pendingJobsCount = 0.obs;
  final completedJobsCount = 0.obs;
  final overdueJobsCount = 0.obs;
  final todayJobs = <JobModel>[].obs;
  final nextJob = Rxn<JobModel>();

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  void loadDashboardData() {
    final allJobs = MockDatabase.jobs;
    pendingJobsCount.value = allJobs.where((j) => j.status == JobStatus.pending).length;
    completedJobsCount.value = allJobs.where((j) => j.status == JobStatus.completed).length;
    overdueJobsCount.value = allJobs.where((j) => j.status == JobStatus.overdue).length;

    // Filter today's jobs for Rajesh Kumar (TECH001)
    final myJobs = allJobs.where((j) => j.technicianId == 'TECH001').toList();
    todayJobs.assignAll(myJobs.take(3));
    
    // Find next pending or inProgress job
    final upcoming = myJobs.where((j) => j.status == JobStatus.pending || j.status == JobStatus.inProgress);
    if (upcoming.isNotEmpty) {
      nextJob.value = upcoming.first;
    }
  }

  void togglePunchStatus() {
    isPunchedIn.value = !isPunchedIn.value;
  }

  void openJobDetails(JobModel job) {
    Get.toNamed(AppRoutes.jobDetails, arguments: job);
  }
}
