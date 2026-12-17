import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/customer_details_controller.dart';

class CustomerDetailsView extends GetView<CustomerDetailsController> {
  const CustomerDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.customer.value.companyName)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        final cust = controller.customer.value;

        return ListView(
          padding: AppSpacing.screenPadding,
          children: [
            // Profile Card
            AppCard(
              padding: AppSpacing.paddingLg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primarySurfaceDark
                            : AppColors.primarySurface,
                        child: Text(
                          cust.name.split(' ').map((e) => e[0]).take(2).join(),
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
                            Text(cust.companyName, style: AppTextStyles.h4),
                            AppSpacing.gapV4,
                            Text('Primary Contact: ${cust.name}', style: AppTextStyles.bodyMedium),
                            AppSpacing.gapV4,
                            StatusBadge(
                              label: cust.customerType,
                              type: StatusType.info,
                              small: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapV24,
                  // Quick Action Buttons (Call, Email, Map)
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Call',
                          icon: Icons.phone,
                          variant: AppButtonVariant.secondary,
                          onPressed: controller.makePhoneCall,
                        ),
                      ),
                      AppSpacing.gapH8,
                      Expanded(
                        child: AppButton(
                          label: 'Email',
                          icon: Icons.email,
                          variant: AppButtonVariant.secondary,
                          onPressed: controller.sendEmail,
                        ),
                      ),
                      AppSpacing.gapH8,
                      Expanded(
                        child: AppButton(
                          label: 'Directions',
                          icon: Icons.directions,
                          variant: AppButtonVariant.outline,
                          onPressed: controller.openDirections,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSpacing.gapV16,

            // Address & Location
            AppCard(
              padding: AppSpacing.paddingLg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LOCATION & NOTES', style: AppTextStyles.overline),
                  AppSpacing.gapV12,
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 20, color: AppColors.primary),
                      AppSpacing.gapH8,
                      Expanded(
                        child: Text(
                          '${cust.address}, ${cust.city}',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  if (cust.notes.isNotEmpty) ...[
                    AppSpacing.gapV12,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline, size: 20, color: AppColors.textTertiary),
                        AppSpacing.gapH8,
                        Expanded(
                          child: Text(
                            cust.notes,
                            style: AppTextStyles.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            AppSpacing.gapV24,

            // Associated Work Orders / Job History
            Text('JOB HISTORY & WORK ORDERS', style: AppTextStyles.overline),
            AppSpacing.gapV8,
            if (controller.associatedJobs.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text('No previous jobs logged for this customer.'),
              )
            else
              ...controller.associatedJobs.map((job) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    padding: AppSpacing.paddingLg,
                    onTap: () => Get.toNamed(AppRoutes.jobDetails, arguments: job),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primarySurface,
                            borderRadius: AppSpacing.borderRadiusMd,
                          ),
                          child: const Icon(Icons.work_outline, color: AppColors.primary, size: 20),
                        ),
                        AppSpacing.gapH16,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(job.title, style: AppTextStyles.labelLarge),
                              AppSpacing.gapV4,
                              Text(job.scheduledTime, style: AppTextStyles.caption),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: job.status.name.toUpperCase(),
                          type: job.status == JobStatus.completed ? StatusType.success : StatusType.warning,
                          small: true,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            AppSpacing.gapV32,
          ],
        );
      }),
    );
  }
}
