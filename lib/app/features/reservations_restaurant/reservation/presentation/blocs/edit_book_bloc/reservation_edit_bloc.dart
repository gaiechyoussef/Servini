import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/booking_entity.dart';

part 'reservation_edit_event.dart';
part 'reservation_edit_state.dart';

class ReservationEditBloc
    extends Bloc<ReservationEditEvent, ReservationEditState> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController consumerProfileController =
      TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController occasionController = TextEditingController();
  final TextEditingController specialRequestController =
      TextEditingController();
  final TextEditingController tableNumberController = TextEditingController();
  final TextEditingController numberOfGuestsController =
      TextEditingController();
  TextEditingController? newParticipantController;

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode consumerProfileFocusNode = FocusNode();
  final FocusNode areaFocusNode = FocusNode();
  final FocusNode occasionFocusNode = FocusNode();
  final FocusNode specialRequestFocusNode = FocusNode();
  final FocusNode tableNumberFocusNode = FocusNode();
  final FocusNode numberOfGuestsFocusNode = FocusNode();
  FocusNode? newParticipantFocusNode;

  DateTime? selectedDate;
  String? selectedTime;

  ReservationEditBloc() : super(ReservationEditInitial()) {
    on<StartEditingReservation>(_onStartEditingReservation);
    on<NameChanged>(_onNameChanged);
    on<PhoneChanged>(_onPhoneChanged);
    on<ConsumerProfileChanged>(_onConsumerProfileChanged);
    on<AreaChanged>(_onAreaChanged);
    on<TableNumberChanged>(_onTableNumberChanged);
    on<OccasionChanged>(_onOccasionChanged);
    on<NumberOfGuestsChanged>(_onNumberOfGuestsChanged);
    on<SpecialRequestChanged>(_onSpecialRequestChanged);
    on<AddParticipant>(_onAddParticipant);
    on<RemoveParticipant>(_onRemoveParticipant);
    on<UpdateParticipants>(_onUpdateParticipants);
    on<StartAddParticipant>(_onStartAddParticipant);
    on<CancelAddParticipant>(_onCancelAddParticipant);
  }

  void _onStartEditingReservation(
      StartEditingReservation event, Emitter<ReservationEditState> emit) {
    _populateFormFields(event.booking);

    emit(ReservationEditReady(
      booking: event.booking,
      participants: List<String>.from(event.booking.participants),
      name: event.booking.name,
      phone: event.booking.phone.toString(),
      consumerProfile: event.booking.consumerProfile,
      area: event.booking.area,
      tableNumber: event.booking.tableNumber,
      occasion: event.booking.occasion,
      numberOfGuests: event.booking.numberOfGuests.toString(),
      specialRequest: event.booking.specialRequest,
    ));
  }

  void _onNameChanged(NameChanged event, Emitter<ReservationEditState> emit) {
    nameController.text = event.name;
    _updateField(emit, (state) => state.copyWith(name: event.name));
  }

  void _onPhoneChanged(PhoneChanged event, Emitter<ReservationEditState> emit) {
    phoneController.text = event.phone;
    _updateField(emit, (state) => state.copyWith(phone: event.phone));
  }

  void _onConsumerProfileChanged(
      ConsumerProfileChanged event, Emitter<ReservationEditState> emit) {
    consumerProfileController.text = event.consumerProfile;
    _updateField(
      emit,
      (state) => state.copyWith(consumerProfile: event.consumerProfile),
    );
  }

  void _onAreaChanged(AreaChanged event, Emitter<ReservationEditState> emit) {
    areaController.text = event.area;
    _updateField(emit, (state) => state.copyWith(area: event.area));
  }

  void _onTableNumberChanged(
      TableNumberChanged event, Emitter<ReservationEditState> emit) {
    tableNumberController.text = event.tableNumber;
    _updateField(emit, (state) => state.copyWith(tableNumber: event.tableNumber));
  }

  void _onOccasionChanged(
      OccasionChanged event, Emitter<ReservationEditState> emit) {
    occasionController.text = event.occasion;
    _updateField(emit, (state) => state.copyWith(occasion: event.occasion));
  }

  void _onNumberOfGuestsChanged(
      NumberOfGuestsChanged event, Emitter<ReservationEditState> emit) {
    numberOfGuestsController.text = event.numberOfGuests;
    _updateField(
      emit,
      (state) => state.copyWith(numberOfGuests: event.numberOfGuests),
    );
  }

  void _onSpecialRequestChanged(
      SpecialRequestChanged event, Emitter<ReservationEditState> emit) {
    specialRequestController.text = event.specialRequest;
    _updateField(
      emit,
      (state) => state.copyWith(specialRequest: event.specialRequest),
    );
  }

  void _onAddParticipant(
      AddParticipant event, Emitter<ReservationEditState> emit) {
    final currentState = state;

    if (currentState is ReservationEditReady) {
      final updatedParticipants = List<String>.from(currentState.participants)
        ..add(event.participant);

      emit(currentState.copyWith(
        participants: updatedParticipants,
        isAddingParticipant: false,
      ));

      _resetNewParticipantInputs();
    }
  }

  void _onRemoveParticipant(
      RemoveParticipant event, Emitter<ReservationEditState> emit) {
    final currentState = state;

    if (currentState is ReservationEditReady) {
      final updatedParticipants = List<String>.from(currentState.participants)
        ..remove(event.participant);

      emit(currentState.copyWith(participants: updatedParticipants));
    }
  }

  void _onUpdateParticipants(
      UpdateParticipants event, Emitter<ReservationEditState> emit) {
    final currentState = state;

    if (currentState is ReservationEditReady) {
      emit(currentState.copyWith(participants: event.participants));
    }
  }

  void _onStartAddParticipant(
      StartAddParticipant event, Emitter<ReservationEditState> emit) {
    final currentState = state;

    if (currentState is ReservationEditReady) {
      newParticipantController ??= TextEditingController();
      newParticipantController!.clear();
      newParticipantFocusNode ??= FocusNode();

      emit(currentState.copyWith(isAddingParticipant: true));
    }
  }

  void _onCancelAddParticipant(
      CancelAddParticipant event, Emitter<ReservationEditState> emit) {
    final currentState = state;

    if (currentState is ReservationEditReady) {
      _resetNewParticipantInputs();
      emit(currentState.copyWith(isAddingParticipant: false));
    }
  }

  void _populateFormFields(Booking booking) {
    nameController.text = booking.name;
    phoneController.text = booking.phone.toString();
    consumerProfileController.text = booking.consumerProfile;
    areaController.text = booking.area;
    occasionController.text = booking.occasion;
    specialRequestController.text = booking.specialRequest;
    tableNumberController.text = booking.tableNumber;
    numberOfGuestsController.text = booking.numberOfGuests.toString();
    selectedDate = booking.date;
    selectedTime = booking.time;
    _resetNewParticipantInputs();
  }

  void _resetNewParticipantInputs() {
    newParticipantController?.dispose();
    newParticipantFocusNode?.dispose();
    newParticipantController = null;
    newParticipantFocusNode = null;
  }

  void _updateField(
    Emitter<ReservationEditState> emit,
    ReservationEditReady Function(ReservationEditReady) update,
  ) {
    final currentState = state;
    if (currentState is ReservationEditReady) {
      emit(update(currentState));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    phoneController.dispose();
    consumerProfileController.dispose();
    areaController.dispose();
    occasionController.dispose();
    specialRequestController.dispose();
    tableNumberController.dispose();
    numberOfGuestsController.dispose();
    _resetNewParticipantInputs();

    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    consumerProfileFocusNode.dispose();
    areaFocusNode.dispose();
    occasionFocusNode.dispose();
    specialRequestFocusNode.dispose();
    tableNumberFocusNode.dispose();
    numberOfGuestsFocusNode.dispose();

    return super.close();
  }
}
