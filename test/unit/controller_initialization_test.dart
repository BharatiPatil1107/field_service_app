import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/features/authentication/controllers/auth_controller.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('AuthController Initialization & Logic Tests', () {
    test('AuthController initializes with default values', () {
      final controller = Get.put(AuthController());

      expect(controller.isLoading.value, isFalse);
      expect(controller.obscurePassword.value, isTrue);
      expect(controller.currentUser.value, isNull);
      expect(controller.emailController.text, isEmpty);
      expect(controller.passwordController.text, isEmpty);
    });

    test('togglePasswordVisibility toggles obscurePassword state', () {
      final controller = Get.put(AuthController());

      expect(controller.obscurePassword.value, isTrue);
      controller.togglePasswordVisibility();
      expect(controller.obscurePassword.value, isFalse);
      controller.togglePasswordVisibility();
      expect(controller.obscurePassword.value, isTrue);
    });

    test('demoUser has consistent attributes', () {
      const demoUser = AuthController.demoUser;
      expect(demoUser.id, equals('TECH001'));
      expect(demoUser.name, equals('Rajesh Kumar'));
      expect(demoUser.email, equals('rajesh@fieldserv.com'));
      expect(demoUser.role, equals('Field Technician'));
    });
  });
}
