import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class DetailsBookMobile extends StatefulWidget {
  final Booking booking;

  const DetailsBookMobile({
    super.key,
    required this.booking,
  });

  @override
  State<DetailsBookMobile> createState() => _DetailsBookMobileState();
}

class _DetailsBookMobileState extends State<DetailsBookMobile> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<DetailsBookBloc, DetailsBookState>(
      listener: (context, state) {
        if (state.shouldOpenEditDialog) {
          final bookingToEdit = state.bookingToEdit ?? widget.booking;
          context
              .read<ReservationEditBloc>()
              .add(StartEditingReservation(booking: bookingToEdit));
          showEditReservationMobileDialog(context, bookingToEdit);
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
              DetailsBookHeader(booking: widget.booking),
              24.h.verticalSpace,
              DetailsBookDetailsList(booking: widget.booking),
              24.h.verticalSpace,
              DetailsBookOccasionSection(booking: widget.booking),
              24.h.verticalSpace,
              DetailsBookSpecialRequestSection(booking: widget.booking),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
            padding: EdgeInsets.all(16.r).copyWith(top: 0),
            child: OutlinedButton.icon(
              onPressed: () => context
                  .read<DetailsBookBloc>()
                  .add(RequestEditBooking(widget.booking)),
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
            )),
      ),
    );
  }
}
