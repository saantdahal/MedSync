import 'package:flutter/material.dart';

class ThemeService {
  static final ThemeService _instance = ThemeService._internal();

  factory ThemeService() {
    return _instance;
  }

  ThemeService._internal();

  Color _primaryColor = const Color(0xFF2563EB);
  Color _secondaryColor = const Color(0xFF7C3AED);

  Color get primaryColor => _primaryColor;
  Color get secondaryColor => _secondaryColor;

  void setPrimaryColor(Color color) {
    _primaryColor = color;
  }

  void setSecondaryColor(Color color) {
    _secondaryColor = color;
  }
}
