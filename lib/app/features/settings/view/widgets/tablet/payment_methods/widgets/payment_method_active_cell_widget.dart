import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';

class PaymentMethodActiveCell extends StatelessWidget {
  const PaymentMethodActiveCell({
    super.key,
    required this.isActive,
    required this.isEditing,
    required this.onChanged,
  });

  final bool isActive;
  final bool isEditing;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Center(
          child: AppSwitchWidget(
            isActive: isActive,
            switchValueUpdated: onChanged,
          ),
        ),
      ),
    );
  }
}
