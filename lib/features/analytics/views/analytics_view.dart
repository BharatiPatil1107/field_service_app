import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/analytics_controller.dart';

class AnalyticsView extends GetView<AnalyticsController> {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Performance & Field Analytics'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Range Filter Dropdown
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('REPORTING PERIOD', style: AppTextStyles.overline),
              Obx(
                () => DropdownButton<String>(
                  value: controller.selectedRange.value,
                  items: controller.ranges.map((r) {
                    return DropdownMenuItem(value: r, child: Text(r, style: AppTextStyles.labelMedium));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) controller.setRange(val);
                  },
                ),
              ),
            ],
          ),
          AppSpacing.gapV12,

          // Completion Rate Highlight Card
          Obx(
            () => AppCard(
              padding: AppSpacing.paddingXl,
              color: AppColors.primary,
              child: Column(
                children: [
                  Text(
                    'Overall Job Completion Rate',
                    style: AppTextStyles.bodyMedium.copyWith(color: Colors.white70),
                  ),
                  AppSpacing.gapV8,
                  Text(
                    '${controller.completionRate.value.toStringAsFixed(1)}%',
                    style: AppTextStyles.h1.copyWith(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  AppSpacing.gapV8,
                  Text(
                    '${controller.completedJobsCount.value} of ${controller.totalJobsCount.value} assigned work orders closed',
                    style: AppTextStyles.caption.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          AppSpacing.gapV24,

          // KPI Metric Grid
          Text('KEY PERFORMANCE INDICATORS', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: AppCard(
                    padding: AppSpacing.paddingLg,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.work, color: AppColors.primary, size: 22),
                        AppSpacing.gapV12,
                        Text('${controller.totalJobsCount.value}', style: AppTextStyles.h3),
                        AppSpacing.gapV4,
                        Text('Total Jobs', style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                ),
                AppSpacing.gapH8,
                Expanded(
                  child: AppCard(
                    padding: AppSpacing.paddingLg,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.speed, color: AppColors.success, size: 22),
                        AppSpacing.gapV12,
                        Text('42 mins', style: AppTextStyles.h3),
                        AppSpacing.gapV4,
                        Text('Avg Response Time', style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                ),
                AppSpacing.gapH8,
                Expanded(
                  child: AppCard(
                    padding: AppSpacing.paddingLg,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.currency_rupee, color: AppColors.warning, size: 22),
                        AppSpacing.gapV12,
                        Text('₹${controller.totalReimbursements.value.toStringAsFixed(0)}', style: AppTextStyles.h3),
                        AppSpacing.gapV4,
                        Text('Reimbursed', style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.gapV24,

          // Weekly Workload Distribution Visual Bar
          Text('WEEKLY COMPLETION DISTRIBUTION', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppCard(
            padding: AppSpacing.paddingLg,
            child: Column(
              children: [
                _buildBarRow(context, 'Mon', 0.8, '8 Jobs'),
                AppSpacing.gapV8,
                _buildBarRow(context, 'Tue', 0.6, '6 Jobs'),
                AppSpacing.gapV8,
                _buildBarRow(context, 'Wed', 0.9, '9 Jobs'),
                AppSpacing.gapV8,
                _buildBarRow(context, 'Thu', 0.7, '7 Jobs'),
                AppSpacing.gapV8,
                _buildBarRow(context, 'Fri', 0.85, '8 Jobs'),
              ],
            ),
          ),
          AppSpacing.gapV32,
        ],
      ),
    );
  }

  Widget _buildBarRow(BuildContext context, String day, double ratio, String label) {
    return Row(
      children: [
        SizedBox(width: 32, child: Text(day, style: AppTextStyles.labelMedium)),
        AppSpacing.gapH8,
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 14,
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.primarySurfaceDark
                  : AppColors.primarySurface,
              color: AppColors.primary,
            ),
          ),
        ),
        AppSpacing.gapH12,
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
