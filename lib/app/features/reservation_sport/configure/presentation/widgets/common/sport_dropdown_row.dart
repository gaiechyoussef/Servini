import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';

class SportDropdownRow extends StatelessWidget {
  const SportDropdownRow({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.suffix,
    this.isDisabled = false,
    this.padWithZero = false,
    this.displayBuilder,
  });

  final String label;
  final int value;
  final List<int> items;
  final ValueChanged<int> onChanged;
  final String? suffix;
  final bool isDisabled;
  final bool padWithZero;
  final String Function(int)? displayBuilder;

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
                SportDropdownWidget(
                  value: value,
                  items: items,
                  onChanged: onChanged,
                  padWithZero: padWithZero,
                  displayBuilder: displayBuilder,
                ),
                if (suffix != null) ...[
                  8.w.horizontalSpace,
                  Text(
                    suffix!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}


