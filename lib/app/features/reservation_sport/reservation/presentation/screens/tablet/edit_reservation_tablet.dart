import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationDialogSport extends StatefulWidget {
  final BookingSport booking;

  const EditReservationDialogSport({super.key, required this.booking});

  @override
  State<EditReservationDialogSport> createState() =>
      _EditReservationDialogSportState();
}

class _EditReservationDialogSportState
    extends State<EditReservationDialogSport> {
  late final SportReservationEditBloc editBloc;

  @override
  void initState() {
    super.initState();
    editBloc = context.read<SportReservationEditBloc>();
    editBloc.add(StartEditingSportReservation(booking: widget.booking));
  }

  void _startAddParticipant() {
    editBloc.add(const SportStartAddParticipant());
  }

  void _confirmAddParticipant() {
    final controller = editBloc.newParticipantController;
    if (controller == null) return;
    final participant = controller.text.trim();
    if (participant.isEmpty) return;
    editBloc.add(SportAddParticipant(participant: participant));
  }

  void _cancelAddParticipant() {
    editBloc.add(const SportCancelAddParticipant());
  }

  void _removeParticipant(String participant) {
    editBloc.add(SportRemoveParticipant(participant: participant));
  }

  DateTime _combineDateAndTime(DateTime date, TimeOfDay time) {
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  void _saveChanges(BuildContext context) {
    final blocState = editBloc.state;
    if (blocState is! SportReservationEditReady) return;

    final currentBooking = blocState.booking;

    final selectedDate = editBloc.selectedDate ?? currentBooking.date;
    final selectedStartTime = editBloc.selectedStartTime ??
        TimeOfDay.fromDateTime(currentBooking.startTime);
    final selectedEndTime = editBloc.selectedEndTime ??
        TimeOfDay.fromDateTime(currentBooking.endTime);

    final total =
        int.tryParse(editBloc.totalController.text) ?? currentBooking.total;
    final advance =
        int.tryParse(editBloc.advanceController.text) ?? currentBooking.advance;
    final computedRest = total - advance < 0 ? 0 : total - advance;

    final updatedBooking = BookingSport(
      name: editBloc.nameController.text,
      phone:
          int.tryParse(editBloc.phoneController.text) ?? currentBooking.phone,
      date: selectedDate,
      startTime: _combineDateAndTime(selectedDate, selectedStartTime),
      endTime: _combineDateAndTime(selectedDate, selectedEndTime),
      participants: int.tryParse(editBloc.participantsCountController.text) ??
          currentBooking.participants,
      paid: int.tryParse(editBloc.paidController.text) ?? currentBooking.paid,
      total: total,
      advance: advance,
      rest: int.tryParse(editBloc.restController.text) ?? computedRest,
      terrain: editBloc.terrainController.text.isEmpty
          ? currentBooking.terrain
          : editBloc.terrainController.text,
      status: currentBooking.status,
      statusColor: currentBooking.statusColor,
      statusIconCard: currentBooking.statusIconCard,
      participantsList: blocState.participants,
    );

    context.read<SportReservationListBloc>().add(
          UpdateSportBooking(
            previousBooking: currentBooking,
            updatedBooking: updatedBooking,
          ),
        );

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
              EditReservationHeaderSport(
                onClose: () => Navigator.of(context).pop(),
              ),
              16.h.verticalSpace,
              Expanded(
                child: SingleChildScrollView(
                  child: EditReservationFormTabletSport(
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
