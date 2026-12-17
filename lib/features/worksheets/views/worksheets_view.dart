import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/worksheets_controller.dart';

class WorksheetsView extends GetView<WorksheetsController> {
  const WorksheetsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Worksheet & Sign-Off'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Job Header Info
          AppCard(
            padding: AppSpacing.paddingLg,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(controller.job.value.id, style: AppTextStyles.labelSmall.copyWith(color: AppColors.primary)),
                    Text(controller.job.value.scheduledTime, style: AppTextStyles.caption),
                  ],
                ),
                AppSpacing.gapV8,
                Text(controller.job.value.title, style: AppTextStyles.h4),
                AppSpacing.gapV4,
                Text(controller.job.value.customerName, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          AppSpacing.gapV24,

          // Equipment Specifications Form
          Text('EQUIPMENT DETAILS', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppTextField(
            controller: controller.serialNumberController,
            label: 'Equipment Serial Number / Tag',
            prefixIcon: Icons.qr_code,
          ),
          AppSpacing.gapV16,
          AppTextField(
            controller: controller.observationsController,
            label: 'Technician Observations & Actions Taken',
            prefixIcon: Icons.notes,
            maxLines: 4,
          ),
          AppSpacing.gapV24,

          // Site Photo Evidence Attachments
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('SITE PHOTOS & PROOF', style: AppTextStyles.overline),
              Obx(() => Text('${controller.photoCount.value} attached', style: AppTextStyles.caption)),
            ],
          ),
          AppSpacing.gapV8,
          Obx(
            () => Row(
              children: [
                ...List.generate(
                  controller.photoCount.value,
                  (index) => Container(
                    width: 72,
                    height: 72,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.primarySurfaceDark
                          : AppColors.primarySurface,
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.primaryLight
                              : AppColors.primary,
                          size: 28,
                        ),
                        AppSpacing.gapV4,
                        Text('Photo ${index + 1}', style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: controller.addPhoto,
                  borderRadius: AppSpacing.borderRadiusMd,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: Theme.of(context).dividerColor),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt_outlined, color: AppColors.textSecondary, size: 24),
                        SizedBox(height: 4),
                        Text('Add', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.gapV24,

          // Digital Signature Pad Section
          Text('CUSTOMER SIGN-OFF', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppTextField(
            controller: controller.clientSignatoryController,
            label: 'Signatory Representative Name',
            prefixIcon: Icons.person_outline,
          ),
          AppSpacing.gapV12,
          AppCard(
            padding: AppSpacing.paddingMd,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Customer Digital Signature', style: AppTextStyles.labelSmall),
                    TextButton(
                      onPressed: controller.clearSignature,
                      child: const Text('Clear', style: TextStyle(fontSize: 12, color: AppColors.error)),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: controller.signTouch,
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: Theme.of(context).dividerColor),
                    ),
                    child: Obx(() {
                      if (controller.hasSignature.value) {
                        return Center(
                          child: Text(
                            'Pravin Patel (Verified Digital Sign)',
                            style: AppTextStyles.h4.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      }
                      return const Center(
                        child: Text(
                          'Tap or sign with finger here',
                          style: TextStyle(color: AppColors.textTertiary, fontSize: 12),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.gapV24,

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: 'Save Draft',
                  variant: AppButtonVariant.outline,
                  size: AppButtonSize.large,
                  onPressed: controller.saveDraft,
                ),
              ),
              AppSpacing.gapH12,
              Expanded(
                child: AppButton(
                  label: 'Submit Report',
                  icon: Icons.check_circle_outline,
                  size: AppButtonSize.large,
                  onPressed: controller.submitWorksheet,
                ),
              ),
            ],
          ),
          AppSpacing.gapV32,
        ],
      ),
    );
  }
}
