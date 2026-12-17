import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../app/routes/app_routes.dart';

class JobsController extends GetxController {
  final allJobs = <JobModel>[].obs;
  final filteredJobs = <JobModel>[].obs;
  
  final searchController = TextEditingController();
  final selectedFilter = 'All'.obs; // All, Today, Upcoming, Completed, Pending, Overdue
  final selectedPriority = 'All'.obs; // All, Low, Medium, High, Urgent
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    allJobs.assignAll(MockDatabase.jobs);
    applyFilters();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    applyFilters();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
    applyFilters();
  }

  void setPriority(String priority) {
    selectedPriority.value = priority;
    applyFilters();
  }

  void applyFilters() {
    List<JobModel> results = List.from(allJobs);

    // Filter by status/tab
    switch (selectedFilter.value) {
      case 'Today':
        results = results.where((j) => j.status == JobStatus.inProgress || j.technicianId == 'TECH001').toList();
        break;
      case 'Upcoming':
        results = results.where((j) => j.status == JobStatus.pending).toList();
        break;
      case 'Completed':
        results = results.where((j) => j.status == JobStatus.completed).toList();
        break;
      case 'Pending':
        results = results.where((j) => j.status == JobStatus.pending).toList();
        break;
      case 'Overdue':
        results = results.where((j) => j.status == JobStatus.overdue).toList();
        break;
    }

    // Filter by priority
    if (selectedPriority.value != 'All') {
      results = results.where((j) => j.priority.name.toLowerCase() == selectedPriority.value.toLowerCase()).toList();
    }

    // Filter by search query
    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      results = results.where((j) {
        return j.title.toLowerCase().contains(q) ||
            j.customerName.toLowerCase().contains(q) ||
            j.id.toLowerCase().contains(q) ||
            j.address.toLowerCase().contains(q);
      }).toList();
    }

    filteredJobs.assignAll(results);
  }

  void openJobDetails(JobModel job) {
    Get.toNamed(AppRoutes.jobDetails, arguments: job);
  }
}
