import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';
import '../../../app/routes/app_routes.dart';

class JobDetailsController extends GetxController {
  late final Rx<JobModel> job;
  final notesController = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is JobModel) {
      job = args.obs;
    } else {
      job = MockDatabase.jobs.first.obs;
    }
  }

  void toggleChecklistItem(int index) {
    final updatedList = List<ChecklistItem>.from(job.value.checklist);
    updatedList[index] = updatedList[index].copyWith(
      isCompleted: !updatedList[index].isCompleted,
    );
    job.value = job.value.copyWith(checklist: updatedList);
    _syncWithDatabase();
  }

  void startJob() {
    job.value = job.value.copyWith(status: JobStatus.inProgress);
    _syncWithDatabase();
    Helpers.showSuccess('Job started! You can now launch the timer or complete tasks.');
  }

  void pauseJob() {
    job.value = job.value.copyWith(status: JobStatus.pending);
    _syncWithDatabase();
    Helpers.showInfo('Job paused.');
  }

  void completeJob() {
    // Check if all checklist items are completed
    final uncompleted = job.value.checklist.where((c) => !c.isCompleted).length;
    if (uncompleted > 0) {
      Helpers.showWarning('Please complete all $uncompleted remaining checklist items before closing this job.');
      return;
    }

    job.value = job.value.copyWith(status: JobStatus.completed);
    _syncWithDatabase();
    Helpers.showSuccess('Job marked as COMPLETED! Great work.');
  }

  void _syncWithDatabase() {
    final idx = MockDatabase.jobs.indexWhere((j) => j.id == job.value.id);
    if (idx != -1) {
      MockDatabase.jobs[idx] = job.value;
    }
  }

  void openTimer() {
    Get.toNamed(AppRoutes.timer, arguments: job.value);
  }

  void openWorksheet() {
    Get.toNamed(AppRoutes.worksheets, arguments: job.value);
  }

  void openMaterials() {
    Get.toNamed(AppRoutes.materials, arguments: job.value);
  }
}
