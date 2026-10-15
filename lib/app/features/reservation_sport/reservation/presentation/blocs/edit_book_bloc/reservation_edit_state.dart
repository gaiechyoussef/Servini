part of 'reservation_edit_bloc.dart';

sealed class SportReservationEditState extends Equatable {
  const SportReservationEditState();

  @override
  List<Object?> get props => [];
}

final class SportReservationEditInitial extends SportReservationEditState {}

final class SportReservationEditReady extends SportReservationEditState {
  final BookingSport booking;
  final List<String> participants;
  final bool isAddingParticipant;
  final String name;
  final String phone;
  final String terrain;
  final String participantsCount;
  final String paid;
  final String total;
  final String advance;
  final String rest;
  final String date;
  final String startTime;
  final String endTime;

  const SportReservationEditReady({
    required this.booking,
    required this.participants,
    required this.name,
    required this.phone,
    required this.terrain,
    required this.participantsCount,
    required this.paid,
    required this.total,
    required this.advance,
    required this.rest,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.isAddingParticipant = false,
  });

  @override
  List<Object?> get props => [
        booking,
        participants,
        isAddingParticipant,
        name,
        phone,
        terrain,
        participantsCount,
        paid,
        total,
        advance,
        rest,
        date,
        startTime,
        endTime,
      ];

  SportReservationEditReady copyWith({
    BookingSport? booking,
    List<String>? participants,
    bool? isAddingParticipant,
    String? name,
    String? phone,
    String? terrain,
    String? participantsCount,
    String? paid,
    String? total,
    String? advance,
    String? rest,
    String? date,
    String? startTime,
    String? endTime,
  }) {
    return SportReservationEditReady(
      booking: booking ?? this.booking,
      participants: participants ?? this.participants,
      isAddingParticipant: isAddingParticipant ?? this.isAddingParticipant,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      terrain: terrain ?? this.terrain,
      participantsCount: participantsCount ?? this.participantsCount,
      paid: paid ?? this.paid,
      total: total ?? this.total,
      advance: advance ?? this.advance,
      rest: rest ?? this.rest,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }
}

