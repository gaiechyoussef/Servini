import 'package:flutter/material.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/generated/l10n.dart';

class CancellationNoShowThresholdRowTablet extends StatelessWidget {
  const CancellationNoShowThresholdRowTablet({
    super.key,
    required this.isEnabled,
    required this.noShowThreshold,
    required this.onChanged,
  });

  final bool isEnabled;
  final int noShowThreshold;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isEnabled,
      child: Opacity(
        opacity: isEnabled ? 1.0 : 0.5,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              Localized.of(context).auto_block_after_no_shows,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            CustomDropdownWidget(
              value: noShowThreshold,
              items: List.generate(10, (i) => i + 1),
              onChanged: isEnabled ? onChanged : (_) {},
            ),
          ],
        ),
      ),
    );
  }
}
