import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Settings & Preferences'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Theme Preference Selector
          Text('APPEARANCE & THEME', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppCard(
            padding: AppSpacing.paddingLg,
            child: Column(
              children: [
                _buildThemeTile(ThemeMode.system, 'System Default', Icons.brightness_auto),
                const Divider(),
                _buildThemeTile(ThemeMode.light, 'Light Mode', Icons.light_mode),
                const Divider(),
                _buildThemeTile(ThemeMode.dark, 'Dark Mode', Icons.dark_mode),
              ],
            ),
          ),
          AppSpacing.gapV24,

          // Preferences Switches
          Text('PREFERENCES', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                Obx(
                  () => SwitchListTile(
                    title: const Text('Job Push Alerts'),
                    subtitle: const Text('Notify when dispatch updates assignments'),
                    value: controller.notificationsEnabled.value,
                    onChanged: controller.toggleNotifications,
                  ),
                ),
                const Divider(height: 1),
                Obx(
                  () => SwitchListTile(
                    title: const Text('Offline Local Sync'),
                    subtitle: const Text('Auto-save checklists and worksheets offline'),
                    value: controller.offlineSyncEnabled.value,
                    onChanged: controller.toggleOfflineSync,
                  ),
                ),
                const Divider(height: 1),
                Obx(
                  () => SwitchListTile(
                    title: const Text('High-Resolution Map Tiles'),
                    subtitle: const Text('Download detailed street geometry on map'),
                    value: controller.satelliteMapEnabled.value,
                    onChanged: controller.toggleSatelliteMap,
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.gapV24,

          // Cache & About
          Text('STORAGE & VERSION', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppCard(
            padding: AppSpacing.paddingLg,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('App Version'),
                    Text(
                      'v${AppConstants.appVersion}',
                      style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
                AppSpacing.gapV12,
                const Divider(),
                AppSpacing.gapV12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Local Data Storage'),
                    OutlinedButton(
                      onPressed: controller.clearLocalCache,
                      child: const Text('Clear Cache'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppSpacing.gapV32,
        ],
      ),
    );
  }

  Widget _buildThemeTile(ThemeMode mode, String title, IconData icon) {
    return Obx(() {
      final isSelected = controller.themeService.themeMode == mode;
      return ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary),
        title: Text(title, style: AppTextStyles.bodyMedium),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: AppColors.primary)
            : const Icon(Icons.circle_outlined, color: AppColors.divider),
        onTap: () => controller.setThemeMode(mode),
      );
    });
  }
}
