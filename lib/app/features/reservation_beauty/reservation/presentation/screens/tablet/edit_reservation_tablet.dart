import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationEstTablet extends StatefulWidget {
  final BookingEst booking;

  const EditReservationEstTablet({super.key, required this.booking});

  @override
  State<EditReservationEstTablet> createState() =>
      _EditReservationEstTabletState();
}

class _EditReservationEstTabletState extends State<EditReservationEstTablet> {
  late final EditReservationBloc editBloc;

  BookingEst get booking => widget.booking;

  @override
  void initState() {
    super.initState();
    editBloc = context.read<EditReservationBloc>();
    editBloc.initializeForm(booking);
  }

  Future<void> selectReservationDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: editBloc.selectedDate,
      firstDate: DateTime(DateTime.now().year - 5),
      lastDate: DateTime(DateTime.now().year + 5),
    );
    if (pickedDate != null) {
      setState(() {
        editBloc.setSelectedDate(pickedDate);
      });
    }
  }

  Future<void> selectReservationTime({required bool isStart}) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime:
          isStart ? editBloc.selectedStartTime : editBloc.selectedEndTime,
    );
    if (pickedTime != null) {
      setState(() {
        if (isStart) {
          editBloc.setSelectedStartTime(pickedTime);
        } else {
          editBloc.setSelectedEndTime(pickedTime);
        }
      });
    }
  }

  void addServiceEntry() {
    setState(() {
      editBloc.addServiceEntry();
    });
  }

  void removeServiceEntry(int index) {
    setState(() {
      editBloc.removeServiceEntry(index);
    });
  }

  void saveChanges(BuildContext context) {
    final updatedBooking = BookingEst(
      name: editBloc.nameController.text.trim().isEmpty
          ? booking.name
          : editBloc.nameController.text.trim(),
      phone: int.tryParse(editBloc.phoneController.text) ?? booking.phone,
      status: booking.status,
      statusColor: booking.statusColor,
      statusIconCard: booking.statusIconCard,
      totalPrice: int.tryParse(editBloc.totalPriceController.text) ??
          booking.totalPrice,
      avance: int.tryParse(editBloc.avanceController.text) ?? booking.avance,
      rest: int.tryParse(editBloc.restController.text) ?? booking.rest,
      specialRequest: editBloc.specialRequestController.text,
      date: DateTime(
        editBloc.selectedDate.year,
        editBloc.selectedDate.month,
        editBloc.selectedDate.day,
      ),
      startTime: DateTime(
        editBloc.selectedDate.year,
        editBloc.selectedDate.month,
        editBloc.selectedDate.day,
        editBloc.selectedStartTime.hour,
        editBloc.selectedStartTime.minute,
      ),
      endTime: DateTime(
        editBloc.selectedDate.year,
        editBloc.selectedDate.month,
        editBloc.selectedDate.day,
        editBloc.selectedEndTime.hour,
        editBloc.selectedEndTime.minute,
      ),
      servicesStaff: editBloc.buildServicesStaff(),
    );

    context.read<HomeBookBloc>().add(
          UpdateHomeReservationBooking(
            previousBooking: booking,
            updatedBooking: updatedBooking,
          ),
        );

    context
        .read<EditReservationBloc>()
        .add(SaveReservationChangesEvent(updatedBooking: updatedBooking));

    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(Localized.of(context).changes_saved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPaddings.allOffsetLargePadding,
        child: EditReservationFormTabletEst(
          editBloc: editBloc,
          onSelectDate: selectReservationDate,
          onSelectTime: (isStart) => selectReservationTime(isStart: isStart),
          onAddService: addServiceEntry,
          onRemoveService: removeServiceEntry,
          onSave: () => saveChanges(context),
          onCancel: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}
