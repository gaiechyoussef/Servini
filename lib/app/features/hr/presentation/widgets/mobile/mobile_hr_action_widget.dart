import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';

class MobileHrActionWidget extends StatelessWidget {
  const MobileHrActionWidget({
    required this.title,
    required this.onTap,
    super.key,
  });
  final String? title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200.w,
      height: 119.h,
      decoration: BoxDecoration(
        color: AppColors.black1C1C1C,
        borderRadius: AppBorderRadius.smallBorderRadius,
        border: Border.all(
          color: AppColors.black393939,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            title ?? placeHolder,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}
