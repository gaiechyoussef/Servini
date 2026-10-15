// Create a custom status chip widget
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({
    required this.isActive,
    super.key,
  });

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isActive
        ? AppColors.green28A745.withValues(alpha: .15)
        : AppColors.redC71026.withValues(alpha: .15);

    final borderColor = isActive ? AppColors.green28A745 : AppColors.redC71026;

    final textColor = isActive ? AppColors.green28A745 : AppColors.redC71026;

    final iconColor = isActive ? AppColors.green28A745 : AppColors.redC71026;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppBorderRadius.regularBorderRadius,
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isActive ? Icons.check : Icons.cancel,
            size: 16.w,
            color: iconColor,
          ),
          8.w.horizontalSpace,
          Text(
            isActive
                ? Localized.of(context).active
                : Localized.of(context).inactive,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
