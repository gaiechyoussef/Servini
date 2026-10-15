import 'package:equatable/equatable.dart';

class AddBookState extends Equatable {
  final bool shouldShowSuccessDialog;
  final bool shouldCloseAddFlow;
  final String? selectedConsumerProfile;
  final String? selectedArea;
  final String? selectedTableNumber;
  final String? selectedOccasionReservation;
  final String? firstName;
  final String? phoneNumber;
  final String? date;
  final String? time;
  final String? numberOfGuests;
  final String? specialRequest;

  const AddBookState({
    this.shouldShowSuccessDialog = false,
    this.shouldCloseAddFlow = false,
    this.selectedConsumerProfile,
    this.selectedArea,
    this.selectedTableNumber,
    this.selectedOccasionReservation,
    this.firstName,
    this.phoneNumber,
    this.date,
    this.time,
    this.numberOfGuests,
    this.specialRequest,
  });

  AddBookState copyWith({
    bool? shouldShowSuccessDialog,
    bool? shouldCloseAddFlow,
    String? selectedConsumerProfile,
    String? selectedArea,
    String? selectedTableNumber,
    String? selectedOccasionReservation,
    String? firstName,
    String? phoneNumber,
    String? date,
    String? time,
    String? numberOfGuests,
    String? specialRequest,
  }) {
    return AddBookState(
      shouldShowSuccessDialog:
          shouldShowSuccessDialog ?? this.shouldShowSuccessDialog,
      shouldCloseAddFlow: shouldCloseAddFlow ?? this.shouldCloseAddFlow,
      selectedConsumerProfile:
          selectedConsumerProfile ?? this.selectedConsumerProfile,
      selectedArea: selectedArea ?? this.selectedArea,
      selectedTableNumber: selectedTableNumber ?? this.selectedTableNumber,
      selectedOccasionReservation:
          selectedOccasionReservation ?? this.selectedOccasionReservation,
      firstName: firstName ?? this.firstName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      date: date ?? this.date,
      time: time ?? this.time,
      numberOfGuests: numberOfGuests ?? this.numberOfGuests,
      specialRequest: specialRequest ?? this.specialRequest,
    );
  }

  @override
  List<Object?> get props => [
        shouldShowSuccessDialog,
        shouldCloseAddFlow,
        selectedConsumerProfile,
        selectedArea,
        selectedTableNumber,
        selectedOccasionReservation,
        firstName,
        phoneNumber,
        date,
        time,
        numberOfGuests,
        specialRequest,
      ];
}

