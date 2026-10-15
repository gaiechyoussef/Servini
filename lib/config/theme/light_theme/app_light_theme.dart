import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/theme/light_theme/app_check_box_light_theme.dart';
import 'package:srp/config/theme/theme.dart';

class AppLightTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: false,
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.whiteF4F4F4,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: AppTextTheme.textThemeLight,
    elevatedButtonTheme: AppElevatedButtonTheme.elevatedButtonThemeDataLight,
    outlinedButtonTheme: AppOutlinedButtonTheme.outlinedButtonThemeDataLight,
    inputDecorationTheme: AppInputDecorationTheme.inputDecorationTheme,
    textButtonTheme: AppTextButtonTheme.textButtonThemeDataLight,
    listTileTheme: AppListTileTheme.listTileThemeDataLight,
    dialogTheme: AppDialogTheme.alertDialogThemeDataLight,
    iconButtonTheme: AppIconButtonLightTheme.appIconButtonThemeDataLight,
    drawerTheme: AppDrawerLightTheme.drawerThemeDataLight,
    appBarTheme: const AppBarThemeData(
      backgroundColor: AppColors.whiteColor,
    ),
    checkboxTheme: AppCheckBoxLightTheme.checkBoxThemeDataLight,
    tabBarTheme: TabBarThemeData(
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      dividerColor: Colors.transparent,
      dividerHeight: 0,
      indicatorColor: Colors.transparent,
      indicator: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.primaryColor,
            width: 2.0,
          ),
        ),
      ),
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      indicatorSize: TabBarIndicatorSize.label,
      labelColor: AppColors.whiteColor,
      unselectedLabelColor: AppColors.whiteColor,
      labelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.none,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
