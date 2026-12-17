import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_service/core/constants/app_constants.dart';
import 'package:field_service/core/services/storage_service.dart';
import 'package:field_service/features/authentication/controllers/auth_controller.dart';
import 'package:field_service/features/authentication/repositories/auth_repository.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
    Get.put<AuthRepository>(MockAuthRepository());
  });

  group('AuthController Phase 2 Tests', () {
    test('demoLogin updates state, sets current user, and persists in storage', () async {
      final controller = Get.put(AuthController(authRepository: Get.find<AuthRepository>()));
      final storage = Get.find<StorageService>();

      await controller.demoLogin();

      expect(controller.currentUser.value, isNotNull);
      expect(controller.currentUser.value?.id, equals('TECH001'));
      expect(controller.currentUser.value?.name, equals('Rajesh Kumar'));
      expect(storage.read<bool>(AppConstants.storageKeyIsLoggedIn), isTrue);
      expect(storage.read<String>(AppConstants.storageKeyUserId), equals('TECH001'));
      expect(controller.isLoggedIn, isTrue);
    });

    test('login validation fails when fields are invalid', () async {
      final controller = Get.put(AuthController(authRepository: Get.find<AuthRepository>()));

      // Empty controllers
      final success = await controller.login();
      expect(success, isFalse);
      expect(controller.currentUser.value, isNull);
    });

    test('loadSavedUser restores user model from persistent storage', () async {
      final storage = Get.find<StorageService>();
      await storage.write(AppConstants.storageKeyUserProfile, MockAuthRepository.demoTechnician.toJson());

      final controller = Get.put(AuthController(authRepository: Get.find<AuthRepository>()));
      controller.loadSavedUser();

      expect(controller.currentUser.value, isNotNull);
      expect(controller.currentUser.value?.name, equals('Rajesh Kumar'));
    });
  });
}
