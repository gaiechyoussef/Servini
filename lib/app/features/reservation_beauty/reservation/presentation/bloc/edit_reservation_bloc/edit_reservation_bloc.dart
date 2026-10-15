import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
part 'edit_reservation_event.dart';
part 'edit_reservation_state.dart';

class EditReservationBloc
    extends Bloc<EditReservationEvent, EditReservationState> {
  EditReservationBloc() : super(const EditReservationState()) {
    on<SaveReservationChangesEvent>(_onSaveChanges);
    on<ResetEditReservationSignals>(_onResetSignals);
  }

  // Shared controllers / focus nodes for edit forms (mobile & tablet)
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController totalPriceController = TextEditingController();
  final TextEditingController avanceController = TextEditingController();
  final TextEditingController restController = TextEditingController();
  final TextEditingController specialRequestController =
      TextEditingController();

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode startTimeFocusNode = FocusNode();
  final FocusNode endTimeFocusNode = FocusNode();
  final FocusNode totalPriceFocusNode = FocusNode();
  final FocusNode avanceFocusNode = FocusNode();
  final FocusNode restFocusNode = FocusNode();
  final FocusNode specialRequestFocusNode = FocusNode();

  final DateFormat dateFormatter = DateFormat('dd/MM/yyyy');
  final DateFormat timeFormatter = DateFormat('HH:mm');

  late DateTime selectedDate;
  late TimeOfDay selectedStartTime;
  late TimeOfDay selectedEndTime;

  late List<ServiceStaffFieldControllers> serviceEntries;
  bool _initialized = false;

  void initializeForm(BookingEst booking) {
    if (_initialized) return;
    nameController.text = booking.name;
    phoneController.text = booking.phone.toString();
    totalPriceController.text = booking.totalPrice.toString();
    avanceController.text = booking.avance.toString();
    restController.text = booking.rest.toString();
    specialRequestController.text = booking.specialRequest;

    selectedDate = DateTime(
      booking.date.year,
      booking.date.month,
      booking.date.day,
    );
    selectedStartTime = TimeOfDay.fromDateTime(booking.startTime);
    selectedEndTime = TimeOfDay.fromDateTime(booking.endTime);

    dateController.text = dateFormatter.format(selectedDate);
    startTimeController.text = formatTime(selectedStartTime);
    endTimeController.text = formatTime(selectedEndTime);

    serviceEntries = booking.servicesStaff.isNotEmpty
        ? booking.servicesStaff
            .map(
              (service) => ServiceStaffFieldControllers(
                service: service.service,
                staff: service.staff,
              ),
            )
            .toList()
        : [ServiceStaffFieldControllers()];

    _initialized = true;
  }

  void setSelectedDate(DateTime date) {
    selectedDate = date;
    dateController.text = dateFormatter.format(date);
  }

  void setSelectedStartTime(TimeOfDay time) {
    selectedStartTime = time;
    startTimeController.text = formatTime(time);
  }

  void setSelectedEndTime(TimeOfDay time) {
    selectedEndTime = time;
    endTimeController.text = formatTime(time);
  }

  String formatTime(TimeOfDay time) {
    final dateTime = DateTime(0, 1, 1, time.hour, time.minute);
    return timeFormatter.format(dateTime);
  }

  void addServiceEntry() {
    serviceEntries.add(ServiceStaffFieldControllers());
  }

  void removeServiceEntry(int index) {
    if (serviceEntries.length == 1) return;
    final removed = serviceEntries.removeAt(index);
    removed.dispose();
  }

  List<ServiceStaff> buildServicesStaff() {
    return serviceEntries
        .map(
          (entry) => ServiceStaff(
            service: entry.serviceController.text.trim().isEmpty
                ? '-'
                : entry.serviceController.text.trim(),
            staff: entry.staffController.text.trim().isEmpty
                ? '-'
                : entry.staffController.text.trim(),
          ),
        )
        .toList();
  }

  void _onSaveChanges(
    SaveReservationChangesEvent event,
    Emitter<EditReservationState> emit,
  ) {
    emit(
      state.copyWith(
        saveSuccess: true,
        updatedBooking: event.updatedBooking,
      ),
    );
    emit(
      state.copyWith(
        saveSuccess: false,
        updatedBooking: event.updatedBooking,
      ),
    );
  }

  void _onResetSignals(
    ResetEditReservationSignals event,
    Emitter<EditReservationState> emit,
  ) {
    emit(const EditReservationState());
  }

  @override
  Future<void> close() {
    nameController.dispose();
    phoneController.dispose();
    dateController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    totalPriceController.dispose();
    avanceController.dispose();
    restController.dispose();
    specialRequestController.dispose();

    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    dateFocusNode.dispose();
    startTimeFocusNode.dispose();
    endTimeFocusNode.dispose();
    totalPriceFocusNode.dispose();
    avanceFocusNode.dispose();
    restFocusNode.dispose();
    specialRequestFocusNode.dispose();

    for (final entry in serviceEntries) {
      entry.dispose();
    }

    return super.close();
  }
}

class ServiceStaffFieldControllers {
  ServiceStaffFieldControllers({String? service, String? staff})
      : serviceController = TextEditingController(text: service ?? ''),
        staffController = TextEditingController(text: staff ?? ''),
        serviceFocusNode = FocusNode(),
        staffFocusNode = FocusNode();

  final TextEditingController serviceController;
  final TextEditingController staffController;
  final FocusNode serviceFocusNode;
  final FocusNode staffFocusNode;

  void dispose() {
    serviceController.dispose();
    staffController.dispose();
    serviceFocusNode.dispose();
    staffFocusNode.dispose();
  }
}

