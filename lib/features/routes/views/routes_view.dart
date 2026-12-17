import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/routes_controller.dart';

class RoutesView extends GetView<RoutesController> {
  const RoutesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Optimized Route"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Route Summary Card
          Padding(
            padding: AppSpacing.screenPadding,
            child: Obx(() {
              return AppCard(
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
                        Text('Total Stops', style: AppTextStyles.caption),
                        AppSpacing.gapV4,
                        Text('${controller.stops.length}', style: AppTextStyles.h4),
                      ],
                    ),
                    Column(
                      children: [
                        Text('Distance', style: AppTextStyles.caption),
                        AppSpacing.gapV4,
                        Text('${controller.totalDistanceKm.toStringAsFixed(1)} km', style: AppTextStyles.h4),
                      ],
                    ),
                    Column(
                      children: [
                        Text('Completed', style: AppTextStyles.caption),
                        AppSpacing.gapV4,
                        Text(
                          '${controller.completedStopsCount}/${controller.stops.length}',
                          style: AppTextStyles.h4.copyWith(color: AppColors.success),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('DRAG TO REORDER STOPS', style: AppTextStyles.overline),
                Text('Hold handle on right', style: AppTextStyles.caption),
              ],
            ),
          ),

          // Reorderable Stop List
          Expanded(
            child: Obx(
              () => ReorderableListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: controller.stops.length,
                onReorder: controller.reorderStops,
                itemBuilder: (context, index) {
                  final stop = controller.stops[index];
                  return Padding(
                    key: ValueKey(stop.jobId),
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppCard(
                      padding: AppSpacing.paddingLg,
                      border: Border.all(
                        color: stop.isCompleted ? AppColors.success : AppColors.divider,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: stop.isCompleted
                                ? AppColors.success
                                : AppColors.primary,
                            child: Text(
                              '${stop.stopNumber}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                          AppSpacing.gapH16,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(stop.customerName, style: AppTextStyles.labelLarge),
                                AppSpacing.gapV4,
                                Text(
                                  stop.address,
                                  style: AppTextStyles.bodySmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                AppSpacing.gapV4,
                                Row(
                                  children: [
                                    const Icon(Icons.access_time, size: 12, color: AppColors.textTertiary),
                                    const SizedBox(width: 4),
                                    Text('ETA: ${stop.estimatedArrival}', style: AppTextStyles.caption),
                                    const SizedBox(width: 8),
                                    Text('• ${stop.distanceKm} km', style: AppTextStyles.caption),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              stop.isCompleted ? Icons.check_circle : Icons.check_circle_outline,
                              color: stop.isCompleted ? AppColors.success : AppColors.textTertiary,
                            ),
                            onPressed: () => controller.toggleStopCompleted(index),
                          ),
                          const Icon(Icons.drag_handle, color: AppColors.textTertiary),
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
