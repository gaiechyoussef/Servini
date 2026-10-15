import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class DetailsBookHeaderTablet extends StatelessWidget {
  final Booking booking;

  const DetailsBookHeaderTablet({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        color: AppColors.transparentColor,
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(
          color: AppColors.greyD0D0D0,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundColor: AppColors.greyD0D0D0,
            child: const Icon(Icons.person, color: AppColors.whiteColor),
          ),
          12.w.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(booking.name,
                    style: Theme.of(context).textTheme.displayMedium),
                12.h.verticalSpace,
                Text("${booking.phone}",
                    style: Theme.of(context).textTheme.displayMedium),
              ],
            ),
          ),
          16.w.horizontalSpace,
          Container(
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              color: booking.statusColor,
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(booking.status,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
