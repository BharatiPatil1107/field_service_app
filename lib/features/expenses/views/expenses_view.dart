import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/expenses_controller.dart';

class ExpensesView extends GetView<ExpensesController> {
  const ExpensesView({super.key});

  void _showAddExpenseSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 24,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Log New Expense', style: AppTextStyles.h3),
              AppSpacing.gapV16,
              AppTextField(
                controller: controller.titleController,
                label: 'Expense Description',
                hint: 'e.g. Petrol fill-up SG Highway',
                prefixIcon: Icons.receipt,
              ),
              AppSpacing.gapV16,
              AppTextField(
                controller: controller.amountController,
                label: 'Amount (₹ INR)',
                hint: '450',
                keyboardType: TextInputType.number,
                prefixIcon: Icons.currency_rupee,
              ),
              AppSpacing.gapV16,
              Text('CATEGORY', style: AppTextStyles.overline),
              AppSpacing.gapV8,
              Obx(
                () => Wrap(
                  spacing: 8,
                  children: controller.categories.map((cat) {
                    final isSel = controller.selectedCategory.value == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: isSel,
                      onSelected: (_) => controller.selectedCategory.value = cat,
                      selectedColor: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.primarySurfaceDark
                          : AppColors.primarySurface,
                    );
                  }).toList(),
                ),
              ),
              AppSpacing.gapV16,
              AppTextField(
                controller: controller.notesController,
                label: 'Notes / Location',
                prefixIcon: Icons.edit_note,
              ),
              AppSpacing.gapV24,
              AppButton(
                label: 'Submit Expense Claim',
                isExpanded: true,
                size: AppButtonSize.large,
                onPressed: controller.addExpense,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses & Claims'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddExpenseSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Log Expense'),
      ),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          // Total Summary KPI Card
          Obx(
            () => AppCard(
              padding: AppSpacing.paddingLg,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.primarySurfaceDark
                  : AppColors.primarySurface.withValues(alpha: 0.4),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text('Total Claims', style: AppTextStyles.caption),
                      AppSpacing.gapV4,
                      Text(
                        '₹${controller.totalExpenses.toStringAsFixed(0)}',
                        style: AppTextStyles.h4,
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Approved', style: AppTextStyles.caption),
                      AppSpacing.gapV4,
                      Text(
                        '₹${controller.approvedExpenses.toStringAsFixed(0)}',
                        style: AppTextStyles.h4.copyWith(color: AppColors.success),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Pending', style: AppTextStyles.caption),
                      AppSpacing.gapV4,
                      Text(
                        '₹${controller.pendingExpenses.toStringAsFixed(0)}',
                        style: AppTextStyles.h4.copyWith(color: AppColors.warning),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          AppSpacing.gapV24,

          // Expense History List
          Text('EXPENSE HISTORY', style: AppTextStyles.overline),
          AppSpacing.gapV12,
          Obx(
            () => Column(
              children: controller.expensesList.map((exp) {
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
                                ? (exp.category == 'Fuel'
                                    ? AppColors.primary.withValues(alpha: 0.2)
                                    : (exp.category == 'Materials'
                                        ? AppColors.warning.withValues(alpha: 0.2)
                                        : AppColors.info.withValues(alpha: 0.2)))
                                : (exp.category == 'Fuel'
                                    ? AppColors.primarySurface
                                    : (exp.category == 'Materials'
                                        ? AppColors.warningLight
                                        : AppColors.infoLight)),
                            borderRadius: AppSpacing.borderRadiusMd,
                          ),
                          child: Icon(
                            exp.category == 'Fuel'
                                ? Icons.local_gas_station
                                : (exp.category == 'Materials'
                                    ? Icons.build
                                    : Icons.receipt),
                            color: AppColors.primary,
                            size: 22,
                          ),
                        ),
                        AppSpacing.gapH16,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(exp.title, style: AppTextStyles.labelLarge),
                              AppSpacing.gapV4,
                              Text(
                                '${exp.category} • ${exp.notes}',
                                style: AppTextStyles.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '₹${exp.amount.toStringAsFixed(0)}',
                              style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                            ),
                            AppSpacing.gapV4,
                            StatusBadge(
                              label: exp.status,
                              type: exp.status == 'Approved'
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
          AppSpacing.gapV32,
        ],
      ),
    );
  }
}
