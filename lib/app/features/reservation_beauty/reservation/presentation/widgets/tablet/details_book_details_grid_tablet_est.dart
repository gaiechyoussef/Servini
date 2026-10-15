import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookDetailsGridTabletEst extends StatelessWidget {
  final BookingEst booking;

  const DetailsBookDetailsGridTabletEst({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final detailsBloc = context.read<DetailsBookBloc>();
    final locale = Localizations.localeOf(context).toString();

    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Localized.of(context).reservation_details,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          24.h.verticalSpace,
          _buildDetailRow(context, [
            _buildDetailItem(
              context,
              Localized.of(context).client_name,
              booking.name,
            ),
            _buildDetailItem(
              context,
              Localized.of(context).phone_number,
              booking.phone.toString(),
            ),
            _buildDetailItem(
              context,
              Localized.of(context).type_of_service,
              booking.servicesStaff.isNotEmpty
                  ? booking.servicesStaff.first.service
                  : '-',
            ),
          ]),
          24.h.verticalSpace,
          _buildDetailRow(context, [
            _buildDetailItem(
              context,
              Localized.of(context).avance,
              detailsBloc.currencyFormatter.format(booking.avance),
            ),
            _buildDetailItem(
              context,
              Localized.of(context).total,
              detailsBloc.currencyFormatter.format(booking.totalPrice),
            ),
            _buildDetailItem(
              context,
              Localized.of(context).rest,
              detailsBloc.currencyFormatter.format(booking.rest),
            ),
          ]),
          24.h.verticalSpace,
          _buildDetailRow(context, [
            _buildDetailItem(
              context,
              Localized.of(context).date,
              detailsBloc.formatFullDate(
                booking.date,
                locale,
              ),
            ),
            _buildDetailItem(
              context,
              Localized.of(context).start_end_time,
              detailsBloc.formatTimeRange(
                booking.startTime,
                booking.endTime,
              ),
            ),
            _buildDetailItem(
              context,
              Localized.of(context).service_number,
              booking.servicesStaff.length.toString(),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, List<Widget> children) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < children.length; i++) ...[
          Expanded(child: children[i]),
          if (i < children.length - 1) 24.w.horizontalSpace,
        ],
      ],
    );
  }

  Widget _buildDetailItem(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.displayMedium),
        8.h.verticalSpace,
        Container(
          constraints: BoxConstraints(minHeight: 40.h),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              value.isNotEmpty ? value : '-',
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        ),
      ],
    );
  }
}

