import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookServicesTableTabletEst extends StatelessWidget {
  final BookingEst booking;

  const DetailsBookServicesTableTabletEst({super.key, required this.booking});

  static const List<int> _serviceColumnFlexes = [2, 3, 2, 2, 2, 2, 1, 1, 1];

  @override
  Widget build(BuildContext context) {
    final serviceDetails =
        context.read<DetailsBookBloc>().generateServiceDetails(
              booking,
              locale: Localizations.localeOf(context).toString(),
            );
    final headers = [
      'Service/Extra',
      'Name',
      'Staff',
      'Duration',
      'Start',
      'Finish',
      'PU',
      'Qte',
      Localized.of(context).price,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Services details',
          style: Theme.of(context).textTheme.displayMedium,
        ),
        16.h.verticalSpace,
        Container(
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.mediumBorderRadius,
            border: Border.all(color: AppColors.greyD0D0D0),
          ),
          child: Column(
            children: [
              _buildTableHeader(context, headers),
              ...serviceDetails.map((detail) => _buildTableRow(context, detail)),
              _buildTableFooter(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader(BuildContext context, List<String> headers) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.transparentColor,
        borderRadius: BorderRadius.only(
          topLeft: AppBorderRadius.mediumBorderRadius.topLeft,
          topRight: AppBorderRadius.mediumBorderRadius.topRight,
        ),
      ),
      child: Row(
        children: List.generate(headers.length, (index) {
          return Expanded(
            flex: _serviceColumnFlexes[index],
            child: Text(
              headers[index],
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTableRow(BuildContext context, ServiceDetailViewData detail) {
    final cells = [
      detail.type,
      detail.name,
      detail.staff,
      detail.duration,
      detail.start,
      detail.end,
      detail.unitPrice,
      detail.quantity,
      detail.price,
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.greyD0D0D0),
        ),
      ),
      child: Row(
        children: List.generate(cells.length, (index) {
          return Expanded(
            flex: _serviceColumnFlexes[index],
            child: Text(
              cells[index],
              style: Theme.of(context).textTheme.bodySmall,
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTableFooter(BuildContext context) {
    final detailsBloc = context.read<DetailsBookBloc>();
    final totalText = detailsBloc.currencyFormatter.format(booking.totalPrice);
    final startFlex = _serviceColumnFlexes
        .take(6)
        .reduce((value, element) => value + element);

    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.smallBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0),
      ),
      child: Row(
        children: [
          Expanded(
            flex: startFlex,
            child: Text(
              Localized.of(context).total,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Expanded(
            flex: _serviceColumnFlexes[6],
            child: Text(
              Localized.of(context).total,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            flex: _serviceColumnFlexes[7],
            child: const SizedBox.shrink(),
          ),
          Expanded(
            flex: _serviceColumnFlexes[8],
            child: Text(
              totalText,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

