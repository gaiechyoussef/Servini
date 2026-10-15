import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class QuickStatsEstWidget extends StatelessWidget {
  final List<BookingEst> bookings;

  const QuickStatsEstWidget({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    final totalCount = bookings.length;
    final acceptedPaidCount = _countByStatus(ReservationStatus.acceptedPaid);
    final pendingCount = _countByStatus(ReservationStatus.pending);
    final awaitingPaymentCount =
        _countByStatus(ReservationStatus.awaitingPayment);
    final cancelledCount = _countByStatus(ReservationStatus.cancelled);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard(
            context: context,
            title: Localized.of(context).total,
            value: '$totalCount',
          ),
          20.w.horizontalSpace,
          _buildStatCard(
            context: context,
            title: Localized.of(context).accepted_paid,
            value: '$acceptedPaidCount',
          ),
          20.w.horizontalSpace,
          _buildStatCard(
            context: context,
            title: Localized.of(context).pending,
            value: '$pendingCount',
          ),
          20.w.horizontalSpace,
          _buildStatCard(
            context: context,
            title: Localized.of(context).awaiting_payment,
            value: '$awaitingPaymentCount',
          ),
          20.w.horizontalSpace,
          _buildStatCard(
            context: context,
            title: Localized.of(context).cancelled,
            value: '$cancelledCount',
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required String title,
    required String value,
  }) {
    return Wrap(
      children: [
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
      ],
    );
  }

  int _countByStatus(ReservationStatus status) {
    final statusText = status.getStatusText();
    return bookings.where((booking) => booking.status == statusText).length;
  }
}
