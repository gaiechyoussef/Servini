import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class BalanceHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const BalanceHeader({
    super.key,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.whiteColor,
            size: 20.sp,
          ),
        ),
        SizedBox(width: 16.w),
        Text(
          'Balance',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w400,
              ),
        ),
      ],
    );
  }
}