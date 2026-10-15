import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class MobileChartCard extends StatelessWidget {
  final String title;
  final Widget chart;
  final bool showReportButton;

  const MobileChartCard({
    super.key,
    required this.title,
    required this.chart,
    this.showReportButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final localized = Localized.of(context);
    final bgColor = isDark
        ? AppColors.black252836
        : AppColors.whiteColor;
    final borderColor = isDark
        ? AppColors.grey4A4A4A
        : AppColors.greyD0D0D0;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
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
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.0,
                    letterSpacing: 0,
                    color: isDark
                        ? AppColors.whiteColor
                        : AppColors.blackColor,
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      // Handle print
                    },
                    icon: Icon(
                      Icons.print,
                      size: 16.sp,
                      color: AppColors.primaryColor,
                    ),
                    label: Text(
                      localized.print,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (showReportButton) ...[
                    8.w.horizontalSpace,
                    TextButton.icon(
                      onPressed: () {
                        // Handle show report
                      },
                      icon: Icon(
                        Icons.visibility,
                        size: 16.sp,
                        color: AppColors.primaryColor,
                      ),
                      label: Text(
                        localized.show_report,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          16.h.verticalSpace,
          SizedBox(
            height: 250.h,
            child: chart,
          ),
        ],
      ),
    );
  }
}

