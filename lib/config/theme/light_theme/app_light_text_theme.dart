import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/text_sizes/app_text_size.dart';

class AppTextTheme {
  /// Font weights
  // static const FontWeight _light = FontWeight.w300;
  /*static const FontWeight _regular = FontWeight.w400;
  static const FontWeight _medium = FontWeight.w500;
  static const FontWeight _bold = FontWeight.w700;*/

  static TextTheme textThemeLight = TextTheme(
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
    labelMedium: _labelMedium,
    labelSmall: _labelSmall,
  );
}

TextStyle _bodySmall = TextStyle(
  color: AppColors.black080D1C,
  fontSize: 12,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
);
TextStyle _headlineLarge = TextStyle(
  fontWeight: FontWeight.w700,
  height: AppTextSize.charHeight,
  color: AppColors.blue64748B,
  fontSize: 12,
);

TextStyle _titleLarge = const TextStyle(
  fontSize: 18,
  height: 0,
  color: AppColors.black080D1C,
  fontWeight: FontWeight.w700,
);

TextStyle _displayLarge = TextStyle(
  color: AppColors.black080D1C,
  fontSize: 20,
  fontWeight: FontWeight.w700,
  height: AppTextSize.charHeight,
);
TextStyle _displaySmall = TextStyle(
  color: AppColors.black080D1C,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  fontSize: 16,
);

TextStyle _displayMedium = TextStyle(
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  fontSize: AppTextSize.mediumSize,
  color: AppColors.black080D1C,
);

TextStyle _titleMedium = TextStyle(
  fontSize: AppTextSize.subTitleSize,
  fontWeight: FontWeight.w600,
  height: AppTextSize.charHeight,
  color: AppColors.black080D1C,
);
TextStyle _headlineMedium = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.w600,
  height: AppTextSize.charHeight,
  color: AppColors.black1C1C1C,
);

TextStyle _headlineSmall = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  height: AppTextSize.charHeight,
  color: AppColors.black0A0A0A,
);

TextStyle _titleSmall = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w500,
  height: AppTextSize.charHeight,
  color: AppColors.black4B4B4B,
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

TextStyle _labelMedium = const TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w400,
  color: AppColors.black1B1B1B,
);
TextStyle _labelSmall = const TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: AppColors.greyA6A6A6,
  letterSpacing: 0,
);
