import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/export_button_widget.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class QuickStatsWidget extends StatelessWidget {
  final List<Booking> bookings;

  const QuickStatsWidget({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    final int total = bookings.length;
    final int pending = bookings
        .where((booking) =>
            booking.status == ReservationStatus.pending.getStatusText())
        .length;
    final int returning = bookings
        .where((booking) =>
            booking.status == ReservationStatus.cancelled.getStatusText())
        .length;
    final int clients =
        bookings.fold(0, (sum, booking) => sum + booking.current);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildStatCard(
            context: context,
            title: Localized.of(context).total,
            value: "$total"),
        20.w.horizontalSpace,
        _buildStatCard(
            context: context,
            title: Localized.of(context).pending,
            value: "$pending"),
        20.w.horizontalSpace,
        _buildStatCard(
            context: context,
            title: Localized.of(context).clients,
            value: "$clients"),
        20.w.horizontalSpace,
        _buildStatCard(
            context: context,
            title: Localized.of(context).returning,
            value: "$returning"),
        20.w.horizontalSpace,
        const SizedBox(
          width: 80,
          child: ExportExcelButton(fileName: 'reservation_stats.xlsx'),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required String title,
    required String value,
  }) {
    return Wrap(children: [
      Container(
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.regularBorderRadius,
          border: Border.all(color: AppColors.greyD0D0D0, width: 1.r),
        ),
        padding: AppPaddings.allOffsetRegularPadding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.displayMedium,
              overflow: TextOverflow.ellipsis,
            ),
            20.w.horizontalSpace,
            Text(
              value,
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ],
        ),
      ),
    ]);
  }
}
