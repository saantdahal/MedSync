import 'package:flutter/material.dart';
import 'package:medsyncplus/core/theme/colors.dart';
import 'package:medsyncplus/core/theme/text_style.dart';
import 'package:medsyncplus/core/theme/theme_variables.dart';
import 'package:medsyncplus/core/services/theme_service.dart';

class ButtonThemes {
  static ElevatedButtonThemeData get elevatedButtonThemeData {
    return ElevatedButtonThemeData(
      style: ButtonStyle(
        elevation: MaterialStateProperty.all(0),
        //change background depending on state of the button
        backgroundColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return ColorsLight.disabledContainer;
          } else if (states.contains(MaterialState.error)) {
            return ColorsLight.background;
          } else {
            return ThemeService().primaryColor; // Use dynamic primary color
          }
        }),
        //change ripple color depending on state of the button
        overlayColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return null;
          } else if (states.contains(MaterialState.error)) {
            return ColorsLight.error.withOpacity(0.2);
          } else if (states.contains(MaterialState.disabled)) {
            return null;
          }
          return ColorsLight.surface.withOpacity(0.2);
        }),
        padding: MaterialStateProperty.all(
          const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: 14,
          ),
        ),
        //change text color depending on state of the button
        foregroundColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return ColorsLight.disabledText;
          } else if (states.contains(MaterialState.error)) {
            return ColorsLight.error;
          } else {
            return ColorsLight.onPrimary;
          }
        }),
        //textstyle always the same
        textStyle:
            MaterialStateProperty.all(CustomTextStyle.buttonMedium.style),
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ThemeVariables.buttonBorderRadius,
            ),
          ),
        ),
      ),
    );
  }

  static ChipThemeData get chipThemeData {
    return ChipThemeData(
      elevation: 0,
      //background color depending on state of the button
      color: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.disabled)) {
          return ColorsLight.disabledContainer;
        } else if (states.contains(MaterialState.selected)) {
          return ThemeService().primaryColor; // Use dynamic primary color
        } else {
          return ColorsLight.primary50;
        }
      }),
      labelStyle: CustomTextStyle.labelSmall.style.copyWith(
        color: ThemeService().primaryColor, // Use dynamic primary color
      ),
      shape: RoundedRectangleBorder(
        side: const BorderSide(
          color: Colors.transparent,
          width: 0,
        ),
        borderRadius: BorderRadius.circular(
          ThemeVariables.buttonBorderRadius,
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 3,
      ),
    );
  }
}
