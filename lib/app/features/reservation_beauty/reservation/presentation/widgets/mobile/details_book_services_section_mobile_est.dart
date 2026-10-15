import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookServicesSectionMobileEst extends StatelessWidget {
  final BookingEst booking;

  const DetailsBookServicesSectionMobileEst({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final detailsBloc = context.read<DetailsBookBloc>();
    final services =
        detailsBloc.generateServiceDetails(booking, locale: locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Services details', style: Theme.of(context).textTheme.bodySmall),
        12.h.verticalSpace,
        ...services.map(
          (detail) => Container(
            width: double.infinity,
            margin: EdgeInsets.only(bottom: 12.h),
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              borderRadius: AppBorderRadius.mediumBorderRadius,
              border: Border.all(color: AppColors.greyD0D0D0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildServiceLabelValue(context, 'Service/Extra', detail.type),
                8.h.verticalSpace,
                _buildServiceLabelValue(
                    context, Localized.of(context).service, detail.name),
                8.h.verticalSpace,
                _buildServiceLabelValue(
                    context, 'Staff', detail.staff.isEmpty ? '-' : detail.staff),
                8.h.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: _buildServiceLabelValue(
                          context, 'Start', detail.start),
                    ),
                    12.w.horizontalSpace,
                    Expanded(
                      child: _buildServiceLabelValue(
                          context, 'Finish', detail.end),
                    ),
                  ],
                ),
                8.h.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: _buildServiceLabelValue(
                          context, 'Duration', detail.duration),
                    ),
                    12.w.horizontalSpace,
                    Expanded(
                      child: _buildServiceLabelValue(
                          context, 'PU', detail.unitPrice),
                    ),
                  ],
                ),
                8.h.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: _buildServiceLabelValue(
                          context, 'Qte', detail.quantity),
                    ),
                    12.w.horizontalSpace,
                    Expanded(
                      child: _buildServiceLabelValue(
                          context, Localized.of(context).price, detail.price),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: AppPaddings.allOffsetMediumPadding,
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.mediumBorderRadius,
            color: AppColors.transparentColor,
            border: Border.all(color: AppColors.greyD0D0D0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(Localized.of(context).total,
                  style: Theme.of(context).textTheme.bodySmall),
              Text(detailsBloc.currencyFormatter.format(booking.totalPrice),
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceLabelValue(
      BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        4.h.verticalSpace,
        Text(
          value.isEmpty ? '-' : value,
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ],
    );
  }
}

