import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class TabItemWidget extends StatelessWidget {
  const TabItemWidget({
    required this.text,
    required this.index,
    required this.tabController,
    super.key,
  });
  final String text;
  final int index;
  final TabController tabController;
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: tabController,
      builder: (context, child) {
        final isSelected = tabController.index == index;
        return Container(
          height: double.infinity,
          decoration: isSelected
              ? BoxDecoration(
                  color: isDark ? AppColors.black252836 : AppColors.greyF9FAFB,
                  borderRadius: AppBorderRadius.smallBorderRadius,
                  border: Border.all(
                    color: isDark
                        ? AppColors.grey4A4A4A
                        : AppColors.blackE3E3E3.withValues(alpha: 0.3),
                    width: 1,
                  ),
                )
              : null,
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 8.h,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? AppColors.primaryColor
                          : (isDark
                              ? AppColors.grey8C8C8C
                              : AppColors.blue64748B),
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
