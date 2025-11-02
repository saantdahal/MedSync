import 'package:flutter/material.dart';
import 'package:medsyncplus/core/theme/button_theme.dart';
import 'package:medsyncplus/core/theme/text_style.dart';
import 'package:medsyncplus/core/services/theme_service.dart';

class CustomTheme {
  static const String fontFamily = 'Switzer';

  ColorScheme get colorSchemeLight => ColorScheme(
        brightness: Brightness.light,
        primary: ThemeService().primaryColor,
        onPrimary: ColorsLight.onPrimary,
        primaryContainer: ColorsLight.primary50,
        onPrimaryContainer: ThemeService().primaryColor,
        secondary: ThemeService().secondaryColor,
        onSecondary: ColorsLight.onSecondary,
        error: ColorsLight.error,
        onError: ColorsLight.onError,
        background: ColorsLight.background,
        onBackground: ColorsLight.text500,
        surface: ColorsLight.surface,
        onSurface: ColorsLight.text500,
      );

  ThemeData get themeData {
    return ThemeData(
      colorScheme: colorSchemeLight,
      fontFamily: fontFamily,
      appBarTheme: AppBarTheme(
        backgroundColor: ColorsLight.surface,
        foregroundColor: ColorsLight.text500,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: CustomTextStyle.appBarTitleMedium.style.copyWith(
          color: ColorsLight.text500,
        ),
        titleSpacing: 0,
        iconTheme: const IconThemeData(
          color: ColorsLight.divider,
          size: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(ThemeVariables.appbarBorderRadius),
        ),
        toolbarHeight: 64,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: ColorsLight.surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            ThemeVariables.contentCardBorderRadius,
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        backgroundColor: ColorsLight.surface,
        showUnselectedLabels: false,
        selectedLabelStyle: CustomTextStyle.labelSmall.style.copyWith(
          color: ThemeService().primaryColor, // Use dynamic primary color
        ),
        selectedItemColor:
            ThemeService().primaryColor, // Use dynamic primary color
        unselectedIconTheme: const IconThemeData(
          color: ColorsLight.text200,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor:
            ThemeService().secondaryColor, // Use dynamic secondary color
        foregroundColor: ColorsLight.text500,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            ThemeVariables.floatingActionButtonBorderRadius,
          ),
        ),
        iconSize: 32,
        sizeConstraints: const BoxConstraints.tightFor(
          width: 56,
          height: 56,
        ),
      ),
      elevatedButtonTheme: ButtonThemes.elevatedButtonThemeData,
      chipTheme: ButtonThemes.chipThemeData,
      tabBarTheme: TabBarThemeData(
        splashFactory: InkRipple.splashFactory,
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: CustomTextStyle.labelSmall.style,
        unselectedLabelStyle: CustomTextStyle.labelSmall.style,
        unselectedLabelColor: ColorsLight.text300,
      ),
      //inputDecorationTheme: InputThemes.inputDecorationTheme,
      dividerTheme: const DividerThemeData(
        color: ColorsLight.border,
        space: 0,
        thickness: 1,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return ColorsLight.disabledContainer;
          } else if (states.contains(MaterialState.selected)) {
            return ColorsLight.primary500;
          } else {
            return Colors.transparent;
          }
        }),
        side: const BorderSide(
          color: ColorsLight.divider,
          width: ThemeVariables.borderWidth,
        ),
        checkColor: MaterialStateProperty.all(ColorsLight.onPrimary),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(ThemeVariables.checkboxBorderRadius),
        ),
      ),
      dialogBackgroundColor: ColorsLight.surface,
      dialogTheme: const DialogThemeData(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeVariables.dialogBorderRadius),
          ),
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbVisibility: WidgetStateProperty.all(true),
        thumbColor: WidgetStateProperty.all(ColorsLight.divider),
        interactive: true,
        radius: const Radius.circular(8),
      ),
    );
  }
}

class ColorsLight {
  static const Color primary500 = Color(0xFF2196F3); // Primary blue (blue 500)
  static const Color primary400 = Color(0xFF42A5F5); // primary 400
  static const Color primary200 = Color(0xFF90CAF9); // primary 400
  static const Color primary100 = Color(0xFFBBDEFB); // primary 400
  static const Color primary50 = Color(0xFFE3F2FD); // primary 400
  static const Color onPrimary = Color(0XFFFFFFFF); // additional white

  static const Color secondary = Color(0XFFFFAA2C); //secondary 500
  static const Color onSecondary = Color(0XFFFFFFFF); // additional white

  static const Color text500 = Color(0XFF1E232E); // text 500
  static const Color text400 = Color(0XFF4B4F58); // text 400
  static const Color text300 = Color(0XFF787B82); // text 300
  static const Color text200 = Color(0XFFA5A7AB); // text 200
  static const Color text100 = Color(0XFFD2D3D5); // text 100

  static const Color error = Color(0XFFE82E45); // alert 500
  static const Color onError = Color(0XFFFFFFFF); // additional white

  static const Color divider = Color(0XFFC5CAD4); // divider 300
  static const Color dividerLight = Color(0XFFF3F4F6); // divider 100
  static const Color border = Color(0XFFDCDFE5); // divider 300

  static const Color background = Color(0XFFF2F2F3); // background 500
  static const Color surface = Color(0XFFFFFFFF); // additional white

  static const Color disabledContainer = Color(0XFFDCDFE5); // divider 300
  static const Color disabledText = Color(0XFFA5A7AB); // text 200
}

class ThemeVariables {
  static const double appbarBorderRadius = 16;
  static const double contentCardBorderRadius = 16;
  static const double itemCardBorderRadius = 12;
  static const double verticalCard = 12;
  static const double horizontalCard = 8;
  static const double buttonBorderRadius = 40; // pill shaped
  static const double smallButtonBorderRadius = 40; // pill shaped
  static const double textBorderRadius = 4; // pill shaped
  static const double cardPaddingWidth = 24;
  static const double cardPaddingHeight = 16;
  static const double floatingActionButtonBorderRadius = 100;
  static const double inputFieldBorderRadius = 8;
  static const double checkboxBorderRadius = 4;
  static const double dialogBorderRadius = 16;

  static const double sheetPaddingWidth = 32;
  static const double sheetPaddingHeight = 24;

  static const double borderWidth = 1;
}
