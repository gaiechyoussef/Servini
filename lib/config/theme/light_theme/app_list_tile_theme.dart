import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppListTileTheme {
  AppListTileTheme._();
  static const ListTileThemeData listTileThemeDataLight = ListTileThemeData(
    titleTextStyle: TextStyle(
      fontFamily: "Roboto",
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.0,
      color: AppColors.black080D1C,
    ),
    horizontalTitleGap: 4.0,
    minLeadingWidth: 0.0,
    contentPadding: EdgeInsets.zero,
    titleAlignment: ListTileTitleAlignment.center,
    minVerticalPadding: 0.0,
    dense: true,
    visualDensity: VisualDensity(vertical: -4.0),
  );
}
