import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class TabletChartCard extends StatelessWidget {
  final String title;
  final Widget chart;
  final bool showReportButton;
  final double? height;

  const TabletChartCard({
    super.key,
    required this.title,
    required this.chart,
    this.showReportButton = true,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final localized = Localized.of(context);
    final bgColor = isDark ? AppColors.black252836 : AppColors.whiteColor;
    final borderColor = isDark ? AppColors.grey4A4A4A : AppColors.greyD0D0D0;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: borderColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.0,
                    letterSpacing: 0,
                    color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                  ),
                ),
              ),
            ],
          ),
          16.h.verticalSpace,
          SizedBox(
            height: height ?? 300.h,
            child: chart,
          ),
        ],
      ),
    );
  }
}
