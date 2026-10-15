import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_book_event.dart';
part 'add_book_state.dart';

enum SportPaymentType { single, split }

enum SportPaymentMethod { cash, cheque, tpe, transfer }

double _calculateRest(double total, double advance) {
  final rest = total - advance;
  return rest < 0 ? 0 : rest;
}

class AddBookBloc extends Bloc<AddBookEvent, AddBookState> {
  AddBookBloc() : super(AddBookState()) {
    totalController.text = state.totalAmount.toStringAsFixed(0);
    advanceController.text = state.advanceAmount.toStringAsFixed(0);
    restController.text = state.restAmount.toStringAsFixed(0);

    on<SportChanged>(_onSportChanged);
    on<TerrainChanged>(_onTerrainChanged);
    on<WithCoachToggled>(_onWithCoachToggled);
    on<EquipmentIncludedToggled>(_onEquipmentIncludedToggled);
    on<MarkAsGuestToggled>(_onMarkAsGuestToggled);
    on<PaymentMethodChanged>(_onPaymentMethodChanged);
    on<ParticipantEmailChanged>(_onParticipantEmailChanged);
    on<AddParticipant>(_onAddParticipant);
    on<RemoveParticipant>(_onRemoveParticipant);
    on<NameChanged>(_onNameChanged);
    on<PhoneChanged>(_onPhoneChanged);
    on<DateChanged>(_onDateChanged);
    on<TimeChanged>(_onTimeChanged);
    on<ReferenceChanged>(_onReferenceChanged);
    on<ConfirmAddBook>(_onConfirmAddBook);
    on<CancelAddBook>(_onCancelAddBook);
    on<ResetAddBookSignals>(_onResetSignals);
  }

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController participantController = TextEditingController();
  final TextEditingController totalController =
      TextEditingController(text: '0');
  final TextEditingController advanceController =
      TextEditingController(text: '0');
  final TextEditingController restController = TextEditingController(text: '0');
  final TextEditingController referenceController = TextEditingController();

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode timeFocusNode = FocusNode();
  final FocusNode participantFocusNode = FocusNode();
  final FocusNode referenceFocusNode = FocusNode();

  void _onSportChanged(SportChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(selectedSport: event.sport));
  }

  void _onTerrainChanged(TerrainChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(selectedTerrain: event.terrain));
  }

  void _onWithCoachToggled(
    WithCoachToggled event,
    Emitter<AddBookState> emit,
  ) {
    emit(state.copyWith(withCoach: event.withCoach));
  }

  void _onEquipmentIncludedToggled(
    EquipmentIncludedToggled event,
    Emitter<AddBookState> emit,
  ) {
    emit(state.copyWith(equipmentIncluded: event.equipmentIncluded));
  }

  void _onMarkAsGuestToggled(
    MarkAsGuestToggled event,
    Emitter<AddBookState> emit,
  ) {
    emit(state.copyWith(markAsGuest: event.markAsGuest));
  }

  void _onPaymentMethodChanged(
    PaymentMethodChanged event,
    Emitter<AddBookState> emit,
  ) {
    emit(state.copyWith(paymentMethod: event.method));
  }

  void _onParticipantEmailChanged(
    ParticipantEmailChanged event,
    Emitter<AddBookState> emit,
  ) {
    emit(
      state.copyWith(
        showParticipantValidation: event.showValidation,
        participantHasAtSymbol: event.hasAtSymbol,
        participantHasDot: event.hasDot,
        participantIsValidFormat: event.isValidFormat,
      ),
    );
  }

  void _onAddParticipant(AddParticipant event, Emitter<AddBookState> emit) {
    if (state.participants.contains(event.email)) return;
    final updatedParticipants = List<String>.from(state.participants)
      ..add(event.email);
    participantController.clear();
    emit(
      state.copyWith(
        participants: updatedParticipants,
        showParticipantValidation: false,
        participantHasAtSymbol: false,
        participantHasDot: false,
        participantIsValidFormat: false,
      ),
    );
  }

  void _onRemoveParticipant(
    RemoveParticipant event,
    Emitter<AddBookState> emit,
  ) {
    final updatedParticipants = List<String>.from(state.participants)
      ..remove(event.email);
    emit(state.copyWith(participants: updatedParticipants));
  }

  void _onNameChanged(NameChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(clientName: event.name));
  }

  void _onPhoneChanged(PhoneChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(phoneNumber: event.phone));
  }

  void _onDateChanged(DateChanged event, Emitter<AddBookState> emit) {
    dateController.text = event.date;
    emit(state.copyWith(date: event.date));
  }

  void _onTimeChanged(TimeChanged event, Emitter<AddBookState> emit) {
    timeController.text = event.time;
    emit(state.copyWith(time: event.time));
  }

  void _onReferenceChanged(
    ReferenceChanged event,
    Emitter<AddBookState> emit,
  ) {
    referenceController.text = event.reference;
    emit(state.copyWith(reference: event.reference));
  }

  void _onConfirmAddBook(
    ConfirmAddBook event,
    Emitter<AddBookState> emit,
  ) {
    emit(
      state.copyWith(
        shouldShowSuccessDialog: true,
        shouldCloseAddFlow: false,
      ),
    );
    emit(state.copyWith(shouldShowSuccessDialog: false));
  }

  void _onCancelAddBook(CancelAddBook event, Emitter<AddBookState> emit) {
    emit(
      state.copyWith(
        shouldCloseAddFlow: true,
        shouldShowSuccessDialog: false,
      ),
    );
    emit(state.copyWith(shouldCloseAddFlow: false));
  }

  void _onResetSignals(
    ResetAddBookSignals event,
    Emitter<AddBookState> emit,
  ) {
    final initialState = AddBookState();
    totalController.text = initialState.totalAmount.toStringAsFixed(0);
    advanceController.text = initialState.advanceAmount.toStringAsFixed(0);
    restController.text = initialState.restAmount.toStringAsFixed(0);
    emit(initialState);
  }

  @override
  Future<void> close() {
    nameController.dispose();
    phoneController.dispose();
    dateController.dispose();
    timeController.dispose();
    participantController.dispose();
    totalController.dispose();
    advanceController.dispose();
    restController.dispose();
    referenceController.dispose();

    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    dateFocusNode.dispose();
    timeFocusNode.dispose();
    participantFocusNode.dispose();
    referenceFocusNode.dispose();

    return super.close();
  }
}
