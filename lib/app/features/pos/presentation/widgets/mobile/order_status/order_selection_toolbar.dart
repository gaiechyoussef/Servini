import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class OrderSelectionToolbar extends StatelessWidget {
  final VoidCallback? onAcceptAll;

  const OrderSelectionToolbar({
    super.key,
    this.onAcceptAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Align(
        alignment: Alignment.centerRight,
        child: SizedBox(
          width: 120.w,
          height: 32.h,
          child: ElevatedButton(
            onPressed: onAcceptAll,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue0066FF,
              padding: EdgeInsets.symmetric(vertical: 4.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppImages.checkMarkIcon,
                  width: 16.w,
                  height: 16.h,
                  colorFilter: const ColorFilter.mode(
                      AppColors.whiteColor, BlendMode.srcIn),
                ),
                SizedBox(width: 6.w),
                Text(
                  'Accept all',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
