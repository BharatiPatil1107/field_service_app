import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/visits_controller.dart';

class VisitsView extends GetView<VisitsController> {
  const VisitsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Quick Visit / Ad-Hoc Job'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Select Customer Dropdown
          Text('SELECT CUSTOMER', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          Obx(
            () => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: AppSpacing.borderRadiusMd,
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: controller.customerIdController.value.isNotEmpty
                      ? controller.customerIdController.value
                      : controller.customers.first.id,
                  items: controller.customers.map((c) {
                    return DropdownMenuItem<String>(
                      value: c.id,
                      child: Text(
                        '${c.companyName} (${c.city})',
                        style: AppTextStyles.bodyMedium,
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) controller.customerIdController.value = val;
                  },
                ),
              ),
            ),
          ),
          AppSpacing.gapV16,

          // Job Title & Details
          Text('WORK ORDER INFO', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          AppTextField(
            controller: controller.titleController,
            label: 'Job Title',
            hint: 'e.g. Emergency Pump Inspection',
            prefixIcon: Icons.title,
          ),
          AppSpacing.gapV16,
          AppTextField(
            controller: controller.descriptionController,
            label: 'Description / Reported Problem',
            prefixIcon: Icons.description_outlined,
            maxLines: 2,
          ),
          AppSpacing.gapV16,

          // Priority Selector
          Text('PRIORITY LEVEL', style: AppTextStyles.overline),
          AppSpacing.gapV8,
          Obx(
            () => Row(
              children: [
                _buildPriorityChip(JobPriority.low, 'Low'),
                AppSpacing.gapH8,
                _buildPriorityChip(JobPriority.medium, 'Medium'),
                AppSpacing.gapH8,
                _buildPriorityChip(JobPriority.high, 'High'),
                AppSpacing.gapH8,
                _buildPriorityChip(JobPriority.urgent, 'Urgent'),
              ],
            ),
          ),
          AppSpacing.gapV16,

          // Notes
          AppTextField(
            controller: controller.notesController,
            label: 'Technician Field Notes',
            prefixIcon: Icons.edit_note,
            maxLines: 2,
          ),
          AppSpacing.gapV24,

          // Submit Button
          AppButton(
            label: 'Create & Start Job Now',
            icon: Icons.flash_on,
            size: AppButtonSize.large,
            isExpanded: true,
            onPressed: controller.createQuickVisit,
          ),
          AppSpacing.gapV32,
        ],
      ),
    );
  }

  Widget _buildPriorityChip(JobPriority priority, String label) {
    final isSelected = controller.selectedPriority.value == priority;
    return Expanded(
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => controller.setPriority(priority),
        selectedColor: Theme.of(Get.context!).brightness == Brightness.dark
            ? (priority == JobPriority.urgent
                ? AppColors.error.withValues(alpha: 0.2)
                : AppColors.primarySurfaceDark)
            : (priority == JobPriority.urgent
                ? AppColors.errorLight
                : AppColors.primarySurface),
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected
              ? (priority == JobPriority.urgent
                  ? const Color(0xFFF87171)
                  : (Theme.of(Get.context!).brightness == Brightness.dark
                      ? AppColors.primaryLight
                      : AppColors.primary))
              : (Theme.of(Get.context!).brightness == Brightness.dark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondary),
        ),
      ),
    );
  }
}
