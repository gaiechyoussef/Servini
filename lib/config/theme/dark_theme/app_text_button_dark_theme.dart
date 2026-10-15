import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppTextButtonDarkTheme {
  AppTextButtonDarkTheme._();
  static final TextButtonThemeData textButtonThemeDataDark =
      TextButtonThemeData(
    style: _textButtonStyle,
  );
  static final ButtonStyle _textButtonStyle = ButtonStyle(
    backgroundColor: WidgetStateProperty.all(AppColors.black1C1C1C),
    foregroundColor: WidgetStateProperty.all(Colors.transparent),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.zero),
    textStyle: WidgetStateProperty.all<TextStyle>(
      const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        shadows: [
          Shadow(
            color: AppColors.whiteColor,
            offset: Offset(0, -1),
          ),
        ],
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
