import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class YesNoButtons extends StatelessWidget {
  final bool? selectedValue;
  final Function(bool) onChanged;
  final String? yesText;
  final String? noText;

  const YesNoButtons({
    super.key,
    this.selectedValue,
    required this.onChanged,
    this.yesText,
    this.noText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => onChanged(true),
          child: Container(
            height: 50.h,
            width: 115.w,
            decoration: BoxDecoration(
              color: selectedValue == true
                  ? AppColors.secondaryColor
                  : AppColors.greyF9F9FA,
              border: Border.all(
                color: selectedValue == true
                    ? AppColors.secondaryColor
                    : AppColors.blackE3E3E3,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check,
                  color: AppColors.blue64748B,
                  size: 10.sp,
                ),
                SizedBox(width: 4.w),
                Text(
                  yesText ?? 'Yes',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.blue64748B,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 5.w),
        GestureDetector(
          onTap: () => onChanged(false),
          child: Container(
            height: 50.h,
            width: 115.w,
            decoration: BoxDecoration(
              color: selectedValue == false
                  ? AppColors.secondaryColor
                  : AppColors.greyF9F9FA,
              border: Border.all(
                color: selectedValue == false
                    ? AppColors.secondaryColor
                    : AppColors.blackE3E3E3,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.close,
                  color: AppColors.blue64748B,
                  size: 10.sp,
                ),
                SizedBox(width: 4.w),
                Text(
                  noText ?? 'No',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.blue64748B,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
