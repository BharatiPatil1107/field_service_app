import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../app/routes/app_routes.dart';

class MapViewController extends GetxController {
  final mapController = MapController();
  final currentCenter = const LatLng(23.0225, 72.5714).obs; // Ahmedabad Center
  final selectedFilter = 'All'.obs; // All, Jobs, Customers, Technicians
  final isListView = false.obs;
  final selectedJob = Rxn<JobModel>();

  final jobs = <JobModel>[].obs;
  final customers = <CustomerModel>[].obs;
  final technicians = <TechnicianModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    jobs.assignAll(MockDatabase.jobs);
    customers.assignAll(MockDatabase.customers);
    technicians.assignAll(MockDatabase.technicians);
  }

  void toggleViewMode() {
    isListView.value = !isListView.value;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void selectJob(JobModel job) {
    selectedJob.value = job;
    mapController.move(job.location, 14.5);
  }

  void recenter() {
    mapController.move(currentCenter.value, 12.0);
  }

  void zoomIn() {
    try {
      final currentZoom = mapController.camera.zoom;
      mapController.move(mapController.camera.center, (currentZoom + 1).clamp(3.0, 18.0));
    } catch (_) {}
  }

  void zoomOut() {
    try {
      final currentZoom = mapController.camera.zoom;
      mapController.move(mapController.camera.center, (currentZoom - 1).clamp(3.0, 18.0));
    } catch (_) {}
  }

  void openJobDetails(JobModel job) {
    Get.toNamed(AppRoutes.jobDetails, arguments: job);
  }
}
