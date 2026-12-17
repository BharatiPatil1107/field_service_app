import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class WorksheetsController extends GetxController {
  final serialNumberController = TextEditingController(text: 'SN-AHM-2026-884');
  final observationsController = TextEditingController(
    text: 'All refrigerant pressures operating within normal limits. Condenser coil washed and treated with corrosion inhibitor.',
  );
  final clientSignatoryController = TextEditingController(text: 'Pravin Patel');
  
  final isDraftSaved = false.obs;
  final isSubmitted = false.obs;
  final hasSignature = true.obs;
  final photoCount = 2.obs;

  late final Rx<JobModel> job;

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

  @override
  void onClose() {
    serialNumberController.dispose();
    observationsController.dispose();
    clientSignatoryController.dispose();
    super.onClose();
  }

  void addPhoto() {
    photoCount.value++;
    Helpers.showSuccess('Site photo attached (${photoCount.value} total)');
  }

  void clearSignature() {
    hasSignature.value = false;
  }

  void signTouch() {
    hasSignature.value = true;
  }

  void saveDraft() {
    isDraftSaved.value = true;
    Helpers.showInfo('Worksheet draft saved locally.');
  }

  void submitWorksheet() {
    if (clientSignatoryController.text.trim().isEmpty) {
      Helpers.showError('Client signatory name is required.');
      return;
    }
    if (!hasSignature.value) {
      Helpers.showError('Customer digital signature is required before submitting.');
      return;
    }

    isSubmitted.value = true;
    Helpers.showSuccess('Worksheet & digital report submitted successfully!');
    if (Get.context != null) {
      Get.back();
    }
  }
}
