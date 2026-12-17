import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../app/routes/app_routes.dart';

class MoreMenuController extends GetxController {
  final technician = MockDatabase.technicians.first.obs;

  Future<void> logout() async {
    final confirmed = await Helpers.showConfirmation(
      title: 'Sign Out',
      message: 'Are you sure you want to sign out of your technician account?',
      confirmText: 'Sign Out',
      confirmColor: Colors.red,
    );

    if (!confirmed) return;

    final storage = Get.find<StorageService>();
    await storage.write(AppConstants.storageKeyIsLoggedIn, false);
    await storage.remove(AppConstants.storageKeyUserId);
    if (Get.context != null) {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
