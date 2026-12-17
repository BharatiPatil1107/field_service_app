import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  void _showForgotPasswordSheet(BuildContext context) {
    controller.forgotPasswordEmailController.text =
        controller.emailController.text;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 24,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Form(
            key: controller.forgotFormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.divider,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                AppSpacing.gapV16,
                Text('Reset Password', style: AppTextStyles.h3),
                AppSpacing.gapV8,
                Text(
                  'Enter your technician email to receive instructions for password recovery.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                AppSpacing.gapV24,
                AppTextField(
                  controller: controller.forgotPasswordEmailController,
                  label: 'Registered Email',
                  hint: 'technician@fieldserv.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                AppSpacing.gapV24,
                Obx(
                  () => AppButton(
                    label: 'Send Reset Link',
                    isExpanded: true,
                    size: AppButtonSize.large,
                    isLoading: controller.isResetLoading.value,
                    onPressed: controller.sendPasswordReset,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSpacing.gapV32,
                // App Logo & Branding Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.primarySurfaceDark
                              : AppColors.primarySurface,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.engineering,
                          size: 44,
                          color: AppColors.primary,
                        ),
                      ),
                      AppSpacing.gapV16,
                      Text(
                        AppConstants.appName,
                        style: AppTextStyles.h2.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      AppSpacing.gapV4,
                      Text(
                        AppConstants.appTagline,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
                AppSpacing.gapV48,

                // Welcome Back Header
                Text('Sign In', style: AppTextStyles.h3),
                AppSpacing.gapV4,
                Text(
                  'Enter your credentials to access field operations and routes.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                AppSpacing.gapV32,

                // Email input
                AppTextField(
                  controller: controller.emailController,
                  label: 'Email Address',
                  hint: 'technician@fieldserv.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: Validators.email,
                ),
                AppSpacing.gapV16,

                // Password input
                Obx(
                  () => AppTextField(
                    controller: controller.passwordController,
                    label: 'Password',
                    hint: '••••••••',
                    prefixIcon: Icons.lock_outlined,
                    obscureText: controller.obscurePassword.value,
                    textInputAction: TextInputAction.done,
                    validator: Validators.password,
                    onSubmitted: (_) => controller.login(),
                    suffix: IconButton(
                      icon: Icon(
                        controller.obscurePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 20,
                      ),
                      onPressed: controller.togglePasswordVisibility,
                    ),
                  ),
                ),
                AppSpacing.gapV8,

                // Forgot Password link
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => _showForgotPasswordSheet(context),
                    child: Text(
                      'Forgot Password?',
                      style: AppTextStyles.button.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                AppSpacing.gapV16,

                // Sign In Button
                Obx(
                  () => AppButton(
                    label: 'Sign In',
                    onPressed: controller.login,
                    isLoading: controller.isLoading.value,
                    isExpanded: true,
                    size: AppButtonSize.large,
                  ),
                ),
                AppSpacing.gapV16,

                // Divider OR
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: AppSpacing.paddingHorizontalLg,
                      child: Text(
                        'OR',
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                AppSpacing.gapV16,

                // Demo Login Action Button
                Obx(
                  () => AppButton(
                    label: 'Quick Demo Login (Rajesh Kumar)',
                    onPressed: controller.demoLogin,
                    isLoading: controller.isLoading.value,
                    isExpanded: true,
                    variant: AppButtonVariant.outline,
                    size: AppButtonSize.large,
                    icon: Icons.play_arrow_rounded,
                  ),
                ),
                AppSpacing.gapV24,

                // Demo Credentials Hint
                Container(
                  padding: AppSpacing.paddingLg,
                  decoration: BoxDecoration(
                    color: AppColors.infoLight,
                    borderRadius: AppSpacing.borderRadiusMd,
                    border: Border.all(
                      color: AppColors.info.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            size: 16,
                            color: AppColors.info,
                          ),
                          AppSpacing.gapH8,
                          Text(
                            'Demo Credentials',
                            style: AppTextStyles.labelMedium.copyWith(
                              color: AppColors.info,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.gapV8,
                      Text(
                        'Email: demo@fieldserv.com',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Password: demo123',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Role: Senior Technician • Ahmedabad/Gandhinagar',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                AppSpacing.gapV32,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
