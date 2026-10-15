import 'package:flutter/material.dart';

class DeviceHelper {
  /// Returns true if the device is considered a tablet
  static bool isTablet(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return screenWidth >= 600;
  }

  /// Returns true if the device is considered a phone
  static bool isPhone(BuildContext context) {
    return !isTablet(context);
  }

  /// Returns screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Returns screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }
}
