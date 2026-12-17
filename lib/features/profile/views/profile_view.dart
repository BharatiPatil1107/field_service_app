import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Technician Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        final tech = controller.technician.value;

        return ListView(
          padding: AppSpacing.screenPadding,
          children: [
            // Avatar and Identity Card
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.primarySurfaceDark
                        : AppColors.primarySurface,
                    child: Text(
                      tech.name.split(' ').map((e) => e[0]).take(2).join(),
                      style: AppTextStyles.h1.copyWith(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.primaryLight
                            : AppColors.primary,
                      ),
                    ),
                  ),
                  AppSpacing.gapV12,
                  Text(tech.name, style: AppTextStyles.h3),
                  AppSpacing.gapV4,
                  Text('${tech.designation} • ${tech.department}', style: AppTextStyles.bodyMedium),
                  AppSpacing.gapV8,
                  const StatusBadge(
                    label: 'Senior Field Specialist • Level 3 Certified',
                    type: StatusType.success,
                  ),
                ],
              ),
            ),
            AppSpacing.gapV24,

            // Stats row
            AppCard(
              padding: AppSpacing.paddingLg,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text('Completed', style: AppTextStyles.caption),
                      AppSpacing.gapV4,
                      Text('${tech.completedJobs}', style: AppTextStyles.h4),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Rating', style: AppTextStyles.caption),
                      AppSpacing.gapV4,
                      Row(
                        children: [
                          const Icon(Icons.star, color: AppColors.warning, size: 16),
                          const SizedBox(width: 4),
                          Text('${tech.rating}', style: AppTextStyles.h4),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Assigned Unit', style: AppTextStyles.caption),
                      AppSpacing.gapV4,
                      Text('Ahmedabad', style: AppTextStyles.h4),
                    ],
                  ),
                ],
              ),
            ),
            AppSpacing.gapV24,

            // Profile Edit Form
            Text('EDIT PERSONAL DETAILS', style: AppTextStyles.overline),
            AppSpacing.gapV8,
            AppTextField(
              controller: controller.nameController,
              label: 'Full Name',
              prefixIcon: Icons.person,
            ),
            AppSpacing.gapV12,
            AppTextField(
              controller: controller.phoneController,
              label: 'Mobile Phone',
              prefixIcon: Icons.phone,
            ),
            AppSpacing.gapV12,
            AppTextField(
              controller: controller.emailController,
              label: 'Email Address',
              prefixIcon: Icons.email,
            ),
            AppSpacing.gapV24,

            AppButton(
              label: 'Save Profile Changes',
              size: AppButtonSize.large,
              onPressed: controller.updateProfile,
            ),
            AppSpacing.gapV32,
          ],
        );
      }),
    );
  }
}
