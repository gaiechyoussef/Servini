import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppDrawerLightTheme {
  AppDrawerLightTheme._();

  static const DrawerThemeData drawerThemeDataLight = DrawerThemeData(
    backgroundColor: AppColors.whiteColor,
    elevation: 0,
    shadowColor: Color(0x40000000),
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
    ),
  );
}
