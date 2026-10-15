import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class QuickOrderPaymentOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const QuickOrderPaymentOption({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130.h,
        width: 414.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.blue0066FF : AppColors.grey848584,
            width: 2,
          ),
          color: isSelected
              ? AppColors.blue0066FF.withOpacity(0.1)
              : AppColors.grey848584.withOpacity(0.1),
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Container(
                height: 17.3.h,
                width: 17.3.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.blue0066FF
                        : AppColors.grey848584,
                  ),
                  color: isSelected ? AppColors.blue0066FF : null,
                ),
                child: isSelected
                    ? Icon(
                        Icons.check,
                        size: 12.sp,
                        color: AppColors.whiteColor,
                      )
                    : null,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.blue0066FF : AppColors.whiteColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
