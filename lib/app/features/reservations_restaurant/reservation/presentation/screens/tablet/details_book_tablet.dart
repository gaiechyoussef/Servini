import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookTablet extends StatefulWidget {
  final Booking booking;
  final BuildContext parentContext;

  const DetailsBookTablet({
    super.key,
    required this.booking,
    required this.parentContext,
  });

  @override
  State<DetailsBookTablet> createState() => _DetailsBookTabletState();
}

class _DetailsBookTabletState extends State<DetailsBookTablet> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<DetailsBookBloc, DetailsBookState>(
        listener: (context, state) {
          if (state.shouldOpenEditDialog) {
            final bookingToEdit = state.bookingToEdit ?? widget.booking;

            widget.parentContext
                .read<ReservationEditBloc>()
                .add(StartEditingReservation(booking: bookingToEdit));
            context.read<DetailsBookBloc>().add(const ClearEditRequest());

            final navigator =
                Navigator.of(widget.parentContext, rootNavigator: true);
            navigator.pop();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              showEditReservationTabletDialog(
                  widget.parentContext, bookingToEdit);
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
          body: Padding(
            padding: AppPaddings.allOffsetLargePadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailsBookHeaderTablet(booking: widget.booking),
                80.h.verticalSpace,
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DetailsBookDetailsGridTablet(booking: widget.booking),
                        80.h.verticalSpace,
                        DetailsBookParticipantsTablet(
                          booking: widget.booking,
                          onEdit: () => {
                            context
                                .read<DetailsBookBloc>()
                                .add(RequestEditBooking(widget.booking)),
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
