import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/job_details_controller.dart';

class JobDetailsView extends GetView<JobDetailsController> {
  const JobDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.job.value.id)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        final job = controller.job.value;
        final isCompleted = job.status == JobStatus.completed;
        final isInProgress = job.status == JobStatus.inProgress;

        return ListView(
          padding: AppSpacing.screenPadding,
          children: [
            // Status and Title Header Card
            AppCard(
              padding: AppSpacing.paddingLg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StatusBadge(
                        label: job.priority.name.toUpperCase(),
                        type: job.priority == JobPriority.urgent
                            ? StatusType.error
                            : StatusType.warning,
                      ),
                      StatusBadge(
                        label: job.status.name.toUpperCase(),
                        type: isCompleted
                            ? StatusType.success
                            : (isInProgress ? StatusType.warning : StatusType.info),
                      ),
                    ],
                  ),
                  AppSpacing.gapV16,
                  Text(job.title, style: AppTextStyles.h3),
                  AppSpacing.gapV8,
                  Text(
                    job.description,
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            AppSpacing.gapV16,

            // Customer Contact & Location
            AppCard(
              padding: AppSpacing.paddingLg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CUSTOMER & LOCATION', style: AppTextStyles.overline),
                  AppSpacing.gapV12,
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primarySurfaceDark
                            : AppColors.primarySurface,
                        child: Icon(
                          Icons.business,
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
                            Text(job.customerName, style: AppTextStyles.h4),
                            AppSpacing.gapV4,
                            Text(job.customerPhone, style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapV12,
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 18, color: AppColors.primary),
                      AppSpacing.gapH8,
                      Expanded(
                        child: Text(
                          job.address,
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSpacing.gapV16,

            // Quick Operational Tools (Timer, Worksheet, Materials)
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Timer',
                    icon: Icons.timer,
                    variant: AppButtonVariant.outline,
                    onPressed: controller.openTimer,
                  ),
                ),
                AppSpacing.gapH8,
                Expanded(
                  child: AppButton(
                    label: 'Worksheet',
                    icon: Icons.assignment,
                    variant: AppButtonVariant.outline,
                    onPressed: controller.openWorksheet,
                  ),
                ),
                AppSpacing.gapH8,
                Expanded(
                  child: AppButton(
                    label: 'Materials',
                    icon: Icons.inventory_2,
                    variant: AppButtonVariant.outline,
                    onPressed: controller.openMaterials,
                  ),
                ),
              ],
            ),
            AppSpacing.gapV24,

            // Checklist Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('TASK CHECKLIST', style: AppTextStyles.overline),
                Text(
                  '${job.checklist.where((c) => c.isCompleted).length} of ${job.checklist.length} done',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
            AppSpacing.gapV8,
            ...job.checklist.asMap().entries.map((entry) {
              final idx = entry.key;
              final item = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: CheckboxListTile(
                    title: Text(
                      item.title,
                      style: TextStyle(
                        decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                        color: item.isCompleted ? AppColors.textTertiary : AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    value: item.isCompleted,
                    activeColor: AppColors.primary,
                    onChanged: isCompleted ? null : (_) => controller.toggleChecklistItem(idx),
                  ),
                ),
              );
            }),

            AppSpacing.gapV24,

            // Workflow Action Buttons
            if (!isCompleted) ...[
              if (!isInProgress)
                AppButton(
                  label: 'Start Job',
                  icon: Icons.play_arrow,
                  size: AppButtonSize.large,
                  isExpanded: true,
                  onPressed: controller.startJob,
                )
              else ...[
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Pause Job',
                        icon: Icons.pause,
                        variant: AppButtonVariant.secondary,
                        size: AppButtonSize.large,
                        onPressed: controller.pauseJob,
                      ),
                    ),
                    AppSpacing.gapH12,
                    Expanded(
                      child: AppButton(
                        label: 'Complete Job',
                        icon: Icons.check,
                        size: AppButtonSize.large,
                        onPressed: controller.completeJob,
                      ),
                    ),
                  ],
                ),
              ],
            ] else ...[
              Container(
                padding: AppSpacing.paddingLg,
                decoration: BoxDecoration(
                  color: AppColors.successLight,
                  borderRadius: AppSpacing.borderRadiusMd,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: AppColors.success),
                    SizedBox(width: 8),
                    Text(
                      'Job Completed and Verified',
                      style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
            AppSpacing.gapV32,
          ],
        );
      }),
    );
  }
}
