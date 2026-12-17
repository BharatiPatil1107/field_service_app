import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/team_controller.dart';

class TeamView extends GetView<TeamController> {
  const TeamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Field Technicians & Team'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Department Filter Chips
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.departments.length,
              itemBuilder: (context, index) {
                final dept = controller.departments[index];
                return Obx(() {
                  final isSel = controller.selectedDepartment.value == dept;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                    child: ChoiceChip(
                      label: Text(dept),
                      selected: isSel,
                      onSelected: (_) => controller.setDepartment(dept),
                      selectedColor: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.primarySurfaceDark
                          : AppColors.primarySurface,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        color: isSel
                            ? (Theme.of(context).brightness == Brightness.dark
                                ? AppColors.primaryLight
                                : AppColors.primary)
                            : (Theme.of(context).brightness == Brightness.dark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondary),
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  );
                });
              },
            ),
          ),
          const Divider(height: 1),

          // Technician Cards
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: AppSpacing.screenPadding,
                itemCount: controller.filteredTechnicians.length,
                itemBuilder: (context, index) {
                  final tech = controller.filteredTechnicians[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      padding: AppSpacing.paddingLg,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: Theme.of(context).brightness == Brightness.dark
                                    ? AppColors.primarySurfaceDark
                                    : AppColors.primarySurface,
                                child: Text(
                                  tech.name.split(' ').map((e) => e[0]).take(2).join(),
                                  style: AppTextStyles.labelLarge.copyWith(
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
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(tech.name, style: AppTextStyles.labelLarge),
                                        StatusBadge(
                                          label: tech.isAvailable ? 'Available' : 'On Site',
                                          type: tech.isAvailable ? StatusType.success : StatusType.warning,
                                          small: true,
                                        ),
                                      ],
                                    ),
                                    AppSpacing.gapV4,
                                    Text(
                                      '${tech.designation} • ${tech.department}',
                                      style: AppTextStyles.bodySmall,
                                    ),
                                    AppSpacing.gapV4,
                                    Row(
                                      children: [
                                        const Icon(Icons.star, size: 14, color: AppColors.warning),
                                        const SizedBox(width: 4),
                                        Text('${tech.rating}', style: AppTextStyles.caption),
                                        const SizedBox(width: 12),
                                        const Icon(Icons.check_circle_outline, size: 14, color: AppColors.success),
                                        const SizedBox(width: 4),
                                        Text('${tech.completedJobs} jobs completed', style: AppTextStyles.caption),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.gapV12,
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.phone, size: 16),
                                  label: Text(tech.phone),
                                ),
                              ),
                              AppSpacing.gapH8,
                              Expanded(
                                child: AppButton(
                                  label: 'Assign Job',
                                  icon: Icons.send,
                                  size: AppButtonSize.small,
                                  onPressed: () => controller.dispatchJob(tech),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
