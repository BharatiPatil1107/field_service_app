import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/core/services/theme_service.dart';
import '../test_helper.dart';

void main() {
  setUp(() async {
    await setupTestServices();
  });

  group('ThemeService Tests', () {
    test('initial theme is loaded', () {
      final themeService = ThemeService.to;
      expect(themeService.themeMode, isNotNull);
    });

    test('setThemeMode updates theme to light and dark', () async {
      final themeService = ThemeService.to;

      await themeService.setThemeMode(ThemeMode.light);
      expect(themeService.themeMode, equals(ThemeMode.light));

      await themeService.setThemeMode(ThemeMode.dark);
      expect(themeService.themeMode, equals(ThemeMode.dark));
    });

    test('toggleTheme alternates between light and dark', () async {
      final themeService = ThemeService.to;

      await themeService.setThemeMode(ThemeMode.light);
      themeService.toggleTheme();
      expect(themeService.themeMode, equals(ThemeMode.dark));

      themeService.toggleTheme();
      expect(themeService.themeMode, equals(ThemeMode.light));
    });
  });
}
