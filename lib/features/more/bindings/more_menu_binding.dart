import 'package:get/get.dart';
import '../controllers/more_menu_controller.dart';

class MoreMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MoreMenuController>(() => MoreMenuController());
  }
}
