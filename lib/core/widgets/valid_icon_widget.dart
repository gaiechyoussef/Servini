import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class ValidIconWidget extends StatelessWidget {
  const ValidIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      width: 20.w,
      height: 20.h,
      margin: EdgeInsets.only(right: 8.w),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.green2ECC71,
      ),
      child: Image.asset(
        AppImages.validIconPath,
        width: 6.w,
        height: 6.h,
      ),
    );
  }
}
