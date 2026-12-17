import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          TextButton(
            onPressed: controller.markAllAsRead,
            child: const Text('Mark All Read'),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.notificationsList.isEmpty) {
          return const Center(child: Text('No new notifications.'));
        }

        return ListView.builder(
          padding: AppSpacing.screenPadding,
          itemCount: controller.notificationsList.length,
          itemBuilder: (context, index) {
            final notif = controller.notificationsList[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                padding: AppSpacing.paddingLg,
                color: notif.isRead
                    ? null
                    : (Theme.of(context).brightness == Brightness.dark
                        ? AppColors.primarySurfaceDark
                        : AppColors.primarySurface.withValues(alpha: 0.3)),
                onTap: () => controller.markAsRead(index),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? (notif.type == 'alert'
                                ? AppColors.error.withValues(alpha: 0.2)
                                : (notif.type == 'job'
                                    ? AppColors.primary.withValues(alpha: 0.2)
                                    : AppColors.success.withValues(alpha: 0.2)))
                            : (notif.type == 'alert'
                                ? AppColors.errorLight
                                : (notif.type == 'job' ? AppColors.primarySurface : AppColors.successLight)),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        notif.type == 'alert'
                            ? Icons.warning_amber
                            : (notif.type == 'job' ? Icons.work : Icons.notifications),
                        color: notif.type == 'alert'
                            ? AppColors.error
                            : (notif.type == 'job' ? AppColors.primary : AppColors.success),
                        size: 20,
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
                              Expanded(
                                child: Text(
                                  notif.title,
                                  style: AppTextStyles.labelLarge.copyWith(
                                    fontWeight: notif.isRead ? FontWeight.normal : FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (!notif.isRead)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          AppSpacing.gapV4,
                          Text(notif.message, style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
