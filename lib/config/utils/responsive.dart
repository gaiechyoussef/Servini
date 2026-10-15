import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    Key? key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  }) : super(key: key);

  static bool isMobile(BuildContext context) => 1.sw < 850;
  static bool isTablet(BuildContext context) => 1.sw >= 850 && 1.sw < 1100;
  static bool isDesktop(BuildContext context) => 1.sw >= 1100;

  @override
  Widget build(BuildContext context) {
    if (isDesktop(context)) {
      return desktop;
    }
    else if (isTablet(context) && tablet != null) {
      return tablet!;
    }
    else {
      return mobile;
    }
  }
}
