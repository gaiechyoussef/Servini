import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class FiltreDragHandleMobileSport extends StatelessWidget {
  const FiltreDragHandleMobileSport({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      width: 40.w,
      height: 4.h,
      decoration: const BoxDecoration(
        color: AppColors.grey676767,
        borderRadius: AppBorderRadius.smallBorderRadius,
      ),
    );
  }
}

