import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppIconButtonLightTheme {
  AppIconButtonLightTheme._();
  static final IconButtonThemeData appIconButtonThemeDataLight =
      IconButtonThemeData(
    style: _iconButtonStyle,
  );
  static final ButtonStyle _iconButtonStyle = ButtonStyle(
    iconColor: WidgetStateProperty.all(AppColors.blackColor),
    backgroundColor: WidgetStateProperty.all(AppColors.blackColor),
    foregroundColor: WidgetStateProperty.all(AppColors.blackColor),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.zero),
    textStyle: WidgetStateProperty.all<TextStyle>(
      const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 16,
        fontWeight: FontWeight.w500,
        decoration: TextDecoration.underline,
        shadows: [
          Shadow(
            color: AppColors.blackColor,
            offset: Offset(0, -1),
          ),
        ],
        color: AppColors.blackColor,
        decorationColor: AppColors.blackColor,
        decorationThickness: 2,
      ),
    ),
    elevation: WidgetStateProperty.resolveWith<double>(
      (Set<WidgetState> states) => 0.0,
    ),
  );
}
