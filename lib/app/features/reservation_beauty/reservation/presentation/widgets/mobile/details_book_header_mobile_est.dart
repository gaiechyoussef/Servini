import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class DetailsBookHeaderMobileEst extends StatelessWidget {
  final BookingEst booking;

  const DetailsBookHeaderMobileEst({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32.r,
                backgroundColor: AppColors.greyD0D0D0,
                child: Text(
                  booking.name.isNotEmpty ? booking.name[0].toUpperCase() : '?',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.whiteColor,
                      ),
                ),
              ),
              16.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.name,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    6.h.verticalSpace,
                    Text(
                      "${booking.phone}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.h.verticalSpace,
          Container(
            padding: AppPaddings.allOffsetSmallPadding,
            decoration: BoxDecoration(
              borderRadius: AppBorderRadius.mediumBorderRadius,
              border: Border.all(color: booking.statusColor),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 18.w,
                  height: 18.h,
                  child: booking.statusIconCard,
                ),
                8.w.horizontalSpace,
                Text(
                  booking.status,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: booking.statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

