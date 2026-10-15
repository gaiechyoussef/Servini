import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppInputDecorationTheme {
  AppInputDecorationTheme._();
  static InputDecorationTheme inputDecorationDarkTheme =
      const InputDecorationTheme(
    filled: true,
    fillColor: AppColors.black131216,
    floatingLabelBehavior: FloatingLabelBehavior.never,
    floatingLabelStyle: TextStyle(
      color: AppColors.whiteColor,
      fontSize: 14,
      fontFamily: "Poppins",
      fontWeight: FontWeight.w400,
      letterSpacing: 0.15,
    ),
    errorStyle: TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 10,
      height: 1,
      fontFamily: "Poppins",
      color: AppColors.redE14D5A,
    ),
    labelStyle: TextStyle(
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
      fontSize: 16,
      height: 1,
      color: AppColors.whiteColor,
      fontFamily: 'Poppins',
    ),
    hintStyle: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      height: 1,
      color: AppColors.blue64748B,
      fontFamily: 'Poppins',
    ),
    isDense: true,
    errorBorder: OutlineInputBorder(
      borderRadius: AppBorderRadius.smallBorderRadius,
      borderSide: BorderSide(
        color: AppColors.primaryColor,
        width: 1,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: AppBorderRadius.smallBorderRadius,
      borderSide: BorderSide(
        color: AppColors.whiteColor,
        width: 1,
      ),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: AppBorderRadius.smallBorderRadius,
      borderSide: BorderSide(
        color: AppColors.blue64748B,
        width: 1,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: AppBorderRadius.smallBorderRadius,
      borderSide: BorderSide(
        color: Colors.blueAccent,
        width: 1,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: AppBorderRadius.smallBorderRadius,
      borderSide: BorderSide(
        color: AppColors.blue64748B,
        width: 1,
      ),
    ),
    contentPadding: EdgeInsets.only(
      left: 0,
      top: 15,
      bottom: 14,
    ),
    iconColor: AppColors.primaryColor,
    counterStyle: TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14.0,
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),
  );
}
