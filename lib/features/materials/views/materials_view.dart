import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/materials_controller.dart';

class MaterialsView extends GetView<MaterialsController> {
  const MaterialsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Materials & Spare Parts'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Materials Catalog List
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: AppSpacing.screenPadding,
                itemCount: controller.materialsList.length,
                itemBuilder: (context, index) {
                  final mat = controller.materialsList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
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
                              Icons.inventory_2,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? AppColors.primaryLight
                                  : AppColors.primary,
                              size: 22,
                            ),
                          ),
                          AppSpacing.gapH16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(mat.name, style: AppTextStyles.labelLarge),
                                AppSpacing.gapV4,
                                Text(
                                  'SKU: ${mat.sku} • Stock: ${mat.stockQuantity} ${mat.unit}',
                                  style: AppTextStyles.caption,
                                ),
                                AppSpacing.gapV4,
                                Text(
                                  '₹${mat.unitPrice.toStringAsFixed(0)} / ${mat.unit}',
                                  style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
                                ),
                              ],
                            ),
                          ),
                          // Quantity Selector (+ / -)
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, size: 22),
                                onPressed: mat.quantityUsed > 0 ? () => controller.decrementQuantity(index) : null,
                                color: AppColors.textSecondary,
                              ),
                              Text(
                                '${mat.quantityUsed}',
                                style: AppTextStyles.labelLarge,
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline, size: 22),
                                onPressed: () => controller.incrementQuantity(index),
                                color: AppColors.primary,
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

          // Total Summary & Save Bar
          Container(
            padding: AppSpacing.paddingLg,
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total Cost', style: AppTextStyles.caption),
                        Obx(
                          () => Text(
                            '₹${controller.totalMaterialsCost.toStringAsFixed(0)}',
                            style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppButton(
                    label: 'Add to Job',
                    size: AppButtonSize.large,
                    onPressed: controller.saveMaterialsToJob,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
