import 'package:flutter/material.dart';

class AppPaddings {
  AppPaddings._();
  static const double smallPaddingValue = 6.0;
  static const double regularPaddingValue = 12.0;
  static const double mediumPaddingValue = 16.0;
  static const double largePaddingValue = 24.0;
  static const double extraLargePaddingValue = 30.0;
  static const double largestPaddingValue = 50.0;

  /// Only left Paddings
  static const EdgeInsets leftSmallPadding = EdgeInsets.only(
    left: smallPaddingValue,
  );
  static const EdgeInsets leftRegularPadding = EdgeInsets.only(
    left: regularPaddingValue,
  );
  static const EdgeInsets leftMediumPadding = EdgeInsets.only(
    left: mediumPaddingValue,
  );
  static const EdgeInsets leftLargePadding = EdgeInsets.only(
    left: largePaddingValue,
  );

  /// Only right paddings
  static const EdgeInsets rightSmallPadding = EdgeInsets.only(
    left: smallPaddingValue,
  );
  static const EdgeInsets rightRegularPadding = EdgeInsets.only(
    left: regularPaddingValue,
  );
  static const EdgeInsets rightMediumPadding = EdgeInsets.only(
    left: mediumPaddingValue,
  );
  static const EdgeInsets rightLargePadding = EdgeInsets.only(
    left: largePaddingValue,
  );

  /// Horizontal paddings
  static const EdgeInsets horizontalSmallPadding = EdgeInsets.symmetric(
    horizontal: smallPaddingValue,
  );
  static const EdgeInsets horizontalRegularPadding = EdgeInsets.symmetric(
    horizontal: regularPaddingValue,
  );
  static const EdgeInsets horizontalMediumPadding = EdgeInsets.symmetric(
    horizontal: mediumPaddingValue,
  );
  static const EdgeInsets horizontalLargePadding = EdgeInsets.symmetric(
    horizontal: largePaddingValue,
  );
  static const EdgeInsets horizontalExtraLargePadding = EdgeInsets.symmetric(
    horizontal: extraLargePaddingValue,
  );

  static const EdgeInsets horizontalLargestPadding = EdgeInsets.symmetric(
    horizontal: largestPaddingValue,
  );

  /// Vertical paddings
  static const EdgeInsets verticalSmallPadding = EdgeInsets.symmetric(
    vertical: smallPaddingValue,
  );
  static const EdgeInsets verticalRegularPadding = EdgeInsets.symmetric(
    vertical: regularPaddingValue,
  );
  static const EdgeInsets verticalMediumPadding = EdgeInsets.symmetric(
    vertical: mediumPaddingValue,
  );
  static const EdgeInsets verticalLargePadding = EdgeInsets.symmetric(
    vertical: largePaddingValue,
  );

  /// All offset padding
  static const EdgeInsets allOffsetSmallPadding = EdgeInsets.all(
    smallPaddingValue,
  );
  static const EdgeInsets allOffsetRegularPadding = EdgeInsets.all(
    regularPaddingValue,
  );
  static const EdgeInsets allOffsetMediumPadding = EdgeInsets.all(
    mediumPaddingValue,
  );
  static const EdgeInsets allOffsetLargePadding = EdgeInsets.all(
    largePaddingValue,
  );
}
