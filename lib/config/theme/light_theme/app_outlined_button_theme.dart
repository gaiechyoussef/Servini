import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppOutlinedButtonTheme {
  AppOutlinedButtonTheme._();
  static final OutlinedButtonThemeData outlinedButtonThemeDataLight =
      OutlinedButtonThemeData(
    style: _outlinedButtonStyle,
  );

  static final ButtonStyle _outlinedButtonStyle = ButtonStyle(
    fixedSize: WidgetStateProperty.all<Size>(
      const Size(
        double.maxFinite,
        50,
      ),
    ),
    backgroundColor: WidgetStateProperty.all<Color>(
      AppColors.whiteColor,
    ),
    elevation: WidgetStateProperty.all<double>(0.0),
    shape: WidgetStateProperty.all<OutlinedBorder>(
      const RoundedRectangleBorder(
        borderRadius: AppBorderRadius.normalBorderRadius,
      ),
    ),
    side: WidgetStateProperty.all<BorderSide>(
      BorderSide(
        width: 2,
        color: AppColors.lighBlack1C1C1C,
      ),
    ),
    foregroundColor: WidgetStateProperty.all(
      AppColors.blackColor,
    ),
    splashFactory: NoSplash.splashFactory,
    textStyle: WidgetStateProperty.all<TextStyle>(
      const TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
        fontSize: 14,
        height: 1.0,
        color: AppColors.blackColor,
        letterSpacing: 0,
      ),
    ),
  );
}
