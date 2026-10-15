import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class OrderItemRowMobile extends StatelessWidget {
  final Order order;
  final POSItem item;
  final Color primaryTextColor;
  final Color secondaryTextColor;

  const OrderItemRowMobile({
    super.key,
    required this.order,
    required this.item,
    required this.primaryTextColor,
    required this.secondaryTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppImages.cornerArrow,
                width: 16.w,
                height: 16.h,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  '${item.quantity} x ${item.name}',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: primaryTextColor,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                '${(item.price * item.quantity).toStringAsFixed(1)} DT',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: primaryTextColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: AppColors.red9F0D19,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: secondaryTextColor.withValues(alpha: 0.35),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.close,
                  size: 14.sp,
                  color: secondaryTextColor,
                ),
              ),
            ],
          ),
          if (item.extras.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: item.extras
                  .map(
                    (extra) => Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        color: secondaryTextColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: secondaryTextColor.withValues(alpha: 0.35),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        extra,
                        style: TextStyle(
                          color: primaryTextColor,
                          fontSize: 11.sp,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
          if (item.notes.trim().isNotEmpty) ...[
            SizedBox(height: 8.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.note,
                  color: secondaryTextColor,
                  size: 16.sp,
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Text(
                    item.notes,
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

