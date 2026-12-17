import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../controllers/map_view_controller.dart';

class MapView extends GetView<MapViewController> {
  const MapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Field Map'),
        actions: [
          IconButton(
            icon: Obx(() => Icon(controller.isListView.value ? Icons.map_outlined : Icons.list_alt_rounded)),
            onPressed: controller.toggleViewMode,
            tooltip: 'Toggle Map / List View',
          ),
          IconButton(
            icon: const Icon(Icons.my_location_rounded),
            onPressed: controller.recenter,
            tooltip: 'Recenter Map',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isListView.value) {
          return _buildListView(context);
        }
        return _buildMapView(context);
      }),
    );
  }

  Widget _buildMapView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Generate route coordinates for polyline connecting today's jobs
    final routePoints = [
      const LatLng(23.1485, 72.5482), // Shantigram
      const LatLng(23.1611, 72.6844), // GIFT City
      const LatLng(23.0782, 72.5934), // Sabarmati
    ];

    return Stack(
      children: [
        FlutterMap(
          mapController: controller.mapController,
          options: MapOptions(
            initialCenter: controller.currentCenter.value,
            initialZoom: 12.0,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.fieldserv.app',
              tileBuilder: (ctx, tileWidget, tile) {
                if (isDark) {
                  return ColorFiltered(
                    colorFilter: const ColorFilter.matrix([
                      -0.75, 0, 0, 0, 230,
                      0, -0.75, 0, 0, 230,
                      0, 0, -0.75, 0, 230,
                      0, 0, 0, 1, 0,
                    ]),
                    child: tileWidget,
                  );
                }
                return tileWidget;
              },
            ),
            PolylineLayer(
              polylines: [
                Polyline(
                  points: routePoints,
                  strokeWidth: 4.0,
                  color: isDark ? AppColors.primaryLight : AppColors.primary,
                ),
              ],
            ),
            MarkerLayer(
              markers: [
                // Technician Location Marker (Rajesh Kumar)
                Marker(
                  point: const LatLng(23.0225, 72.5714),
                  width: 44,
                  height: 44,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2.5),
                    ),
                    child: const Icon(Icons.person, color: Colors.white, size: 24),
                  ),
                ),

                // Job Markers
                ...controller.jobs.map((job) {
                  return Marker(
                    point: job.location,
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () => controller.selectJob(job),
                      child: Container(
                        decoration: BoxDecoration(
                          color: job.status == JobStatus.completed
                              ? AppColors.success
                              : (job.priority == JobPriority.urgent
                                  ? AppColors.error
                                  : AppColors.warning),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.work, color: Colors.white, size: 20),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ],
        ),

        // Map Legend Header
        Positioned(
          top: 12,
          left: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color?.withValues(alpha: 0.95),
              borderRadius: AppSpacing.borderRadiusMd,
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildLegendItem(context, AppColors.primary, 'Technician'),
                _buildLegendItem(context, AppColors.warning, 'Active Job'),
                _buildLegendItem(context, AppColors.error, 'Urgent Job'),
                _buildLegendItem(context, AppColors.success, 'Completed'),
              ],
            ),
          ),
        ),

        // Floating Map Controls (Zoom In, Zoom Out, Recenter)
        Positioned(
          right: 14,
          bottom: 120,
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: AppSpacing.borderRadiusMd,
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.add, size: 20),
                  onPressed: controller.zoomIn,
                  tooltip: 'Zoom In',
                ),
                Divider(height: 1, color: Theme.of(context).dividerColor),
                IconButton(
                  icon: const Icon(Icons.remove, size: 20),
                  onPressed: controller.zoomOut,
                  tooltip: 'Zoom Out',
                ),
                Divider(height: 1, color: Theme.of(context).dividerColor),
                IconButton(
                  icon: const Icon(Icons.my_location, size: 18),
                  onPressed: controller.recenter,
                  tooltip: 'Recenter on Ahmedabad',
                ),
              ],
            ),
          ),
        ),

        // Selected Job Bottom Sheet Preview
        Obx(() {
          final job = controller.selectedJob.value;
          if (job == null) return const SizedBox.shrink();

          return Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: AppCard(
              padding: AppSpacing.paddingLg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StatusBadge(
                        label: job.priority.name.toUpperCase(),
                        type: job.priority == JobPriority.urgent
                            ? StatusType.error
                            : StatusType.warning,
                        small: true,
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () => controller.selectedJob.value = null,
                      ),
                    ],
                  ),
                  Text(job.title, style: AppTextStyles.h4),
                  AppSpacing.gapV4,
                  Text(job.customerName, style: AppTextStyles.bodyMedium),
                  AppSpacing.gapV4,
                  Text(job.address, style: AppTextStyles.caption),
                  AppSpacing.gapV12,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(job.scheduledTime, style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary)),
                      ElevatedButton(
                        onPressed: () => controller.openJobDetails(job),
                        child: const Text('Open Job Details'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildLegendItem(BuildContext context, Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildListView(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView.builder(
      padding: AppSpacing.screenPadding,
      itemCount: controller.jobs.length,
      itemBuilder: (context, index) {
        final job = controller.jobs[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppCard(
            padding: AppSpacing.paddingLg,
            onTap: () => controller.openJobDetails(job),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.primarySurfaceDark : AppColors.primarySurface,
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: Icon(Icons.place, color: isDark ? AppColors.primaryLight : AppColors.primary, size: 22),
                ),
                AppSpacing.gapH16,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(job.title, style: AppTextStyles.labelLarge),
                      AppSpacing.gapV4,
                      Text(job.address, style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
                StatusBadge(
                  label: job.priority.name.toUpperCase(),
                  type: job.priority == JobPriority.urgent ? StatusType.error : StatusType.warning,
                  small: true,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
