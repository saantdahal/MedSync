import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum CustomTextStyle {
  ///size: 28 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 42px \
  ///USED FOR: big page titles
  titleLarge,

  ///size: 18 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 27px \
  ///USED FOR: small page titles
  titleMedium,

  ///size: 16 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 24px
  titleSmall,

  ///size: 14 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 21px \
  ///USED FOR: product name, category name, etc.
  headlineLarge,

  ///size: 14 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 21px \
  ///USED FOR: app bar
  appBarTitleMedium,

  ///size: 16 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 24px \
  ///USED FOR: bigger app bar
  appBarTitleLarge,

  ///size: 18 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 27px \
  buttonMedium,

  ///size: 12 \
  ///weight: 600 \
  ///letterSpacing: 0 \
  ///lineHeight: 18px \
  buttonSmall,

  ///size: 14 \
  ///weight: 500 \
  ///letterSpacing: 0 \
  ///lineHeight: 21px \
  bodyMedium,

  ///size: 12 \
  ///weight: 500 \
  ///letterSpacing: 0 \
  ///lineHeight: 18px \
  bodySmall,

  ///size: 12 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 18px \
  labelSmall,

  ///size: 14 \
  ///weight: 700 \
  ///letterSpacing: 0 \
  ///lineHeight: 21px \
  inputLabelMedium,

  ///size: 14 \
  ///weight: 600 \
  ///letterSpacing: 0 \
  ///lineHeight: 21px \
  inputLabelMediumLight,
}

extension CustomTextStyleExtension on CustomTextStyle {
  TextStyle get style {
    const String fontFamily = 'Switzer';
    switch (this) {
      case CustomTextStyle.titleLarge:
        return TextStyle(
          fontSize: 28.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.titleMedium:
        return TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.titleSmall:
        return TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.headlineLarge:
        return TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.appBarTitleMedium:
        return TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.appBarTitleLarge:
        return TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.buttonMedium:
        return TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.buttonSmall:
        return TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.bodyMedium:
        return TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.bodySmall:
        return TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.labelSmall:
        return TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.inputLabelMedium:
        return TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
      case CustomTextStyle.inputLabelMediumLight:
        return TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          height: 1.5,
          fontFamily: fontFamily,
        );
    }
  }
}
