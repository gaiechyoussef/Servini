import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class DetailsBookHeaderTabletEst extends StatelessWidget {
  final BookingEst booking;

  const DetailsBookHeaderTabletEst({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundColor: AppColors.greyD0D0D0,
            child: const Icon(Icons.person, color: AppColors.whiteColor),
          ),
          12.w.horizontalSpace,
          Expanded(
            child: Text(
              booking.name,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    height: 1.5,
                  ),
            ),
          ),
          16.w.horizontalSpace,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: booking.statusColor,
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              booking.status,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

