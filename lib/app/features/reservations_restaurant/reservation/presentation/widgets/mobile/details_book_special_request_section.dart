import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookSpecialRequestSection extends StatelessWidget {
  final Booking booking;

  const DetailsBookSpecialRequestSection({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        color: AppColors.transparentColor,
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(
          color: AppColors.greyD0D0D0,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Localized.of(context).special_request,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
          ),
          12.h.verticalSpace,
          Text(
            booking.specialRequest.isNotEmpty ? booking.specialRequest : '-',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 14.sp,
                  height: 1.5,
                ),
          ),
        ],
      ),
    );
  }
}

