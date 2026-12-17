import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/onboarding_controller.dart';
import '../repositories/auth_repository.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => MockAuthRepository());
    Get.lazyPut<AuthController>(
      () => AuthController(authRepository: Get.find<AuthRepository>()),
    );
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
