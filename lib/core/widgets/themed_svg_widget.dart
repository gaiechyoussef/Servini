import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ThemedSvg extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final Color? color;
  final ColorFilter? colorFilter;

  const ThemedSvg(
    this.assetPath, {
    this.width,
    this.height,
    this.color,
    this.colorFilter,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Priority: explicit colorFilter > color parameter > theme color
    final ColorFilter effectiveColorFilter;

    if (colorFilter != null) {
      effectiveColorFilter = colorFilter!;
    } else {
      final iconColor =
          color ?? Theme.of(context).iconTheme.color ?? Colors.white;
      effectiveColorFilter = ColorFilter.mode(
        iconColor,
        BlendMode.srcIn,
      );
    }

    return SvgPicture.asset(
      assetPath,
      width: width,
      height: height,
      colorFilter: effectiveColorFilter,
    );
  }
}
