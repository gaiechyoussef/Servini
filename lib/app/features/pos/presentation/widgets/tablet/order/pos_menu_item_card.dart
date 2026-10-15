import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class POSMenuItemCard extends StatelessWidget {
  final dynamic item;
  final VoidCallback onTap;
  final bool isSelected;

  const POSMenuItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(8.r),
          border: isSelected
              ? Border.all(color: AppColors.redB42B30, width: 3.w)
              : null,
        ),
        child: Column(
          children: [
            // Image
            Padding(
              padding: EdgeInsets.only(left: 8.w, right: 8.w, top: 8.w),
              child: Container(
                width: double.infinity,
                height: 129.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.network(
                          item.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.restaurant, size: 40.sp);
                          },
                        ),
                      )
                    : Icon(Icons.restaurant, size: 40.sp),
              ),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 8.w, right: 8.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.sp,
                          color: AppColors.black080D1C),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      '${item.price.toStringAsFixed(1)} DT',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.grey8E8E8E,
                            fontSize: 12.sp,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}