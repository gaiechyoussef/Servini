import 'package:flutter/material.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

Future<TimeOfDay?> showTimePickerWidget(BuildContext context) {
  return showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
    initialEntryMode: TimePickerEntryMode.input,
    builder: (BuildContext context, Widget? child) {
      final backgroundColor = _getBackgroundColor(context);
      final surfaceColor = _getSurfaceColor(context);
      final textColor = _getTextColor(context);
      final secondaryColor = _getSecondaryColor(context);
      final hintColor = _getHintColor(context);

      return Theme(
        data: Theme.of(context).copyWith(
          timePickerTheme: TimePickerThemeData(
            backgroundColor: backgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            helpTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: textColor,
                ),
            dialTextStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: textColor,
                ),
            hourMinuteTextStyle:
                Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: textColor,
                    ),
            dayPeriodTextStyle:
                Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: textColor,
                    ),
            dayPeriodColor: WidgetStateColor.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.orangeFF4B26;
              }
              return secondaryColor;
            }),
            dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.whiteColor;
              }
              return textColor;
            }),
            cancelButtonStyle: TextButton.styleFrom(
              backgroundColor: secondaryColor,
              foregroundColor: textColor,
              textStyle: Theme.of(context).textTheme.bodyMedium,
            ),
            confirmButtonStyle: TextButton.styleFrom(
              backgroundColor: secondaryColor,
              foregroundColor: textColor,
              textStyle: Theme.of(context).textTheme.bodyMedium,
            ),
            dialBackgroundColor: secondaryColor,
            dialHandColor: AppColors.orangeFF4B26,
            hourMinuteColor: WidgetStateColor.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.orangeFF4B26;
              }
              return secondaryColor;
            }),
            hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.whiteColor;
              }
              return textColor;
            }),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: AppBorderRadius.mediumBorderRadius,
                borderSide: BorderSide(color: secondaryColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppBorderRadius.mediumBorderRadius,
                borderSide: BorderSide(color: secondaryColor),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: AppBorderRadius.mediumBorderRadius,
                borderSide: BorderSide(color: AppColors.orangeFF4B26),
              ),
              labelStyle: TextStyle(color: textColor),
              hintStyle: TextStyle(color: hintColor),
              fillColor: surfaceColor,
              filled: true,
            ),
          ),
          colorScheme: ColorScheme.light(
            primary: AppColors.orangeFF4B26,
            onPrimary: AppColors.whiteColor,
            surface: surfaceColor,
            onSurface: textColor,
          ),
        ),
        child: child!,
      );
    },
  );
}

Color _getBackgroundColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? AppColors.blackColor
      : AppColors.whiteColor;
}

Color _getSurfaceColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? AppColors.blackColor
      : AppColors.whiteColor;
}

Color _getTextColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? AppColors.whiteColor
      : AppColors.black080D1C;
}

Color _getSecondaryColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? AppColors.blackColor
      : AppColors.greyF0F0F0;
}

Color _getHintColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? AppColors.blackColor
      : AppColors.greyD5D5D5;
}
