import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookDetailsGridTablet extends StatelessWidget {
  final Booking booking;

  const DetailsBookDetailsGridTablet({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildDetailRow([
          _buildDetailItem(
              context, Localized.of(context).client_name, booking.name),
          _buildDetailItem(
              context, Localized.of(context).phone_number, booking.phone),
          _buildDetailItem(context, Localized.of(context).consumer_profile,
              booking.consumerProfile),
        ]),
        24.h.verticalSpace,
        _buildDetailRow([
          _buildDetailItem(context, Localized.of(context).date,
              DateFormat('dd/MM/yyyy').format(booking.date)),
          _buildDetailItem(context, Localized.of(context).time, booking.time),
          const SizedBox(),
        ]),
        24.h.verticalSpace,
        _buildDetailRow([
          _buildDetailItem(context, Localized.of(context).area, booking.area),
          _buildDetailItem(context, Localized.of(context).number_of_guests,
              booking.numberOfGuests),
          _buildDetailItem(
              context, Localized.of(context).table_number, booking.tableNumber),
        ]),
        24.h.verticalSpace,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildDetailItem(
                  context, Localized.of(context).occasion, booking.occasion),
            ),
            24.w.horizontalSpace,
            Expanded(
              flex: 2,
              child: _buildDetailItem(
                context,
                Localized.of(context).special_request,
                booking.specialRequest,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow(List<Widget> children) {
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

  Widget _buildDetailItem(BuildContext context, String label, dynamic value) {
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
                value == null
                    ? '-'
                    : value is String
                        ? (value.isNotEmpty ? value : '-')
                        : value.toString(),
                style: Theme.of(context).textTheme.displayMedium),
          ),
        ),
      ],
    );
  }
}
