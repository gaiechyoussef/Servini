import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'add_book_event.dart';
import 'add_book_state.dart';

export 'add_book_event.dart';
export 'add_book_state.dart';

class AddBookBloc extends Bloc<AddBookEvent, AddBookState> {
  /// Text editing controllers
  final TextEditingController specialRequestController =
      TextEditingController();
  final TextEditingController teamBuildingController = TextEditingController();
  final TextEditingController numberOfGuestsController =
      TextEditingController();
  final TextEditingController tableNumberController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController firstNameTextEditingController =
      TextEditingController();
  final TextEditingController datePickerController = TextEditingController();

  /// Focus nodes
  final FocusNode specialRequestFocusNode = FocusNode();
  final FocusNode teamBuildingFocusNode = FocusNode();
  final FocusNode numberOfGuestsFocusNode = FocusNode();
  final FocusNode tableNumberFocusNode = FocusNode();
  final FocusNode timeFocusNode = FocusNode();
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode firstNameFocusNode = FocusNode();

  AddBookBloc() : super(const AddBookState()) {
    on<InitializeAddBookForm>(_onInitializeAddBookForm);
    on<TableNumberChanged>(_onTableNumberChanged);
    on<OccasionReservationChanged>(_onOccasionReservationChanged);
    on<ConsumerProfileChanged>(_onConsumerProfileChanged);
    on<AreaChanged>(_onAreaChanged);
    on<FirstNameChanged>(_onFirstNameChanged);
    on<PhoneChanged>(_onPhoneChanged);
    on<DateChanged>(_onDateChanged);
    on<TimeChanged>(_onTimeChanged);
    on<NumberOfGuestsChanged>(_onNumberOfGuestsChanged);
    on<SpecialRequestChanged>(_onSpecialRequestChanged);
    on<ConfirmAddBook>(_onConfirmAddBook);
    on<CancelAddBook>(_onCancelAddBook);
  }

  void _onInitializeAddBookForm(
    InitializeAddBookForm event,
    Emitter<AddBookState> emit,
  ) {
    tableNumberController.text = event.tableNumber;
    numberOfGuestsController.text = '1';
    emit(
      state.copyWith(
        selectedConsumerProfile: event.consumerProfile,
        selectedArea: event.area,
        selectedOccasionReservation: event.occasionReservation,
        selectedTableNumber: event.tableNumber,
        numberOfGuests: '1',
      ),
    );
  }

  void _onTableNumberChanged(
    TableNumberChanged event,
    Emitter<AddBookState> emit,
  ) {
    tableNumberController.text = event.tableNumber ?? '';
    emit(state.copyWith(selectedTableNumber: event.tableNumber));
  }

  void _onOccasionReservationChanged(
    OccasionReservationChanged event,
    Emitter<AddBookState> emit,
  ) {
    emit(
      state.copyWith(
        selectedOccasionReservation: event.occasionReservation,
      ),
    );
  }

  void _onConsumerProfileChanged(
    ConsumerProfileChanged event,
    Emitter<AddBookState> emit,
  ) {
    emit(state.copyWith(selectedConsumerProfile: event.consumerProfile));
  }

  void _onAreaChanged(AreaChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(selectedArea: event.area));
  }

  void _onFirstNameChanged(FirstNameChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(firstName: event.firstName));
  }

  void _onPhoneChanged(PhoneChanged event, Emitter<AddBookState> emit) {
    emit(state.copyWith(phoneNumber: event.phoneNumber));
  }

  void _onDateChanged(DateChanged event, Emitter<AddBookState> emit) {
    dateController.text = event.date;
    datePickerController.text = event.date;
    emit(state.copyWith(date: event.date));
  }

  void _onTimeChanged(TimeChanged event, Emitter<AddBookState> emit) {
    timeController.text = event.time;
    emit(state.copyWith(time: event.time));
  }

  void _onNumberOfGuestsChanged(
    NumberOfGuestsChanged event,
    Emitter<AddBookState> emit,
  ) {
    numberOfGuestsController.text = event.numberOfGuests;
    emit(state.copyWith(numberOfGuests: event.numberOfGuests));
  }

  void _onSpecialRequestChanged(
    SpecialRequestChanged event,
    Emitter<AddBookState> emit,
  ) {
    emit(state.copyWith(specialRequest: event.specialRequest));
  }

  void _onConfirmAddBook(ConfirmAddBook event, Emitter<AddBookState> emit) {
    emit(state.copyWith(shouldShowSuccessDialog: true));
    emit(state.copyWith(shouldShowSuccessDialog: false));
  }

  void _onCancelAddBook(CancelAddBook event, Emitter<AddBookState> emit) {
    emit(state.copyWith(shouldCloseAddFlow: true));
    emit(state.copyWith(shouldCloseAddFlow: false));
  }

  @override
  Future<void> close() {
    /// Dispose controllers
    specialRequestController.dispose();
    teamBuildingController.dispose();
    numberOfGuestsController.dispose();
    tableNumberController.dispose();
    timeController.dispose();
    dateController.dispose();
    phoneController.dispose();
    firstNameTextEditingController.dispose();
    datePickerController.dispose();

    /// Dispose focus nodes
    specialRequestFocusNode.dispose();
    teamBuildingFocusNode.dispose();
    numberOfGuestsFocusNode.dispose();
    tableNumberFocusNode.dispose();
    timeFocusNode.dispose();
    dateFocusNode.dispose();
    firstNameFocusNode.dispose();

    return super.close();
  }
}
