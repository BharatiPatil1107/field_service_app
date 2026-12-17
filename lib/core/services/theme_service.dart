import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../constants/app_constants.dart';
import '../../app/theme/app_theme.dart';

class ThemeService extends GetxService {
  late final GetStorage _box;
  final _themeMode = ThemeMode.system.obs;

  static ThemeService get to => Get.find<ThemeService>();

  ThemeMode get themeMode => _themeMode.value;
  bool get isDarkMode => _themeMode.value == ThemeMode.dark;

  @override
  void onInit() {
    super.onInit();
    _box = GetStorage();
    _loadTheme();
  }

  void _loadTheme() {
    final stored = _box.read<String>(AppConstants.storageKeyThemeMode);
    switch (stored) {
      case 'light':
        _themeMode.value = ThemeMode.light;
        Get.changeTheme(AppTheme.lightTheme);
        break;
      case 'dark':
        _themeMode.value = ThemeMode.dark;
        Get.changeTheme(AppTheme.darkTheme);
        break;
      default:
        _themeMode.value = ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode.value = mode;
    String value;
    switch (mode) {
      case ThemeMode.light:
        value = 'light';
        Get.changeTheme(AppTheme.lightTheme);
        break;
      case ThemeMode.dark:
        value = 'dark';
        Get.changeTheme(AppTheme.darkTheme);
        break;
      case ThemeMode.system:
        value = 'system';
        break;
    }
    await _box.write(AppConstants.storageKeyThemeMode, value);
    Get.changeThemeMode(mode);
  }

  void toggleTheme() {
    if (_themeMode.value == ThemeMode.dark) {
      setThemeMode(ThemeMode.light);
    } else {
      setThemeMode(ThemeMode.dark);
    }
  }
}
