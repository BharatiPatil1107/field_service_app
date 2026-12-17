import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/jobs_controller.dart';

class JobsView extends GetView<JobsController> {
  const JobsView({super.key});

  @override
  Widget build(BuildContext context) {
    final filterTabs = ['All', 'Today', 'Upcoming', 'Completed', 'Overdue'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobs & Work Orders'),
      ),
      body: Column(
        children: [
          // Search & Filter header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchField(
              controller: controller.searchController,
              hint: 'Search by job title, ID, customer...',
              onChanged: controller.onSearchChanged,
              onClear: () {
                controller.searchController.clear();
                controller.onSearchChanged('');
              },
            ),
          ),

          // Filter chips horizontal scroll
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filterTabs.length,
              itemBuilder: (context, index) {
                final tab = filterTabs[index];
                return Obx(() {
                  final isSelected = controller.selectedFilter.value == tab;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                    child: ChoiceChip(
                      label: Text(tab),
                      selected: isSelected,
                      onSelected: (_) => controller.setFilter(tab),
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

          // Jobs list
          Expanded(
            child: Obx(() {
              if (controller.filteredJobs.isEmpty) {
                return const EmptyStateWidget(
                  icon: Icons.work_off_outlined,
                  title: 'No Matching Jobs',
                  message: 'Try clearing your search filters to see all available work orders.',
                );
              }

              return ListView.builder(
                padding: AppSpacing.screenPadding,
                itemCount: controller.filteredJobs.length,
                itemBuilder: (context, index) {
                  final job = controller.filteredJobs[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      padding: AppSpacing.paddingLg,
                      onTap: () => controller.openJobDetails(job),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                job.id,
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Row(
                                children: [
                                  StatusBadge(
                                    label: job.priority.name.toUpperCase(),
                                    type: job.priority == JobPriority.urgent
                                        ? StatusType.error
                                        : (job.priority == JobPriority.high
                                            ? StatusType.warning
                                            : StatusType.neutral),
                                    small: true,
                                  ),
                                  AppSpacing.gapH8,
                                  StatusBadge(
                                    label: job.status.name.toUpperCase(),
                                    type: job.status == JobStatus.completed
                                        ? StatusType.success
                                        : (job.status == JobStatus.overdue
                                            ? StatusType.error
                                            : StatusType.info),
                                    small: true,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          AppSpacing.gapV8,
                          Text(job.title, style: AppTextStyles.h4),
                          AppSpacing.gapV4,
                          Text(
                            job.customerName,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          AppSpacing.gapV8,
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textTertiary),
                              AppSpacing.gapH4,
                              Expanded(
                                child: Text(
                                  job.address,
                                  style: AppTextStyles.bodySmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.gapV12,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.schedule, size: 14, color: AppColors.textSecondary),
                                  AppSpacing.gapH4,
                                  Text(job.scheduledTime, style: AppTextStyles.caption),
                                ],
                              ),
                              Text(
                                '₹${job.estimatedCost.toStringAsFixed(0)}',
                                style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
