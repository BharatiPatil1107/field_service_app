import 'package:get/get.dart';
import '../../core/services/storage_service.dart';
import '../../core/services/theme_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Core services
    Get.put(StorageService(), permanent: true);
    Get.put(ThemeService(), permanent: true);
  }
}
