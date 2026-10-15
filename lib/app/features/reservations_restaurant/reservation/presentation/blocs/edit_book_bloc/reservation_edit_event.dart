part of 'reservation_edit_bloc.dart';

sealed class ReservationEditEvent extends Equatable {
  const ReservationEditEvent();

  @override
  List<Object?> get props => [];
}

class StartEditingReservation extends ReservationEditEvent {
  final Booking booking;

  const StartEditingReservation({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class NameChanged extends ReservationEditEvent {
  final String name;

  const NameChanged({required this.name});

  @override
  List<Object?> get props => [name];
}

class PhoneChanged extends ReservationEditEvent {
  final String phone;

  const PhoneChanged({required this.phone});

  @override
  List<Object?> get props => [phone];
}

class ConsumerProfileChanged extends ReservationEditEvent {
  final String consumerProfile;

  const ConsumerProfileChanged({required this.consumerProfile});

  @override
  List<Object?> get props => [consumerProfile];
}

class AreaChanged extends ReservationEditEvent {
  final String area;

  const AreaChanged({required this.area});

  @override
  List<Object?> get props => [area];
}

class TableNumberChanged extends ReservationEditEvent {
  final String tableNumber;

  const TableNumberChanged({required this.tableNumber});

  @override
  List<Object?> get props => [tableNumber];
}

class OccasionChanged extends ReservationEditEvent {
  final String occasion;

  const OccasionChanged({required this.occasion});

  @override
  List<Object?> get props => [occasion];
}

class NumberOfGuestsChanged extends ReservationEditEvent {
  final String numberOfGuests;

  const NumberOfGuestsChanged({required this.numberOfGuests});

  @override
  List<Object?> get props => [numberOfGuests];
}

class SpecialRequestChanged extends ReservationEditEvent {
  final String specialRequest;

  const SpecialRequestChanged({required this.specialRequest});

  @override
  List<Object?> get props => [specialRequest];
}

class AddParticipant extends ReservationEditEvent {
  final String participant;

  const AddParticipant({required this.participant});

  @override
  List<Object?> get props => [participant];
}

class RemoveParticipant extends ReservationEditEvent {
  final String participant;

  const RemoveParticipant({required this.participant});

  @override
  List<Object?> get props => [participant];
}

class UpdateParticipants extends ReservationEditEvent {
  final List<String> participants;

  const UpdateParticipants({required this.participants});

  @override
  List<Object?> get props => [participants];
}

class StartAddParticipant extends ReservationEditEvent {
  const StartAddParticipant();
}

class CancelAddParticipant extends ReservationEditEvent {
  const CancelAddParticipant();
}

