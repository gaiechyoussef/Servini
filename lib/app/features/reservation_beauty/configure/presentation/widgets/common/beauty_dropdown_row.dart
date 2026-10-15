import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';

class BeautyDropdownRow extends StatelessWidget {
  const BeautyDropdownRow({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.suffix,
    required this.onChanged,
    this.isDisabled = false,
    this.padWithZero = false,
  });

  final String label;
  final int value;
  final List<int> items;
  final String suffix;
  final ValueChanged<int> onChanged;
  final bool isDisabled;
  final bool padWithZero;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isDisabled ? 0.5 : 1.0,
      child: IgnorePointer(
        ignoring: isDisabled,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
            Row(
              children: [
                CustomDropdownWidget(
                  value: value,
                  items: items,
                  onChanged: onChanged,
                  padWithZero: padWithZero,
                ),
                8.w.horizontalSpace,
                Text(
                  suffix,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

