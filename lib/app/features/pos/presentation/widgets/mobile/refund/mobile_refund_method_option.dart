import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class MobileRefundMethodOption extends StatelessWidget {
  final String title;
  final String? iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const MobileRefundMethodOption({
    super.key,
    required this.title,
    this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130.h,
        width: double.infinity,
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
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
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
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (iconPath != null) ...[
                  ThemedSvg(
                    iconPath!,
                    width: 24.w,
                    height: 24.h,
                    color: isSelected
                        ? AppColors.blue0066FF
                        : AppColors.whiteColor,
                  ),
                  SizedBox(width: 10.w),
                ],
                Text(
                  title,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.blue0066FF
                        : AppColors.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

