import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/features/navigation/controllers/main_navigation_controller.dart';

void main() {
  late MainNavigationController controller;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    controller = MainNavigationController();
  });

  group('MainNavigationController Tests', () {
    test('initial tab is 0 (Home)', () {
      expect(controller.currentIndex.value, equals(0));
    });

    test('changeTab updates currentIndex', () {
      controller.changeTab(1);
      expect(controller.currentIndex.value, equals(1));

      controller.changeTab(4);
      expect(controller.currentIndex.value, equals(4));
    });

    test('handleBackPress redirects to tab 0 if on another tab', () {
      controller.changeTab(3); // Customers tab
      final shouldExit = controller.handleBackPress();

      expect(shouldExit, isFalse);
      expect(controller.currentIndex.value, equals(0)); // Reset to Home
    });

    test('handleBackPress on tab 0 asks to press again (returns false first time)', () {
      controller.changeTab(0);
      final firstPress = controller.handleBackPress();
      expect(firstPress, isFalse); // snackbar prompt shown
    });
  });
}
