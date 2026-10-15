import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookTabletSport extends StatefulWidget {
  final BookingSport booking;
  final BuildContext parentContext;

  const DetailsBookTabletSport({
    super.key,
    required this.booking,
    required this.parentContext,
  });

  @override
  State<DetailsBookTabletSport> createState() => _DetailsBookTabletSportState();
}

class _DetailsBookTabletSportState extends State<DetailsBookTabletSport> {
  void _openEditFlow(BookingSport booking) {
    final navigator = Navigator.of(widget.parentContext, rootNavigator: true);
    navigator.pop();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showEditReservationTabletSportDialog(widget.parentContext, booking);
    });
  }

  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;

    return BlocListener<DetailsBookBloc, DetailsBookState>(
      listenWhen: (previous, current) =>
          previous.shouldOpenEditDialog != current.shouldOpenEditDialog,
      listener: (context, state) {
        if (state.shouldOpenEditDialog) {
          final bookingToEdit = state.bookingToEdit ?? booking;
          context.read<DetailsBookBloc>().add(const ClearEditRequest());
          widget.parentContext
              .read<SportReservationEditBloc>()
              .add(StartEditingSportReservation(booking: bookingToEdit));
          _openEditFlow(bookingToEdit);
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
              DetailsBookHeaderTabletSport(booking: booking),
              80.h.verticalSpace,
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DetailsBookDetailsGridTabletSport(booking: booking),
                      80.h.verticalSpace,
                      DetailsBookParticipantsTabletSport(
                        booking: booking,
                        onEdit: () => context
                            .read<DetailsBookBloc>()
                            .add(RequestEditBooking(booking)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
