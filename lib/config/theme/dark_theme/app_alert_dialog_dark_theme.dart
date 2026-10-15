import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppDialogDarkTheme {
  AppDialogDarkTheme._();
  static const DialogThemeData alertDialogThemeDataDark = DialogThemeData(
    actionsPadding: EdgeInsets.only(
      left: 68,
      right: 55,
    ),
    alignment: Alignment.center,
    backgroundColor: AppColors.whiteColor,
    elevation: 5.0,
    shadowColor: Color(0x00000046),
    shape: RoundedRectangleBorder(
      borderRadius: AppBorderRadius.largeBorderRadius,
    ),
    titleTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 18,
      height: 1.3,
      color: AppColors.blackColor,
      fontFamily: "Roboto",
    ),
    contentTextStyle: TextStyle(
      fontWeight: FontWeight.w300,
      fontSize: 16,
      height: 1.3,
      color: AppColors.blackColor,
      fontFamily: "Roboto",
    ),
  );
}
