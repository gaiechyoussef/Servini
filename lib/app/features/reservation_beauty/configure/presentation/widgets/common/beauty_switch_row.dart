import 'package:flutter/material.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';

class BeautySwitchRow extends StatelessWidget {
  const BeautySwitchRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        AppSwitchWidget(
          isActive: value,
          switchValueUpdated: onChanged,
        ),
      ],
    );
  }
}

