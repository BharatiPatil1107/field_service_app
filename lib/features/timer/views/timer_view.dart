import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/timer_controller.dart';

class TimerView extends GetView<TimerController> {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Timer & Timesheets'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Active Timer Card
          Obx(() {
            final isRunning = controller.isRunning.value;
            final isPaused = controller.isPaused.value;
            final job = controller.associatedJob.value;

            return AppCard(
              padding: AppSpacing.paddingXl,
              border: Border.all(
                color: isRunning ? AppColors.primary : AppColors.divider,
                width: 1.5,
              ),
              child: Column(
                children: [
                  if (job != null) ...[
                    Text(
                      job.title,
                      style: AppTextStyles.h4,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.gapV4,
                    Text(
                      job.customerName,
                      style: AppTextStyles.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.gapV24,
                  ],

                  // Digital Clock Display
                  Text(
                    controller.formattedTime,
                    style: AppTextStyles.h1.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: isRunning ? AppColors.primary : AppColors.textPrimary,
                      letterSpacing: 2.0,
                    ),
                  ),
                  AppSpacing.gapV8,
                  Text(
                    isRunning
                        ? (isPaused ? 'TIMER PAUSED' : 'TIMER RECORDING')
                        : 'READY TO START',
                    style: AppTextStyles.overline.copyWith(
                      color: isRunning
                          ? (isPaused ? AppColors.warning : AppColors.success)
                          : AppColors.textTertiary,
                    ),
                  ),
                  AppSpacing.gapV24,

                  // Timer Controls
                  if (!isRunning) ...[
                    AppButton(
                      label: 'Start Work Timer',
                      icon: Icons.play_arrow,
                      size: AppButtonSize.large,
                      isExpanded: true,
                      onPressed: controller.startTimer,
                    ),
                  ] else ...[
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: isPaused ? 'Resume' : 'Pause',
                            icon: isPaused ? Icons.play_arrow : Icons.pause,
                            variant: AppButtonVariant.secondary,
                            size: AppButtonSize.large,
                            onPressed: isPaused ? controller.resumeTimer : controller.pauseTimer,
                          ),
                        ),
                        AppSpacing.gapH12,
                        Expanded(
                          child: AppButton(
                            label: 'Stop & Save',
                            icon: Icons.stop,
                            variant: AppButtonVariant.danger,
                            size: AppButtonSize.large,
                            onPressed: controller.stopTimer,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          }),
          AppSpacing.gapV32,

          // Timesheet History Log
          Text('RECORDED TIMESHEETS', style: AppTextStyles.overline),
          AppSpacing.gapV12,
          Obx(
            () => Column(
              children: controller.timesheets.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    padding: AppSpacing.paddingLg,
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
                            Icons.history,
                            color: Theme.of(context).brightness == Brightness.dark
                                ? AppColors.primaryLight
                                : AppColors.primary,
                            size: 20,
                          ),
                        ),
                        AppSpacing.gapH16,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(entry.jobTitle, style: AppTextStyles.labelLarge),
                              AppSpacing.gapV4,
                              Text(entry.notes, style: AppTextStyles.bodySmall),
                              AppSpacing.gapV4,
                              Text(entry.date, style: AppTextStyles.caption),
                            ],
                          ),
                        ),
                        Text(
                          entry.duration,
                          style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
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
