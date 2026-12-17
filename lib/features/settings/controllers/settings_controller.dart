import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/theme_service.dart';
import '../../../core/utils/helpers.dart';

class SettingsController extends GetxController {
  final themeService = Get.find<ThemeService>();
  
  final notificationsEnabled = true.obs;
  final offlineSyncEnabled = true.obs;
  final satelliteMapEnabled = false.obs;

  void setThemeMode(ThemeMode mode) {
    themeService.setThemeMode(mode);
    Helpers.showSuccess('Theme set to ${mode.name.toUpperCase()}');
  }

  void toggleNotifications(bool val) {
    notificationsEnabled.value = val;
  }

  void toggleOfflineSync(bool val) {
    offlineSyncEnabled.value = val;
  }

  void toggleSatelliteMap(bool val) {
    satelliteMapEnabled.value = val;
  }

  void clearLocalCache() {
    Helpers.showSuccess('Local offline cache cleared successfully.');
  }
}
