import 'package:get/get.dart';
import '../../../core/mock_data/mock_database.dart';
import '../../../core/mock_data/mock_models.dart';
import '../../../core/utils/helpers.dart';

class NotificationsController extends GetxController {
  final notificationsList = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    notificationsList.assignAll(MockDatabase.notifications);
  }

  void markAsRead(int index) {
    notificationsList[index].isRead = true;
    notificationsList.refresh();
  }

  void markAllAsRead() {
    for (var n in notificationsList) {
      n.isRead = true;
    }
    notificationsList.refresh();
    Helpers.showSuccess('All notifications marked as read.');
  }

  int get unreadCount => notificationsList.where((n) => !n.isRead).length;
}
