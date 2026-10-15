part of 'reservation_edit_bloc.dart';

sealed class SportReservationEditEvent extends Equatable {
  const SportReservationEditEvent();

  @override
  List<Object?> get props => [];
}

class StartEditingSportReservation extends SportReservationEditEvent {
  final BookingSport booking;

  const StartEditingSportReservation({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class SportNameChanged extends SportReservationEditEvent {
  final String name;

  const SportNameChanged({required this.name});

  @override
  List<Object?> get props => [name];
}

class SportPhoneChanged extends SportReservationEditEvent {
  final String phone;

  const SportPhoneChanged({required this.phone});

  @override
  List<Object?> get props => [phone];
}

class SportTerrainChanged extends SportReservationEditEvent {
  final String terrain;

  const SportTerrainChanged({required this.terrain});

  @override
  List<Object?> get props => [terrain];
}

class SportDateChanged extends SportReservationEditEvent {
  final DateTime date;

  const SportDateChanged(this.date);

  @override
  List<Object?> get props => [date];
}

class SportStartTimeChanged extends SportReservationEditEvent {
  final TimeOfDay startTime;

  const SportStartTimeChanged(this.startTime);

  @override
  List<Object?> get props => [startTime];
}

class SportEndTimeChanged extends SportReservationEditEvent {
  final TimeOfDay endTime;

  const SportEndTimeChanged(this.endTime);

  @override
  List<Object?> get props => [endTime];
}

class SportParticipantsCountChanged extends SportReservationEditEvent {
  final String participantsCount;

  const SportParticipantsCountChanged({required this.participantsCount});

  @override
  List<Object?> get props => [participantsCount];
}

class SportPaidChanged extends SportReservationEditEvent {
  final String paid;

  const SportPaidChanged({required this.paid});

  @override
  List<Object?> get props => [paid];
}

class SportTotalChanged extends SportReservationEditEvent {
  final String total;

  const SportTotalChanged({required this.total});

  @override
  List<Object?> get props => [total];
}

class SportAdvanceChanged extends SportReservationEditEvent {
  final String advance;

  const SportAdvanceChanged({required this.advance});

  @override
  List<Object?> get props => [advance];
}

class SportAddParticipant extends SportReservationEditEvent {
  final String participant;

  const SportAddParticipant({required this.participant});

  @override
  List<Object?> get props => [participant];
}

class SportRemoveParticipant extends SportReservationEditEvent {
  final String participant;

  const SportRemoveParticipant({required this.participant});

  @override
  List<Object?> get props => [participant];
}

class SportStartAddParticipant extends SportReservationEditEvent {
  const SportStartAddParticipant();
}

class SportCancelAddParticipant extends SportReservationEditEvent {
  const SportCancelAddParticipant();
}
