import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookMobileSport extends StatelessWidget {
  final BookingSport booking;

  const DetailsBookMobileSport({
    super.key,
    required this.booking,
  });

  String _formatDate(DateTime date) => DateFormat('dd/MM/yyyy').format(date);

  @override
  Widget build(BuildContext context) {
    return BlocListener<DetailsBookBloc, DetailsBookState>(
      listener: (context, state) {
        if (state.shouldOpenEditDialog) {
          final bookingToEdit = state.bookingToEdit ?? booking;
          context
              .read<SportReservationEditBloc>()
              .add(StartEditingSportReservation(booking: bookingToEdit));
          showEditReservationMobileSportDialog(context, bookingToEdit);
          context.read<DetailsBookBloc>().add(const ClearEditRequest());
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
        body: SingleChildScrollView(
          padding: AppPaddings.allOffsetSmallPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailsBookHeaderMobileSport(booking: booking),
              24.h.verticalSpace,
              DetailsGroupContainer(
                children: [
                  DetailTile(
                    label: Localized.of(context).client_name,
                    value: booking.name,
                  ),
                  DetailTile(
                    label: Localized.of(context).phone_number,
                    value: '${booking.phone}',
                  ),
                  DetailTile(
                    label: Localized.of(context).pick_date,
                    value: _formatDate(booking.date),
                  ),
                  DetailTile(
                    label: Localized.of(context).start_end_time,
                    value:
                        '${booking.formattedStartEnd} (${booking.formattedDuration})',
                  ),
                  DetailTile(
                    label: Localized.of(context).selected_terrain,
                    value: booking.terrain,
                  ),
                  DetailTile(
                    label: Localized.of(context).paid,
                    value: '${booking.paid}',
                  ),
                  DetailTile(
                    label: Localized.of(context).participants,
                    value: '${booking.participants}',
                  ),
                ],
              ),
              24.h.verticalSpace,
              DetailsGroupContainer(
                children: [
                  DetailsBookParticipantsMobileSport(booking: booking),
                ],
              ),
              24.h.verticalSpace,
              DetailsGroupContainer(
                children: [
                  DetailTile(
                    label: Localized.of(context).total,
                    value: '${booking.total} DT',
                  ),
                  DetailTile(
                    label: Localized.of(context).avance,
                    value: '${booking.advance} DT',
                  ),
                  DetailTile(
                    label: Localized.of(context).rest,
                    value: '${booking.rest} DT',
                  ),
                ],
              ),
              24.h.verticalSpace,
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(16.r).copyWith(top: 0),
          child: OutlinedButton.icon(
            onPressed: () => context
                .read<DetailsBookBloc>()
                .add(RequestEditBooking(booking)),
            label: Text(Localized.of(context).edit),
            icon: const SizedBox(
              width: 16,
              height: 16,
              child: ThemedSvg(AppImages.editIconPath),
            ),
            style: OutlinedButton.styleFrom(
              shadowColor: Colors.black.withValues(alpha: .8),
              elevation: 4,
            ),
          ),
        ),
      ),
    );
  }
}
