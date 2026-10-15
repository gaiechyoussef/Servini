import 'package:flutter/material.dart';

extension DeviceExtensions on BuildContext {
  /// Returns true if device is considered a tablet
  bool get isTablet {
    return MediaQuery.of(this).size.shortestSide >= 600;
  }

  /// Returns true if device is considered a phone
  bool get isPhone => !isTablet;

  /// Screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Orientation
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  bool get isPortrait => !isLandscape;
}
