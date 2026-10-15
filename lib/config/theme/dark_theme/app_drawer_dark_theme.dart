import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppDrawerDarkTheme {
  AppDrawerDarkTheme._();

  static DrawerThemeData drawerThemeDataDark = DrawerThemeData(
    backgroundColor: AppColors.blackColor,
    elevation: 20,
    shadowColor: AppColors.whiteColor,
    scrimColor: const Color(0xFF0B0B0B).withValues(alpha: .9),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
    ),
  );
}
