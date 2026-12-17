import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../app/routes/app_routes.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController({AuthRepository? authRepository})
      : _authRepository = authRepository ?? MockAuthRepository();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final forgotPasswordEmailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final forgotFormKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final isResetLoading = false.obs;
  final obscurePassword = true.obs;
  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  static const UserModel demoUser = MockAuthRepository.demoTechnician;

  @override
  void onInit() {
    super.onInit();
    loadSavedUser();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    forgotPasswordEmailController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  Future<bool> login() async {
    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      return false;
    }

    isLoading.value = true;
    try {
      final user = await _authRepository.login(
        emailController.text,
        passwordController.text,
      );
      await _onLoginSuccess(user);
      return true;
    } catch (e) {
      isLoading.value = false;
      Helpers.showError(
        e.toString().replaceAll('Exception: ', ''),
        title: 'Authentication Failed',
      );
      return false;
    }
  }

  Future<void> demoLogin() async {
    isLoading.value = true;
    emailController.text = 'demo@fieldserv.com';
    passwordController.text = 'demo123';
    try {
      final user = await _authRepository.demoLogin();
      await _onLoginSuccess(user);
    } catch (e) {
      isLoading.value = false;
      Helpers.showError('Unable to log in with demo account.');
    }
  }

  Future<void> _onLoginSuccess(UserModel user) async {
    currentUser.value = user;
    final storage = Get.find<StorageService>();
    await storage.write(AppConstants.storageKeyIsLoggedIn, true);
    await storage.write(AppConstants.storageKeyUserId, user.id);
    await storage.write(AppConstants.storageKeyUserProfile, user.toJson());
    isLoading.value = false;
    if (Get.context != null) {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  Future<void> sendPasswordReset() async {
    if (forgotFormKey.currentState == null ||
        !forgotFormKey.currentState!.validate()) {
      return;
    }

    isResetLoading.value = true;
    try {
      await _authRepository.sendPasswordReset(forgotPasswordEmailController.text);
      isResetLoading.value = false;
      if (Get.context != null) {
        Get.back(); // close sheet
      }
      Helpers.showSuccess(
        'Password reset link sent to ${forgotPasswordEmailController.text}',
        title: 'Email Sent',
      );
      forgotPasswordEmailController.clear();
    } catch (e) {
      isResetLoading.value = false;
      Helpers.showError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> logout() async {
    final confirmed = await Helpers.showConfirmation(
      title: 'Sign Out',
      message: 'Are you sure you want to sign out of your technician account?',
      confirmText: 'Sign Out',
      confirmColor: Colors.red,
    );

    if (!confirmed) return;

    final storage = Get.find<StorageService>();
    await storage.write(AppConstants.storageKeyIsLoggedIn, false);
    await storage.remove(AppConstants.storageKeyUserId);
    currentUser.value = null;
    emailController.clear();
    passwordController.clear();
    Get.offAllNamed(AppRoutes.login);
  }

  bool get isLoggedIn {
    final storage = Get.find<StorageService>();
    return storage.read<bool>(AppConstants.storageKeyIsLoggedIn) ?? false;
  }

  void loadSavedUser() {
    final storage = Get.find<StorageService>();
    final userData = storage.read<Map<String, dynamic>>(
      AppConstants.storageKeyUserProfile,
    );
    if (userData != null) {
      currentUser.value = UserModel.fromJson(Map<String, dynamic>.from(userData));
    }
  }
}
