import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationMobileSport extends StatefulWidget {
  final BookingSport booking;

  const EditReservationMobileSport({super.key, required this.booking});

  @override
  State<EditReservationMobileSport> createState() =>
      _EditReservationMobileSportState();
}

class _EditReservationMobileSportState
    extends State<EditReservationMobileSport> {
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
                child: EditReservationFormMobileSport(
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
