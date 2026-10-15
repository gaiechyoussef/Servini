import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppElevatedButtonDarkTheme {
  AppElevatedButtonDarkTheme._();
  static final ElevatedButtonThemeData elevatedButtonThemeDataDark =
      ElevatedButtonThemeData(
    style: _elevatedButtonStyle,
  );
  static final ButtonStyle _elevatedButtonStyle = ButtonStyle(
    fixedSize: WidgetStateProperty.resolveWith<Size>(
      (Set<WidgetState> states) => const Size(
        double.maxFinite,
        50,
      ),
    ),
    backgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return AppColors.orangeFFD1C4;
      } else {
        return AppColors.secondaryColor;
      }
    }),
    textStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          fontSize: 14,
          height: 1.0,
          color: AppColors.grey969696,
          letterSpacing: 0,
        );
      } else {
        return const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          fontSize: 14,
          height: 1.0,
          color: AppColors.blackColor,
          letterSpacing: 0,
        );
      }
    }),
    splashFactory: NoSplash.splashFactory,
    foregroundColor: WidgetStateProperty.all(AppColors.blackColor),
    elevation: WidgetStateProperty.resolveWith<double>(
      (Set<WidgetState> states) => 0.0,
    ),
    shape: WidgetStateProperty.resolveWith<OutlinedBorder>(
      (states) => const RoundedRectangleBorder(
        borderRadius: AppBorderRadius.normalBorderRadius,
      ),
    ),
    padding: WidgetStateProperty.resolveWith<EdgeInsetsGeometry>(
      (states) => const EdgeInsets.symmetric(
        vertical: 10,
      ),
    ),
  );
}
