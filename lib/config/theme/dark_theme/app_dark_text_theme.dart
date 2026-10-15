import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/text_sizes/app_text_size.dart';

class AppTextDarkTheme {
  /// Font weights
  // static const FontWeight _light = FontWeight.w300;
  /*static const FontWeight _regular = FontWeight.w400;
  static const FontWeight _medium = FontWeight.w500;
  static const FontWeight _bold = FontWeight.w700;*/

  static TextTheme textThemeDark = TextTheme(
    displayLarge: _displayLarge,
    displayMedium: _displayMedium,
    displaySmall: _displaySmall,
    headlineMedium: _headlineMedium,
    headlineSmall: _headlineSmall,
    titleLarge: _titleLarge,
    titleMedium: _titleMedium,
    titleSmall: _titleSmall,
    bodyLarge: _bodyLarge,
    bodyMedium: _bodyMedium,
    headlineLarge: _headlineLarge,
    bodySmall: _bodySmall,
    labelSmall: _labelSmall,
    labelMedium: _labelMedium,
  );
}

TextStyle _bodySmall = TextStyle(
  color: AppColors.whiteColor,
  fontSize: 12,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
);

TextStyle _headlineLarge = TextStyle(
  fontWeight: FontWeight.w700,
  height: AppTextSize.charHeight,
  color: AppColors.whiteColor,
  fontSize: 12,
);
TextStyle _titleLarge = TextStyle(
  color: AppColors.whiteColor,
  fontWeight: FontWeight.w700,
  fontSize: 18,
  height: AppTextSize.charHeight,
);

TextStyle _titleMedium = TextStyle(
  fontSize: AppTextSize.subTitleSize,
  fontWeight: FontWeight.w600,
  height: AppTextSize.charHeight,
  color: AppColors.black080D1C,
);

TextStyle _displayLarge = TextStyle(
  color: AppColors.whiteColor,
  fontSize: 20,
  fontWeight: FontWeight.w700,
  height: AppTextSize.charHeight,
);

TextStyle _displaySmall = TextStyle(
  color: AppColors.whiteColor,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  fontSize: 16,
);
TextStyle _displayMedium = TextStyle(
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  fontSize: AppTextSize.mediumSize,
  color: AppColors.whiteColor,
);

TextStyle _headlineMedium = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.w600,
  height: AppTextSize.charHeight,
  color: AppColors.whiteColor,
);

TextStyle _headlineSmall = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  color: AppColors.whiteColor,
);

TextStyle _titleSmall = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w500,
  height: AppTextSize.charHeight,
  color: AppColors.whiteColor,
);

TextStyle _bodyLarge = TextStyle(
  fontSize: AppTextSize.largeSize,
  fontWeight: FontWeight.w800,
  height: AppTextSize.charHeight,
  color: AppColors.black080D1C,
);

TextStyle _bodyMedium = TextStyle(
  fontSize: AppTextSize.mediumSize,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  color: AppColors.black080D1C,
);

TextStyle _labelSmall = const TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: AppColors.greyA6A6A6,
  letterSpacing: 0,
);

TextStyle _labelMedium = const TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w400,
  color: AppColors.black1B1B1B,
);
