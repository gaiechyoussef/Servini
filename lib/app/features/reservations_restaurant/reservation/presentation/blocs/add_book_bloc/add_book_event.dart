import 'package:equatable/equatable.dart';

sealed class AddBookEvent extends Equatable {
  const AddBookEvent();

  @override
  List<Object?> get props => [];
}

class InitializeAddBookForm extends AddBookEvent {
  final String consumerProfile;
  final String area;
  final String occasionReservation;
  final String tableNumber;

  const InitializeAddBookForm({
    required this.consumerProfile,
    required this.area,
    required this.occasionReservation,
    required this.tableNumber,
  });

  @override
  List<Object?> get props =>
      [consumerProfile, area, occasionReservation, tableNumber];
}

class TableNumberChanged extends AddBookEvent {
  final String? tableNumber;

  const TableNumberChanged(this.tableNumber);

  @override
  List<Object?> get props => [tableNumber];
}

class OccasionReservationChanged extends AddBookEvent {
  final String? occasionReservation;

  const OccasionReservationChanged(this.occasionReservation);

  @override
  List<Object?> get props => [occasionReservation];
}

class ConsumerProfileChanged extends AddBookEvent {
  final String consumerProfile;

  const ConsumerProfileChanged(this.consumerProfile);

  @override
  List<Object?> get props => [consumerProfile];
}

class AreaChanged extends AddBookEvent {
  final String? area;

  const AreaChanged(this.area);

  @override
  List<Object?> get props => [area];
}

class FirstNameChanged extends AddBookEvent {
  final String firstName;

  const FirstNameChanged(this.firstName);

  @override
  List<Object?> get props => [firstName];
}

class PhoneChanged extends AddBookEvent {
  final String phoneNumber;

  const PhoneChanged(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}

class DateChanged extends AddBookEvent {
  final String date;

  const DateChanged(this.date);

  @override
  List<Object?> get props => [date];
}

class TimeChanged extends AddBookEvent {
  final String time;

  const TimeChanged(this.time);

  @override
  List<Object?> get props => [time];
}

class NumberOfGuestsChanged extends AddBookEvent {
  final String numberOfGuests;

  const NumberOfGuestsChanged(this.numberOfGuests);

  @override
  List<Object?> get props => [numberOfGuests];
}

class SpecialRequestChanged extends AddBookEvent {
  final String specialRequest;

  const SpecialRequestChanged(this.specialRequest);

  @override
  List<Object?> get props => [specialRequest];
}

class ConfirmAddBook extends AddBookEvent {
  const ConfirmAddBook();
}

class CancelAddBook extends AddBookEvent {
  const CancelAddBook();
}

