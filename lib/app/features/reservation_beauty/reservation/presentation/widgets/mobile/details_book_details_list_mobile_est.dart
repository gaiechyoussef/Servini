import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookDetailsListMobileEst extends StatelessWidget {
  final BookingEst booking;

  const DetailsBookDetailsListMobileEst({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final detailsBloc = context.read<DetailsBookBloc>();
    final details = [
      _InfoItem(
        label: Localized.of(context).client_name,
        value: booking.name,
      ),
      _InfoItem(
        label: Localized.of(context).phone_number,
        value: booking.phone.toString(),
      ),
      _InfoItem(
        label: Localized.of(context).type_of_service,
        value: booking.servicesStaff.isNotEmpty
            ? booking.servicesStaff.first.service
            : '-',
      ),
      _InfoItem(
        label: Localized.of(context).date,
        value: detailsBloc.formatFullDate(booking.date, locale),
      ),
      _InfoItem(
        label: Localized.of(context).start_end_time,
        value:
            '${detailsBloc.formatTimeRange(booking.startTime, booking.endTime)} (${booking.formattedDuration.trim()})',
      ),
      _InfoItem(
        label: Localized.of(context).total,
        value: detailsBloc.currencyFormatter.format(booking.totalPrice),
      ),
      _InfoItem(
        label: Localized.of(context).avance,
        value: detailsBloc.currencyFormatter.format(booking.avance),
      ),
      _InfoItem(
        label: Localized.of(context).rest,
        value: detailsBloc.currencyFormatter.format(booking.rest),
      ),
    ];

    return Container(
      width: double.infinity,
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: details
            .map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _buildInfoTile(context, item),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildInfoTile(BuildContext context, _InfoItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.label, style: Theme.of(context).textTheme.bodySmall),
        4.h.verticalSpace,
        Text(item.value.isEmpty ? '-' : item.value,
            style: Theme.of(context).textTheme.displayMedium),
      ],
    );
  }
}

class _InfoItem {
  final String label;
  final String value;

  _InfoItem({required this.label, required this.value});
}

