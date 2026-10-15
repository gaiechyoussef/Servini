import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppIconButtonDarkTheme {
  AppIconButtonDarkTheme._();
  static final IconButtonThemeData appIconButtonThemeDataDark =
      IconButtonThemeData(
    style: _iconButtonStyle,
  );
  static final ButtonStyle _iconButtonStyle = ButtonStyle(
    iconColor: WidgetStateProperty.all(AppColors.whiteColor),
    backgroundColor: WidgetStateProperty.all(AppColors.whiteColor),
    foregroundColor: WidgetStateProperty.all(AppColors.whiteColor),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.zero),
    textStyle: WidgetStateProperty.all<TextStyle>(
      const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 16,
        fontWeight: FontWeight.w500,
        decoration: TextDecoration.underline,
        color: AppColors.whiteColor,
        decorationColor: AppColors.whiteColor,
        decorationThickness: 2,
      ),
    ),
    elevation: WidgetStateProperty.resolveWith<double>(
      (Set<WidgetState> states) => 0.0,
    ),
  );
}
