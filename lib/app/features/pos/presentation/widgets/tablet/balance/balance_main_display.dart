import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class BalanceMainDisplay extends StatelessWidget {
  final double mainBalance;

  const BalanceMainDisplay({
    super.key,
    required this.mainBalance,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '${mainBalance.toStringAsFixed(0)} TND',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.w400,
              fontSize: 48.sp,
            ),
      ),
    );
  }
}