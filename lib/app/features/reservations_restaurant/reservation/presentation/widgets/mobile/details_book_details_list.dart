import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class DetailsBookDetailsList extends StatelessWidget {
  final Booking booking;

  const DetailsBookDetailsList({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: AppPaddings.allOffsetSmallPadding,
          decoration: BoxDecoration(
            border: Border.all(
              color: booking.statusColor,
              width: 1,
            ),
            color: AppColors.transparentColor,
            borderRadius: AppBorderRadius.mediumBorderRadius,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              booking.statusIconCard,
              8.w.horizontalSpace,
              Text(
                booking.status,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: booking.statusColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
        32.h.verticalSpace,
        BookingDetailItem(
          icon: const ThemedSvg(AppImages.dateTimeIconPath),
          value:
              "${DateFormat('dd/MM/yyyy').format(booking.date)} - ${booking.time}",
        ),
        BookingDetailItem(
          icon: const ThemedSvg(AppImages.groupIconPath),
          value: "${booking.numberOfGuests} ",
        ),
        BookingDetailItem(
          icon: const ThemedSvg(AppImages.consumerProfileIconPath),
          value: booking.consumerProfile,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: BookingDetailItem(
                icon: const ThemedSvg(AppImages.locationIconPath),
                value: booking.area,
              ),
            ),
            8.w.horizontalSpace,
            Expanded(
              child: BookingDetailItem(
                icon: const ThemedSvg(AppImages.tableNumberIconPath),
                value: booking.tableNumber,
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
      ],
    );
  }
}

class BookingDetailItem extends StatelessWidget {
  final Widget icon;
  final dynamic value;

  const BookingDetailItem({
    super.key,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final displayValue = value == null
        ? '-'
        : value is String
            ? (value.isNotEmpty ? value : placeHolder)
            : value.toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        8.h.verticalSpace,
        Container(
          width: double.infinity,
          constraints: BoxConstraints(minHeight: 36.h),
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Container(
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.greyD0D0D0,
                width: 1.r,
              ),
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Row(
              children: [
                icon,
                16.w.horizontalSpace,
                Text(
                  displayValue,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

