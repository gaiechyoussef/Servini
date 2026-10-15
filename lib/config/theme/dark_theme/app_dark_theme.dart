import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/theme/dark_theme/app_check_box_dark_theme.dart';
import 'package:srp/config/theme/dark_theme/dark_theme.dart';

class AppDarkTheme {
  static ThemeData darkTheme = ThemeData(
    useMaterial3: false,
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.blackColor,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: AppTextDarkTheme.textThemeDark,
    elevatedButtonTheme: AppElevatedButtonDarkTheme.elevatedButtonThemeDataDark,
    outlinedButtonTheme: AppOutlinedButtonDarkTheme.outlinedButtonThemeDataDark,
    inputDecorationTheme: AppInputDecorationTheme.inputDecorationDarkTheme,
    textButtonTheme: AppTextButtonDarkTheme.textButtonThemeDataDark,
    listTileTheme: AppListTileDarkTheme.listTileThemeDataDark,
    dialogTheme: AppDialogDarkTheme.alertDialogThemeDataDark,
    iconTheme: const IconThemeData(
      color: AppColors.whiteColor,
    ),
    iconButtonTheme: AppIconButtonDarkTheme.appIconButtonThemeDataDark,
    drawerTheme: AppDrawerDarkTheme.drawerThemeDataDark,
    appBarTheme: const AppBarThemeData(
      backgroundColor: AppColors.black1C1C1C,
    ),
    checkboxTheme: AppCheckBoxDarkTheme.checkBoxThemeDataDark,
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
