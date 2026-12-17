import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class VisitsController extends GetxController {
  final customerIdController = ''.obs;
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final notesController = TextEditingController();
  final selectedPriority = JobPriority.medium.obs;
  
  final customers = <CustomerModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    customers.assignAll(MockDatabase.customers);
    if (customers.isNotEmpty) {
      customerIdController.value = customers.first.id;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    notesController.dispose();
    super.onClose();
  }

  void setPriority(JobPriority priority) {
    selectedPriority.value = priority;
  }

  void createQuickVisit() {
    if (titleController.text.trim().isEmpty) {
      Helpers.showError('Job title is required.');
      return;
    }

    final cust = customers.firstWhere(
      (c) => c.id == customerIdController.value,
      orElse: () => customers.first,
    );

    final newJob = JobModel(
      id: 'JOB-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      title: titleController.text.trim(),
      description: descriptionController.text.trim().isNotEmpty
          ? descriptionController.text.trim()
          : 'Ad-hoc field visit dispatched on-site.',
      customerId: cust.id,
      customerName: cust.companyName,
      customerPhone: cust.phone,
      address: '${cust.address}, ${cust.city}',
      location: cust.location,
      technicianId: 'TECH001',
      technicianName: 'Rajesh Kumar',
      scheduledDate: DateTime.now(),
      scheduledTime: 'Now / Immediate',
      status: JobStatus.inProgress,
      priority: selectedPriority.value,
      checklist: [
        ChecklistItem(id: 'chk-adhoc-1', title: 'Initial fault diagnostics on site', isCompleted: false),
        ChecklistItem(id: 'chk-adhoc-2', title: 'Customer signature & worksheet confirmation', isCompleted: false),
      ],
      notes: notesController.text.trim(),
      estimatedCost: 2500.0,
      estimatedDurationMinutes: 60,
    );

    MockDatabase.jobs.insert(0, newJob);
    Helpers.showSuccess('Ad-hoc visit "${newJob.title}" created successfully!');
    if (Get.context != null) {
      Get.back();
    }
  }
}
