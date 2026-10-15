import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reports/domain/entities/report_filter_entity.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class FilterChipWidget extends StatelessWidget {
  final ReportFilterType filter;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterChipWidget({
    super.key,
    required this.filter,
    required this.isSelected,
    required this.onTap,
  });

  String _getLabel(BuildContext context) {
    final localized = Localized.of(context);
    switch (filter) {
      case ReportFilterType.daily:
        return localized.by_day;
      case ReportFilterType.weekly:
        return localized.by_week;
      case ReportFilterType.monthly:
        return localized.monthly;
      case ReportFilterType.yearly:
        return localized.annual;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 8.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : (isDark
                  ? AppColors.black252836
                  : AppColors.greyF9FAFB),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : (isDark
                    ? AppColors.grey4A4A4A
                    : AppColors.greyD0D0D0),
            width: 1,
          ),
        ),
        child: Text(
          _getLabel(context),
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? AppColors.whiteColor
                : (isDark
                    ? AppColors.whiteColor
                    : AppColors.blackColor),
          ),
        ),
      ),
    );
  }
}

