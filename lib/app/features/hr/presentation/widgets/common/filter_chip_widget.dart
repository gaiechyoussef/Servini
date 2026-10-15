import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class FilterChipWidget extends StatelessWidget {
  const FilterChipWidget({
    required this.text,
    required this.color,
    required this.availableStaffsByRole,
    super.key,
  });
  final String? text;
  final Color color;
  final int? availableStaffsByRole;
  @override
  Widget build(BuildContext context) {
    if (text != null) {
      return Container(
        width: 119.w,
        height: 44.h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: AppBorderRadius.normalBorderRadius,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackColor,
                  ),
            ),
            4.w.horizontalSpace,
            Text(
              '($availableStaffsByRole)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackColor,
                  ),
            )
          ],
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}
