import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class OrDivider extends StatelessWidget {
  final String? text;
  final Color? lineColor;
  final Color? textColor;
  final double? lineHeight;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const OrDivider({
    Key? key,
    this.text,
    this.lineColor,
    this.textColor,
    this.lineHeight = 1.0,
    this.textStyle,
    this.padding = const EdgeInsets.symmetric(vertical: 24.0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding!,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: lineHeight,
              color: lineColor ?? AppColors.greyEFEEF0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              text ?? Localized.current.or_text,
              style: textStyle ??
                  TextStyle(
                    color: textColor ?? AppColors.blue64748B,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          Expanded(
            child: Container(
              height: lineHeight,
              color: lineColor ?? AppColors.greyEFEEF0,
            ),
          ),
        ],
      ),
    );
  }
}
