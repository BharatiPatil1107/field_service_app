import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/services/theme_service.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static bool get _isDark {
    try {
      if (Get.isRegistered<ThemeService>()) {
        final mode = ThemeService.to.themeMode;
        if (mode == ThemeMode.dark) return true;
        if (mode == ThemeMode.light) return false;
      }
      return Get.isDarkMode;
    } catch (_) {
      return false;
    }
  }

  static Color get _primaryTextColor =>
      _isDark ? AppColors.textPrimaryDark : AppColors.scaffoldDark;

  static Color get _secondaryTextColor =>
      _isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

  static Color get _tertiaryTextColor =>
      _isDark ? AppColors.textSecondaryDark : AppColors.textTertiary;

  // Headings
  static TextStyle get h1 => TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: _primaryTextColor,
    height: 1.3,
  );

  static TextStyle get h2 => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: _primaryTextColor,
    height: 1.3,
  );

  static TextStyle get h3 => TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: _primaryTextColor,
    height: 1.3,
  );

  static TextStyle get h4 => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: _primaryTextColor,
    height: 1.4,
  );

  // Body
  static TextStyle get bodyLarge => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: _primaryTextColor,
    height: 1.5,
  );

  static TextStyle get bodyMedium => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: _primaryTextColor,
    height: 1.5,
  );

  static TextStyle get bodySmall => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _secondaryTextColor,
    height: 1.5,
  );

  // Labels
  static TextStyle get labelLarge => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: _primaryTextColor,
    height: 1.4,
  );

  static TextStyle get labelMedium => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: _primaryTextColor,
    height: 1.4,
  );

  static TextStyle get labelSmall => TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: _secondaryTextColor,
    height: 1.4,
    letterSpacing: 0.5,
  );

  // Button
  static const TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.3,
  );

  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.3,
  );

  // Caption
  static TextStyle get caption => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _tertiaryTextColor,
    height: 1.4,
  );

  static TextStyle get overline => TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: _isDark ? const Color(0xFF93C5FD) : AppColors.textSecondary,
    letterSpacing: 1.0,
    height: 1.4,
  );
}
