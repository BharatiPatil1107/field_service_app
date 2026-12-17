import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../navigation/controllers/main_navigation_controller.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.isRegistered<MainNavigationController>()
        ? Get.find<MainNavigationController>()
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'FieldServ Pro',
          style: AppTextStyles.h4.copyWith(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.primaryLight
                : AppColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Get.toNamed(AppRoutes.notifications),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => controller.loadDashboardData(),
        child: ListView(
          padding: AppSpacing.screenPadding,
          children: [
            // Technician Greeting & Attendance Quick Card
            Obx(() {
              final tech = controller.technician.value;
              final punched = controller.isPunchedIn.value;

              return AppCard(
                padding: AppSpacing.paddingLg,
                color: AppColors.primarySurface.withValues(alpha: 0.4),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: AppColors.primary,
                          child: Text(
                            tech.name.split(' ').map((e) => e[0]).take(2).join(),
                            style: AppTextStyles.h4.copyWith(color: Colors.white),
                          ),
                        ),
                        AppSpacing.gapH16,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(tech.name, style: AppTextStyles.h4),
                              AppSpacing.gapV4,
                              Text(
                                '${tech.designation} • Ahmedabad Unit',
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: punched ? 'Punched In' : 'Punched Out',
                          type: punched ? StatusType.success : StatusType.neutral,
                          small: true,
                        ),
                      ],
                    ),
                    AppSpacing.gapV16,
                    const Divider(),
                    AppSpacing.gapV12,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(Icons.timer_outlined, size: 18, color: AppColors.primary),
                              AppSpacing.gapH8,
                              Flexible(
                                child: Text(
                                  punched ? 'Shift Time: ${controller.activeWorkingHours.value}' : 'Shift Stopped',
                                  style: AppTextStyles.labelMedium,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () => Get.toNamed(AppRoutes.attendance),
                          child: const Text('Manage Attendance'),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
            AppSpacing.gapV24,

            // KPI Metrics Row (Pending, Completed, Overdue)
            Text('JOB OVERVIEW', style: AppTextStyles.overline),
            AppSpacing.gapV8,
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: AppCard(
                      padding: AppSpacing.paddingMd,
                      onTap: () => navController?.changeTab(1),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(Icons.pending_actions, color: AppColors.warning, size: 20),
                              Text(
                                '${controller.pendingJobsCount.value}',
                                style: AppTextStyles.h3.copyWith(color: AppColors.warning),
                              ),
                            ],
                          ),
                          AppSpacing.gapV8,
                          Text('Pending', style: AppTextStyles.labelSmall),
                        ],
                      ),
                    ),
                  ),
                  AppSpacing.gapH8,
                  Expanded(
                    child: AppCard(
                      padding: AppSpacing.paddingMd,
                      onTap: () => navController?.changeTab(1),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(Icons.check_circle_outline, color: AppColors.success, size: 20),
                              Text(
                                '${controller.completedJobsCount.value}',
                                style: AppTextStyles.h3.copyWith(color: AppColors.success),
                              ),
                            ],
                          ),
                          AppSpacing.gapV8,
                          Text('Completed', style: AppTextStyles.labelSmall),
                        ],
                      ),
                    ),
                  ),
                  AppSpacing.gapH8,
                  Expanded(
                    child: AppCard(
                      padding: AppSpacing.paddingMd,
                      onTap: () => navController?.changeTab(1),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(Icons.warning_amber_rounded, color: AppColors.error, size: 20),
                              Text(
                                '${controller.overdueJobsCount.value}',
                                style: AppTextStyles.h3.copyWith(color: AppColors.error),
                              ),
                            ],
                          ),
                          AppSpacing.gapV8,
                          Text('Overdue', style: AppTextStyles.labelSmall),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.gapV24,

            // Next Job Highlight Card
            Obx(() {
              final next = controller.nextJob.value;
              if (next == null) return const SizedBox.shrink();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('NEXT ASSIGNMENT', style: AppTextStyles.overline),
                  AppSpacing.gapV8,
                  AppCard(
                    padding: AppSpacing.paddingLg,
                    border: Border.all(color: AppColors.primary, width: 1.2),
                    onTap: () => controller.openJobDetails(next),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StatusBadge(
                              label: next.priority.name.toUpperCase(),
                              type: next.priority == JobPriority.urgent
                                  ? StatusType.error
                                  : StatusType.warning,
                              small: true,
                            ),
                            Text(
                              next.scheduledTime,
                              style: AppTextStyles.labelMedium.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.gapV12,
                        Text(next.title, style: AppTextStyles.h4),
                        AppSpacing.gapV4,
                        Text(
                          next.customerName,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        AppSpacing.gapV4,
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textTertiary),
                            AppSpacing.gapH4,
                            Expanded(
                              child: Text(
                                next.address,
                                style: AppTextStyles.bodySmall,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.gapV16,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${next.checklist.where((c) => c.isCompleted).length}/${next.checklist.length} checklist items done',
                              style: AppTextStyles.caption,
                            ),
                            const Row(
                              children: [
                                Text('Start Job', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                                Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.primary),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  AppSpacing.gapV24,
                ],
              );
            }),

            // Quick Actions Matrix
            Text('QUICK OPERATIONS', style: AppTextStyles.overline),
            AppSpacing.gapV8,
            Row(
              children: [
                Expanded(
                  child: AppCard(
                    onTap: () => Get.toNamed(AppRoutes.visits),
                    padding: AppSpacing.paddingMd,
                    child: Column(
                      children: [
                        const Icon(Icons.add_task, color: AppColors.primary, size: 28),
                        AppSpacing.gapV8,
                        Text('Quick Visit', style: AppTextStyles.labelMedium),
                      ],
                    ),
                  ),
                ),
                AppSpacing.gapH8,
                Expanded(
                  child: AppCard(
                    onTap: () => Get.toNamed(AppRoutes.routes),
                    padding: AppSpacing.paddingMd,
                    child: Column(
                      children: [
                        const Icon(Icons.alt_route, color: AppColors.primary, size: 28),
                        AppSpacing.gapV8,
                        Text('Routes', style: AppTextStyles.labelMedium),
                      ],
                    ),
                  ),
                ),
                AppSpacing.gapH8,
                Expanded(
                  child: AppCard(
                    onTap: () => Get.toNamed(AppRoutes.expenses),
                    padding: AppSpacing.paddingMd,
                    child: Column(
                      children: [
                        const Icon(Icons.receipt_long, color: AppColors.primary, size: 28),
                        AppSpacing.gapV8,
                        Text('Log Expense', style: AppTextStyles.labelMedium),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            AppSpacing.gapV24,

            // Today's Scheduled Jobs List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("TODAY'S SCHEDULE", style: AppTextStyles.overline),
                TextButton(
                  onPressed: () => navController?.changeTab(1),
                  child: const Text('View All Jobs'),
                ),
              ],
            ),
            AppSpacing.gapV8,
            Obx(
              () => Column(
                children: controller.todayJobs.map((job) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      padding: AppSpacing.paddingLg,
                      onTap: () => controller.openJobDetails(job),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: job.status == JobStatus.inProgress
                                  ? (Theme.of(context).brightness == Brightness.dark
                                      ? AppColors.primary.withValues(alpha: 0.2)
                                      : AppColors.primarySurface)
                                  : Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: AppSpacing.borderRadiusMd,
                            ),
                            child: Icon(
                              job.status == JobStatus.completed
                                  ? Icons.check_circle
                                  : Icons.access_time_filled,
                              color: job.status == JobStatus.completed
                                  ? AppColors.success
                                  : AppColors.primary,
                              size: 22,
                            ),
                          ),
                          AppSpacing.gapH16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(job.title, style: AppTextStyles.labelLarge),
                                AppSpacing.gapV4,
                                Text(job.customerName, style: AppTextStyles.bodySmall),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(job.scheduledTime, style: AppTextStyles.labelMedium),
                              AppSpacing.gapV4,
                              StatusBadge(
                                label: job.status.name.toUpperCase(),
                                type: job.status == JobStatus.completed
                                    ? StatusType.success
                                    : (job.status == JobStatus.inProgress
                                        ? StatusType.warning
                                        : StatusType.info),
                                small: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            AppSpacing.gapV32,
          ],
        ),
      ),
    );
  }
}
