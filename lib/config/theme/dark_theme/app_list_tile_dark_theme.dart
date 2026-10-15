import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppListTileDarkTheme {
  AppListTileDarkTheme._();
  static const ListTileThemeData listTileThemeDataDark = ListTileThemeData(
    titleTextStyle: TextStyle(
      fontFamily: "Poppins",
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.0,
      color: AppColors.whiteColor,
    ),
    shape: RoundedRectangleBorder(
      side: BorderSide(
        color: AppColors.whiteColor,
        width: 1,
      ),
      borderRadius: AppBorderRadius.normalBorderRadius,
    ),
    tileColor: AppColors.black1C1C1C,
    horizontalTitleGap: 4.0,
    minLeadingWidth: 0.0,
    contentPadding: EdgeInsets.zero,
    titleAlignment: ListTileTitleAlignment.center,
    minVerticalPadding: 0.0,
    dense: true,
    isThreeLine: false,
    visualDensity: VisualDensity.compact,
  );
}
