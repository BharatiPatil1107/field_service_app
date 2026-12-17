import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/attendance_controller.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance & Time Tracker'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Live Status & Punch Card
          Obx(() {
            final punched = controller.isPunchedIn.value;
            return AppCard(
              padding: AppSpacing.paddingXl,
              border: Border.all(
                color: punched ? AppColors.success : AppColors.divider,
                width: 1.5,
              ),
              child: Column(
                children: [
                  StatusBadge(
                    label: punched ? 'ON DUTY • ACTIVE SHIFT' : 'OFF DUTY',
                    type: punched ? StatusType.success : StatusType.neutral,
                  ),
                  AppSpacing.gapV16,
                  Text(
                    punched ? controller.workingDuration.value : '-- : -- : --',
                    style: AppTextStyles.h1.copyWith(
                      color: punched ? AppColors.primary : AppColors.textSecondary,
                      letterSpacing: 1.0,
                    ),
                  ),
                  AppSpacing.gapV8,
                  Text(
                    punched
                        ? 'Punched In: ${controller.punchInTime.value}'
                        : 'Punch in to start recording your daily field hours',
                    style: AppTextStyles.bodySmall,
                  ),
                  AppSpacing.gapV24,
                  // Simulated GPS Location Indicator
                  Container(
                    padding: AppSpacing.paddingMd,
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: Theme.of(context).dividerColor),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, color: AppColors.primary, size: 20),
                        AppSpacing.gapH8,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Simulated GPS Location',
                                style: AppTextStyles.labelSmall,
                              ),
                              AppSpacing.gapV4,
                              Text(
                                controller.locationAddress.value,
                                style: AppTextStyles.bodySmall.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppSpacing.gapV24,
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Punch In',
                          icon: Icons.login_rounded,
                          variant: punched ? AppButtonVariant.secondary : AppButtonVariant.primary,
                          size: AppButtonSize.large,
                          onPressed: punched ? null : controller.punchIn,
                        ),
                      ),
                      AppSpacing.gapH12,
                      Expanded(
                        child: AppButton(
                          label: 'Punch Out',
                          icon: Icons.logout_rounded,
                          variant: punched ? AppButtonVariant.danger : AppButtonVariant.secondary,
                          size: AppButtonSize.large,
                          onPressed: punched ? controller.punchOut : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
          AppSpacing.gapV32,

          // Attendance History
          Text('ATTENDANCE LOG', style: AppTextStyles.overline),
          AppSpacing.gapV12,
          Obx(
            () => Column(
              children: controller.history.map((record) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    padding: AppSpacing.paddingLg,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: record.status == 'Present'
                                ? AppColors.successLight
                                : AppColors.warningLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            record.status == 'Present'
                                ? Icons.calendar_today_rounded
                                : Icons.access_time_rounded,
                            size: 20,
                            color: record.status == 'Present'
                                ? AppColors.success
                                : AppColors.warning,
                          ),
                        ),
                        AppSpacing.gapH16,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(record.date, style: AppTextStyles.labelLarge),
                              AppSpacing.gapV4,
                              Text(
                                record.locationName,
                                style: AppTextStyles.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              AppSpacing.gapV4,
                              Text(
                                'In: ${record.punchInTime} • Out: ${record.punchOutTime ?? 'Active'}',
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(record.workingHours, style: AppTextStyles.labelMedium),
                            AppSpacing.gapV4,
                            StatusBadge(
                              label: record.status,
                              type: record.status == 'Present'
                                  ? StatusType.success
                                  : StatusType.warning,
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
          AppSpacing.gapV24,
        ],
      ),
    );
  }
}
