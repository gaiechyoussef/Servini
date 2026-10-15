import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

part 'reservation_edit_event.dart';
part 'reservation_edit_state.dart';

class SportReservationEditBloc
    extends Bloc<SportReservationEditEvent, SportReservationEditState> {
  SportReservationEditBloc() : super(SportReservationEditInitial()) {
    on<StartEditingSportReservation>(_onStartEditingReservation);
    on<SportNameChanged>(_onNameChanged);
    on<SportPhoneChanged>(_onPhoneChanged);
    on<SportTerrainChanged>(_onTerrainChanged);
    on<SportDateChanged>(_onDateChanged);
    on<SportStartTimeChanged>(_onStartTimeChanged);
    on<SportEndTimeChanged>(_onEndTimeChanged);
    on<SportParticipantsCountChanged>(_onParticipantsCountChanged);
    on<SportPaidChanged>(_onPaidChanged);
    on<SportTotalChanged>(_onTotalChanged);
    on<SportAdvanceChanged>(_onAdvanceChanged);
    on<SportAddParticipant>(_onAddParticipant);
    on<SportRemoveParticipant>(_onRemoveParticipant);
    on<SportStartAddParticipant>(_onStartAddParticipant);
    on<SportCancelAddParticipant>(_onCancelAddParticipant);
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController terrainController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController participantsCountController =
      TextEditingController();
  final TextEditingController paidController = TextEditingController();
  final TextEditingController totalController = TextEditingController();
  final TextEditingController advanceController = TextEditingController();
  final TextEditingController restController = TextEditingController();
  TextEditingController? newParticipantController;

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode terrainFocusNode = FocusNode();
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode startTimeFocusNode = FocusNode();
  final FocusNode endTimeFocusNode = FocusNode();
  final FocusNode participantsCountFocusNode = FocusNode();
  final FocusNode paidFocusNode = FocusNode();
  final FocusNode totalFocusNode = FocusNode();
  final FocusNode advanceFocusNode = FocusNode();
  final FocusNode restFocusNode = FocusNode();
  FocusNode? newParticipantFocusNode;

  DateTime? selectedDate;
  TimeOfDay? selectedStartTime;
  TimeOfDay? selectedEndTime;

  void _onStartEditingReservation(
    StartEditingSportReservation event,
    Emitter<SportReservationEditState> emit,
  ) {
    _populateFormFields(event.booking);

    emit(
      SportReservationEditReady(
        booking: event.booking,
        participants: List<String>.from(event.booking.participantsList),
        name: event.booking.name,
        phone: event.booking.phone.toString(),
        terrain: event.booking.terrain,
        participantsCount: event.booking.participants.toString(),
        paid: event.booking.paid.toString(),
        total: event.booking.total.toString(),
        advance: event.booking.advance.toString(),
        rest: event.booking.rest.toString(),
        date: dateController.text,
        startTime: startTimeController.text,
        endTime: endTimeController.text,
      ),
    );
  }

  void _onNameChanged(
    SportNameChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    nameController.text = event.name;
    _updateField(emit, (state) => state.copyWith(name: event.name));
  }

  void _onPhoneChanged(
    SportPhoneChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    phoneController.text = event.phone;
    _updateField(emit, (state) => state.copyWith(phone: event.phone));
  }

  void _onTerrainChanged(
    SportTerrainChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    terrainController.text = event.terrain;
    _updateField(emit, (state) => state.copyWith(terrain: event.terrain));
  }

  void _onDateChanged(
    SportDateChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    selectedDate = event.date;
    final formattedDate = _formatDate(event.date);
    dateController.text = formattedDate;
    _updateField(emit, (state) => state.copyWith(date: formattedDate));
  }

  void _onStartTimeChanged(
    SportStartTimeChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    selectedStartTime = event.startTime;
    final formattedTime = _formatTimeOfDay(event.startTime);
    startTimeController.text = formattedTime;
    _updateField(emit, (state) => state.copyWith(startTime: formattedTime));
  }

  void _onEndTimeChanged(
    SportEndTimeChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    selectedEndTime = event.endTime;
    final formattedTime = _formatTimeOfDay(event.endTime);
    endTimeController.text = formattedTime;
    _updateField(emit, (state) => state.copyWith(endTime: formattedTime));
  }

  void _onParticipantsCountChanged(
    SportParticipantsCountChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    participantsCountController.text = event.participantsCount;
    _updateField(
      emit,
      (state) => state.copyWith(participantsCount: event.participantsCount),
    );
  }

  void _onPaidChanged(
    SportPaidChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    paidController.text = event.paid;
    _updateField(emit, (state) => state.copyWith(paid: event.paid));
  }

  void _onTotalChanged(
    SportTotalChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    totalController.text = event.total;
    final restText = _calculateRest(event.total, advanceController.text);
    restController.text = restText;
    _updateField(
      emit,
      (state) => state.copyWith(total: event.total, rest: restText),
    );
  }

  void _onAdvanceChanged(
    SportAdvanceChanged event,
    Emitter<SportReservationEditState> emit,
  ) {
    advanceController.text = event.advance;
    final restText = _calculateRest(totalController.text, event.advance);
    restController.text = restText;
    _updateField(
      emit,
      (state) => state.copyWith(advance: event.advance, rest: restText),
    );
  }

  void _onAddParticipant(
    SportAddParticipant event,
    Emitter<SportReservationEditState> emit,
  ) {
    final currentState = state;
    if (currentState is! SportReservationEditReady) return;

    final updatedParticipants = List<String>.from(currentState.participants)
      ..add(event.participant);

    final updatedCount = updatedParticipants.length.toString();
    participantsCountController.text = updatedCount;

    emit(
      currentState.copyWith(
        participants: updatedParticipants,
        participantsCount: updatedCount,
        isAddingParticipant: false,
      ),
    );

    _resetNewParticipantInputs();
  }

  void _onRemoveParticipant(
    SportRemoveParticipant event,
    Emitter<SportReservationEditState> emit,
  ) {
    final currentState = state;
    if (currentState is! SportReservationEditReady) return;

    final updatedParticipants = List<String>.from(currentState.participants)
      ..remove(event.participant);
    final updatedCount = updatedParticipants.length.toString();
    participantsCountController.text = updatedCount;

    emit(
      currentState.copyWith(
        participants: updatedParticipants,
        participantsCount: updatedCount,
      ),
    );
  }

  void _onStartAddParticipant(
    SportStartAddParticipant event,
    Emitter<SportReservationEditState> emit,
  ) {
    final currentState = state;
    if (currentState is! SportReservationEditReady) return;

    newParticipantController ??= TextEditingController();
    newParticipantController!.clear();
    newParticipantFocusNode ??= FocusNode();

    emit(currentState.copyWith(isAddingParticipant: true));
  }

  void _onCancelAddParticipant(
    SportCancelAddParticipant event,
    Emitter<SportReservationEditState> emit,
  ) {
    final currentState = state;
    if (currentState is! SportReservationEditReady) return;

    _resetNewParticipantInputs();
    emit(currentState.copyWith(isAddingParticipant: false));
  }

  void _populateFormFields(BookingSport booking) {
    selectedDate = booking.date;
    selectedStartTime = TimeOfDay.fromDateTime(booking.startTime);
    selectedEndTime = TimeOfDay.fromDateTime(booking.endTime);

    nameController.text = booking.name;
    phoneController.text = booking.phone.toString();
    terrainController.text = booking.terrain;
    participantsCountController.text = booking.participants.toString();
    paidController.text = booking.paid.toString();
    totalController.text = booking.total.toString();
    advanceController.text = booking.advance.toString();
    restController.text = booking.rest.toString();
    dateController.text = _formatDate(booking.date);
    startTimeController.text = _formatTimeOfDay(selectedStartTime!);
    endTimeController.text = _formatTimeOfDay(selectedEndTime!);

    _resetNewParticipantInputs();
  }

  String _formatDate(DateTime date) => DateFormat('dd/MM/yyyy').format(date);

  String _formatTimeOfDay(TimeOfDay time) {
    final date = DateTime(0, 1, 1, time.hour, time.minute);
    return DateFormat('HH:mm').format(date);
  }

  String _calculateRest(String totalText, String advanceText) {
    final total = double.tryParse(totalText) ?? 0;
    final advance = double.tryParse(advanceText) ?? 0;
    final rest = total - advance;
    return rest < 0 ? '0' : rest.toStringAsFixed(0);
  }

  void _resetNewParticipantInputs() {
    newParticipantController?.dispose();
    newParticipantFocusNode?.dispose();
    newParticipantController = null;
    newParticipantFocusNode = null;
  }

  void _updateField(
    Emitter<SportReservationEditState> emit,
    SportReservationEditReady Function(SportReservationEditReady) update,
  ) {
    final currentState = state;
    if (currentState is SportReservationEditReady) {
      emit(update(currentState));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    phoneController.dispose();
    terrainController.dispose();
    dateController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    participantsCountController.dispose();
    paidController.dispose();
    totalController.dispose();
    advanceController.dispose();
    restController.dispose();
    _resetNewParticipantInputs();

    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    terrainFocusNode.dispose();
    dateFocusNode.dispose();
    startTimeFocusNode.dispose();
    endTimeFocusNode.dispose();
    participantsCountFocusNode.dispose();
    paidFocusNode.dispose();
    totalFocusNode.dispose();
    advanceFocusNode.dispose();
    restFocusNode.dispose();

    return super.close();
  }
}

