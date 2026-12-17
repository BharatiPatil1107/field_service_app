import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/customers_controller.dart';

class CustomersView extends GetView<CustomersController> {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    final types = ['All', 'Commercial', 'Industrial', 'Residential'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Directory'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchField(
              controller: controller.searchController,
              hint: 'Search customer name, company, city...',
              onChanged: controller.onSearch,
              onClear: () {
                controller.searchController.clear();
                controller.onSearch('');
              },
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: types.length,
              itemBuilder: (context, index) {
                final type = types[index];
                return Obx(() {
                  final isSelected = controller.selectedType.value == type;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                    child: ChoiceChip(
                      label: Text(type),
                      selected: isSelected,
                      onSelected: (_) => controller.setTypeFilter(type),
                      selectedColor: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.primarySurfaceDark
                          : AppColors.primarySurface,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? (Theme.of(context).brightness == Brightness.dark
                                ? AppColors.primaryLight
                                : AppColors.primary)
                            : (Theme.of(context).brightness == Brightness.dark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondary),
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  );
                });
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: AppSpacing.screenPadding,
                itemCount: controller.filteredCustomers.length,
                itemBuilder: (context, index) {
                  final customer = controller.filteredCustomers[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      padding: AppSpacing.paddingLg,
                      onTap: () => controller.openCustomerDetails(customer),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Theme.of(context).brightness == Brightness.dark
                                ? AppColors.primarySurfaceDark
                                : AppColors.primarySurface,
                            child: Text(
                              customer.name.split(' ').map((e) => e[0]).take(2).join(),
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
                                  children: [
                                    Expanded(
                                      child: Text(
                                        customer.companyName,
                                        style: AppTextStyles.labelLarge,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    StatusBadge(
                                      label: customer.customerType,
                                      type: customer.customerType == 'Commercial'
                                          ? StatusType.info
                                          : (customer.customerType == 'Industrial'
                                              ? StatusType.warning
                                              : StatusType.neutral),
                                      small: true,
                                    ),
                                  ],
                                ),
                                AppSpacing.gapV4,
                                Text('Contact: ${customer.name}', style: AppTextStyles.bodySmall),
                                AppSpacing.gapV4,
                                Text(
                                  '${customer.city} • ${customer.address}',
                                  style: AppTextStyles.caption,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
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
