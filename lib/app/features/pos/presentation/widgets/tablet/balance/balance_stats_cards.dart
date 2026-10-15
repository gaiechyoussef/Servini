import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class BalanceStatsCards extends StatelessWidget {
  const BalanceStatsCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: _buildStatCard('Total Sales', '3 240',
                const ThemedSvg(AppImages.totalSalesIcon),context)),
        SizedBox(width: 12.w),
        Expanded(
            child: _buildStatCard('Collected cash', '1 000',
                const ThemedSvg(AppImages.collectedCashIcon),context)),
        SizedBox(width: 12.w),
        Expanded(
            child: _buildStatCard(
                'TPE', '2 240', const ThemedSvg(AppImages.tpeIcon),context)),
        SizedBox(width: 12.w),
        Expanded(
            child: _buildStatCard('Opening balance', '300',
                const ThemedSvg(AppImages.balancePos),context)),
        SizedBox(width: 12.w),
        Expanded(
            child: _buildStatCard(
                'Discount', '100', const ThemedSvg(AppImages.percentIcon),context)),
        SizedBox(width: 12.w),
        Expanded(
            child: _buildStatCard(
                'Retour', '-45', const ThemedSvg(AppImages.returnIcon),context)),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Widget icon,BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.greyE3E3E3),
      ),
      child: Column(
        children: [
          Row(
            children: [
              icon,
              SizedBox(
                width: 5.w,
              ),
              Text(
                title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w400,
                ),
          ),
        ],
      ),
    );
  }
}