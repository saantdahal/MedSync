import 'package:flutter/material.dart';
import 'package:medsyncplus/core/theme/custom_theme.dart';

enum TextColor {
  text500,
  text400,
  text300,
  text200,
  text100,
  onPrimary,
  primary,
  secondary,
  onSecondary,
  error,
}

extension CustomTextColorExtension on TextColor {
  Color get color {
    switch (this) {
      case TextColor.text500:
        return ColorsLight.text500;
      case TextColor.text400:
        return ColorsLight.text400;
      case TextColor.text300:
        return ColorsLight.text300;
      case TextColor.text200:
        return ColorsLight.text200;
      case TextColor.text100:
        return ColorsLight.text100;
      case TextColor.onPrimary:
        return ColorsLight.onPrimary;
      case TextColor.primary:
        return ColorsLight.primary400;
      case TextColor.secondary:
        return ColorsLight.secondary;
      case TextColor.error:
        return ColorsLight.error;
      case TextColor.onSecondary:
        return ColorsLight.onSecondary;
    }
  }
}
