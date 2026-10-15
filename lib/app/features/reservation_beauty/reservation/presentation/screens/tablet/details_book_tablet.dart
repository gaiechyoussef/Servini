import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookTabletEst extends StatefulWidget {
  final BookingEst booking;
  final BuildContext parentContext;

  const DetailsBookTabletEst({
    super.key,
    required this.booking,
    required this.parentContext,
  });

  @override
  State<DetailsBookTabletEst> createState() => _DetailsBookTabletEstState();
}

class _DetailsBookTabletEstState extends State<DetailsBookTabletEst> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<DetailsBookBloc, DetailsBookState>(
      listenWhen: (previous, current) =>
          previous.shouldOpenEditDialog != current.shouldOpenEditDialog,
      listener: (context, state) {
        if (state.shouldOpenEditDialog && state.selectedBooking != null) {
          final bookingToEdit = state.selectedBooking ?? widget.booking;
          final navigator =
              Navigator.of(widget.parentContext, rootNavigator: true);

          navigator.pop();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showEditReservationEstTablet(widget.parentContext, bookingToEdit);
          });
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
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        body: DetailsBookContentTabletEst(
          booking: widget.booking,
          onEdit: () {
            context.read<DetailsBookBloc>().add(
                  RequestDetailsEdit(
                    booking: widget.booking,
                  ),
                );
          },
        ),
      ),
    );
  }
}
