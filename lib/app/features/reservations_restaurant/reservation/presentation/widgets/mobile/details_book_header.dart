import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class DetailsBookHeader extends StatelessWidget {
  final Booking booking;

  const DetailsBookHeader({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: const BoxDecoration(
        color: AppColors.transparentColor,
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundColor: AppColors.greyD0D0D0,
                child: const Icon(Icons.person, color: AppColors.whiteColor),
              ),
              18.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.name,
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    14.h.verticalSpace,
                    Text(
                      "${booking.phone}",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.h.verticalSpace,
        ],
      ),
    );
  }
}

