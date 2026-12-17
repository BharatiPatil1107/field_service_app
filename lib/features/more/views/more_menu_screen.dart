import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/more_menu_controller.dart';

class MoreMenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String route;

  const MoreMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.route,
  });
}

class MoreMenuScreen extends GetView<MoreMenuController> {
  const MoreMenuScreen({super.key});

  static const List<MoreMenuItem> menuItems = [
    MoreMenuItem(
      icon: Icons.access_time_rounded,
      title: 'Attendance',
      subtitle: 'Punch In/Out, GPS & history',
      route: AppRoutes.attendance,
    ),
    MoreMenuItem(
      icon: Icons.alt_route_rounded,
      title: 'Routes',
      subtitle: 'Daily stop sequences & maps',
      route: AppRoutes.routes,
    ),
    MoreMenuItem(
      icon: Icons.receipt_long_rounded,
      title: 'Expenses',
      subtitle: 'Fuel, travel claims & receipts',
      route: AppRoutes.expenses,
    ),
    MoreMenuItem(
      icon: Icons.groups_rounded,
      title: 'Team',
      subtitle: 'Technicians list & dispatch',
      route: AppRoutes.team,
    ),
    MoreMenuItem(
      icon: Icons.bar_chart_rounded,
      title: 'Analytics',
      subtitle: 'Productivity & completion stats',
      route: AppRoutes.analytics,
    ),
    MoreMenuItem(
      icon: Icons.notifications_outlined,
      title: 'Notifications',
      subtitle: 'Job updates & urgent alerts',
      route: AppRoutes.notifications,
    ),
    MoreMenuItem(
      icon: Icons.person_outline_rounded,
      title: 'Profile',
      subtitle: 'Personal details & certifications',
      route: AppRoutes.profile,
    ),
    MoreMenuItem(
      icon: Icons.settings_outlined,
      title: 'Settings',
      subtitle: 'Theme, sync & preferences',
      route: AppRoutes.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('More Options'),
        elevation: 0,
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Technician Profile Card Header
          Obx(() {
            final user = controller.technician.value;
            return AppCard(
              padding: AppSpacing.paddingLg,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.primarySurfaceDark
                        : AppColors.primarySurface,
                    child: Text(
                      user.name.split(' ').map((e) => e[0]).take(2).join(),
                      style: AppTextStyles.h4.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primaryLight
                            : AppColors.primary,
                      ),
                    ),
                  ),
                  AppSpacing.gapH16,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.name, style: AppTextStyles.h4),
                        AppSpacing.gapV4,
                        Text(
                          user.designation,
                          style: AppTextStyles.bodySmall,
                        ),
                        AppSpacing.gapV4,
                        const StatusBadge(
                          label: 'Active • Ahmedabad Unit',
                          type: StatusType.success,
                          small: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          AppSpacing.gapV24,

          // Section Title
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              'MODULE DIRECTORY',
              style: AppTextStyles.overline,
            ),
          ),

          // Menu Items List
          ...menuItems.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                onTap: () => Get.toNamed(item.route),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primarySurfaceDark
                            : AppColors.primarySurface,
                        borderRadius: AppSpacing.borderRadiusMd,
                      ),
                      child: Icon(
                        item.icon,
                        size: 22,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primaryLight
                            : AppColors.primary,
                      ),
                    ),
                    AppSpacing.gapH16,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: AppTextStyles.labelLarge),
                          AppSpacing.gapV4,
                          Text(
                            item.subtitle,
                            style: AppTextStyles.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: AppColors.textTertiary,
                    ),
                  ],
                ),
              ),
            );
          }),

          AppSpacing.gapV16,

          // Logout Action Tile
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            color: AppColors.errorLight.withValues(alpha: 0.4),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
            onTap: controller.logout,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.errorLight,
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    size: 22,
                    color: AppColors.error,
                  ),
                ),
                AppSpacing.gapH16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sign Out',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                      AppSpacing.gapV4,
                      Text(
                        'End current technician session',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.error.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.error,
                ),
              ],
            ),
          ),
          AppSpacing.gapV32,
        ],
      ),
    );
  }
}
