import 'package:get/get.dart';
import '../controllers/main_navigation_controller.dart';
import '../../authentication/controllers/auth_controller.dart';
import '../../authentication/repositories/auth_repository.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../../jobs/controllers/jobs_controller.dart';
import '../../map/controllers/map_view_controller.dart';
import '../../customers/controllers/customers_controller.dart';
import '../../more/controllers/more_menu_controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainNavigationController>(() => MainNavigationController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<JobsController>(() => JobsController());
    Get.lazyPut<MapViewController>(() => MapViewController());
    Get.lazyPut<CustomersController>(() => CustomersController());
    Get.lazyPut<MoreMenuController>(() => MoreMenuController());

    if (!Get.isRegistered<AuthRepository>()) {
      Get.lazyPut<AuthRepository>(() => MockAuthRepository());
    }
    if (!Get.isRegistered<AuthController>()) {
      Get.lazyPut<AuthController>(
        () => AuthController(authRepository: Get.find<AuthRepository>()),
      );
    }
  }
}
