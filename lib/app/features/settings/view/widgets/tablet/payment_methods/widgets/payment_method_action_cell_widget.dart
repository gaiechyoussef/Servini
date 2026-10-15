import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class PaymentMethodActionCellWidget extends StatelessWidget {
  const PaymentMethodActionCellWidget({
    super.key,
    required this.isEditing,
    this.onEdit,
    this.onSave,
    this.onCancel,
  });

  final bool isEditing;
  final VoidCallback? onEdit;
  final VoidCallback? onSave;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Center(
          child: isEditing ? _buildEditingActions() : _buildEditButton(context),
        ),
      ),
    );
  }

  Widget _buildEditingActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: onSave,
          icon: Icon(
            Icons.check,
            color: AppColors.green0B8A00,
            size: 20.sp,
          ),
        ),
        IconButton(
          onPressed: onCancel,
          icon: Icon(
            Icons.close,
            color: AppColors.redE14D5A,
            size: 20.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildEditButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onEdit,
      label: Text(
        Localized.of(context).edit,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.black0A0A0A,
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
            ),
      ),
      icon: Icon(
        Icons.edit_outlined,
        size: 14.sp,
        color: AppColors.black0A0A0A,
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.black0A0A0A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.r),
        ),
        backgroundColor: AppColors.whiteColor,
      ),
    );
  }
}
