import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppCheckBoxDarkTheme {
  AppCheckBoxDarkTheme._();
  static final CheckboxThemeData checkBoxThemeDataDark = CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith(
      (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.orangeFF6B3F;
        }
        return AppColors.greyF0F0F0;
      },
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
      side: BorderSide.none,
    ),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}
