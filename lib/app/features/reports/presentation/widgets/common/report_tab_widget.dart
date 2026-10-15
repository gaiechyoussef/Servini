import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class ReportTabWidget extends StatelessWidget {
  final String tab;
  final bool isSelected;
  final VoidCallback onTap;

  const ReportTabWidget({
    super.key,
    required this.tab,
    required this.isSelected,
    required this.onTap,
  });

  String _getLabel(BuildContext context) {
    final localized = Localized.of(context);
    switch (tab) {
      case 'Sales':
        return localized.sales;
      case 'Purchases':
        return localized.purchases;
      case 'Stock':
        return localized.stock;
      case 'Financial':
        return localized.financial;
      case 'HR':
        return localized.hr;
      case 'Customers and Loyalty':
        return localized.customers_and_loyalty;
      case 'Settings':
        return localized.settings;
      default:
        return tab;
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
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? AppColors.black252836 : AppColors.greyF9FAFB)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: isSelected
              ? Border.all(
                  color: isDark
                      ? AppColors.grey4A4A4A
                      : AppColors.blackE3E3E3.withValues(alpha: 0.3),
                  width: 1,
                )
              : null,
        ),
        child: Text(
          _getLabel(context),
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? AppColors.primaryColor
                : (isDark ? AppColors.grey8C8C8C : AppColors.blue64748B),
          ),
        ),
      ),
    );
  }
}
