import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class OrderStatusHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final int count;
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;
  final bool isExpanded;
  final VoidCallback onToggle;

  const OrderStatusHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.count,
    required this.backgroundColor,
    required this.textColor,
    required this.iconColor,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: backgroundColor, width: 1),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 18.sp),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                '$title ($count)',
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 13.sp,
                    ),
              ),
            ),
            Icon(
              isExpanded ? Icons.expand_less : Icons.expand_more,
              color: iconColor,
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }
}


