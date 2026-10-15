import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookMobileEst extends StatelessWidget {
  const DetailsBookMobileEst({super.key, required this.booking});

  final BookingEst booking;

  @override
  Widget build(BuildContext context) {
    return BlocListener<DetailsBookBloc, DetailsBookState>(
      listenWhen: (previous, current) =>
          previous.shouldOpenEditDialog != current.shouldOpenEditDialog,
      listener: (context, state) {
        if (state.shouldOpenEditDialog && state.selectedBooking != null) {
          showEditReservationEstMobile(context, state.selectedBooking!);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.transparentColor,
          elevation: 0,
          leading: IconButton(
            icon: const ThemedSvg(AppImages.backIconPath),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            Localized.of(context).reservation_details,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        body: DetailsBookContentMobileEst(
          booking: booking,
          onEdit: () {
            context.read<DetailsBookBloc>().add(
                  RequestDetailsEdit(booking: booking),
                );
          },
        ),
      ),
    );
  }
}
