import 'package:flutter/material.dart';

class CustomGridView extends StatelessWidget {
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final double childWidth;
  final double childHeight;
  final List<Widget> children;

  const CustomGridView({
    super.key,
    required this.crossAxisCount,
    this.crossAxisSpacing = 0,
    this.mainAxisSpacing = 0,
    required this.childWidth,
    required this.childHeight,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: crossAxisSpacing,
      runSpacing: mainAxisSpacing,
      children: children.map((child) {
        return SizedBox(
          width: childWidth,
          height: childHeight,
          child: child,
        );
      }).toList(),
    );
  }
}
