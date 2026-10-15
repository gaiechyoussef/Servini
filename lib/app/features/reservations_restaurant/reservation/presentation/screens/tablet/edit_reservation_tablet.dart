import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationDialog extends StatefulWidget {
  final Booking booking;

  const EditReservationDialog({super.key, required this.booking});

  @override
  State<EditReservationDialog> createState() => _EditReservationDialogState();
}

class _EditReservationDialogState extends State<EditReservationDialog> {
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
      body: Padding(
        padding: AppPaddings.allOffsetSmallPadding,
        child: Container(
          padding: AppPaddings.allOffsetLargePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditReservationHeader(
                onClose: () => Navigator.of(context).pop(),
              ),
              16.h.verticalSpace,
              Expanded(
                child: SingleChildScrollView(
                  child: EditReservationFormTablet(
                    editBloc: bloc,
                    onStartAddParticipant: _startAddParticipant,
                    onConfirmAddParticipant: _confirmAddParticipant,
                    onCancelAddParticipant: _cancelAddParticipant,
                    onRemoveParticipant: _removeParticipant,
                  ),
                ),
              ),
              24.h.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(Localized.of(context).cancel),
                    ),
                  ),
                  16.w.horizontalSpace,
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _saveChanges(context),
                      child: Text(Localized.of(context).save),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
