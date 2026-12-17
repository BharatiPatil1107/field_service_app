import 'package:get/get.dart';

class MainNavigationController extends GetxController {
  final currentIndex = 0.obs;
  DateTime? _lastBackPressTime;

  void changeTab(int index) {
    currentIndex.value = index;
  }

  bool handleBackPress() {
    if (currentIndex.value != 0) {
      // If on any tab other than Home, return to Home tab
      currentIndex.value = 0;
      return false; // do not pop app
    }

    final now = DateTime.now();
    if (_lastBackPressTime == null ||
        now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
      _lastBackPressTime = now;
      if (Get.context != null) {
        Get.snackbar(
          'Exit Application',
          'Press back again to exit',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      }
      return false; // prevent pop
    }

    return true; // allow exit
  }
}
