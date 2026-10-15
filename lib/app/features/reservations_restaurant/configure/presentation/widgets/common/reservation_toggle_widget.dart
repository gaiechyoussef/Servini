import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';

class ReservationToggleWidget extends StatelessWidget {
  final String value;
  final bool isEnabled;
  final ValueChanged<bool> onChanged;

  const ReservationToggleWidget({
    Key? key,
    required this.isEnabled,
    required this.onChanged,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.displayMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
          ),
        ),
        12.w.horizontalSpace,
        AppSwitchWidget(
          isActive: isEnabled,
          switchValueUpdated: onChanged,
        ),
      ],
    );
  }
}
