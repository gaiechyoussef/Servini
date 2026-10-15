import 'package:flutter/material.dart';

class BeautySectionContainer extends StatelessWidget {
  const BeautySectionContainer({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      child: child,
    );
  }
}

