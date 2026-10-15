import 'package:flutter/material.dart';

class CustomDropdownField extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?>? onChanged;
  final String? hint;
  final Color? borderColor;
  final Color? textColor;
  final Color? iconColor;
  final Color? backgroundColor;
  final double? borderRadius;
  final double? borderWidth;

  const CustomDropdownField({
    super.key,
    this.value,
    required this.items,
    this.onChanged,
    this.hint,
    this.borderColor,
    this.textColor,
    this.iconColor,
    this.backgroundColor,
    this.borderRadius,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRadius ?? 12),
        border: Border.all(
          color: borderColor ?? const Color(0xFF6B7280),
          width: borderWidth ?? 1.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value ?? hint ?? '',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: value != null
                  ? (textColor ?? const Color(0xFF4B5563))
                  : Colors.grey,
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: iconColor ?? const Color(0xFF6B7280),
            size: 28,
          ),
        ],
      ),
    );
  }
}
