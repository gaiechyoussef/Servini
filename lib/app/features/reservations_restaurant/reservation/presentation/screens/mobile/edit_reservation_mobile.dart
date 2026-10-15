import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationMobile extends StatefulWidget {
  final Booking booking;

  const EditReservationMobile({super.key, required this.booking});

  @override
  State<EditReservationMobile> createState() => _EditReservationMobileState();
}

class _EditReservationMobileState extends State<EditReservationMobile> {
  late final ReservationEditBloc editBloc;

  @override
  void initState() {
    super.initState();
    editBloc = context.read<ReservationEditBloc>();
    editBloc.add(StartEditingReservation(booking: widget.booking));
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _startAddParticipant() {
    editBloc.add(const StartAddParticipant());
  }

  void _confirmAddParticipant() {
    final controller = editBloc.newParticipantController;
    if (controller == null) return;
    final participant = controller.text.trim();
    if (participant.isEmpty) return;
    editBloc.add(AddParticipant(participant: participant));
  }

  void _cancelAddParticipant() {
    editBloc.add(const CancelAddParticipant());
  }

  void _removeParticipant(String participant) {
    editBloc.add(RemoveParticipant(participant: participant));
  }

  void _saveChanges(BuildContext context) {
    final blocState = editBloc.state;
    if (blocState is! ReservationEditReady) return;

    final currentBooking = blocState.booking;

    final updatedBooking = Booking(
      name: editBloc.nameController.text,
      time: editBloc.selectedTime ?? currentBooking.time,
      phone:
          int.tryParse(editBloc.phoneController.text) ?? currentBooking.phone,
      status: currentBooking.status,
      current: currentBooking.current,
      total: currentBooking.total,
      statusColor: currentBooking.statusColor,
      statusIconCard: currentBooking.statusIconCard,
      date: editBloc.selectedDate ?? currentBooking.date,
      consumerProfile: editBloc.consumerProfileController.text,
      area: editBloc.areaController.text,
      occasion: editBloc.occasionController.text,
      specialRequest: editBloc.specialRequestController.text,
      participants: blocState.participants,
      tableNumber: editBloc.tableNumberController.text,
      numberOfGuests: int.tryParse(editBloc.numberOfGuestsController.text) ??
          currentBooking.numberOfGuests,
    );

    context.read<ReservationListBloc>().add(UpdateBooking(
          updatedBooking: updatedBooking,
          previousBooking: currentBooking,
        ));

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(Localized.of(context).changes_saved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = editBloc;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        leading: IconButton(
          icon: const ThemedSvg(AppImages.backIconPath),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          Localized.of(context).edit_reservation,
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
      body: Padding(
        padding: AppPaddings.allOffsetMediumPadding,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: EditReservationFormMobile(
                  editBloc: bloc,
                  onStartAddParticipant: _startAddParticipant,
                  onConfirmAddParticipant: _confirmAddParticipant,
                  onCancelAddParticipant: _cancelAddParticipant,
                  onRemoveParticipant: _removeParticipant,
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: AppPaddings.allOffsetMediumPadding,
                        side: const BorderSide(color: AppColors.orangeFF4B26),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(Localized.of(context).cancel),
                    ),
                  ),
                ),
                16.w.horizontalSpace,
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: OutlinedButton.styleFrom(
                        padding: AppPaddings.allOffsetMediumPadding,
                        side: const BorderSide(color: AppColors.orangeFF4B26),
                      ),
                      onPressed: () => _saveChanges(context),
                      child: Text(Localized.of(context).save),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
