import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medsyncplus/core/services/theme_service.dart';

void main() {
  group('ThemeService', () {
    late ThemeService themeService;

    setUp(() {
      themeService = ThemeService();
    });

    test('should return default primary color', () {
      expect(themeService.primaryColor, const Color(0xFF2563EB));
    });

    test('should return default secondary color', () {
      expect(themeService.secondaryColor, const Color(0xFF7C3AED));
    });

    test('should set primary color', () {
      const newColor = Color(0xFFFF0000);
      themeService.setPrimaryColor(newColor);
      expect(themeService.primaryColor, newColor);
    });

    test('should set secondary color', () {
      const newColor = Color(0xFF00FF00);
      themeService.setSecondaryColor(newColor);
      expect(themeService.secondaryColor, newColor);
    });

    test('should be singleton', () {
      final instance1 = ThemeService();
      final instance2 = ThemeService();
      expect(identical(instance1, instance2), true);
    });
  });
}
