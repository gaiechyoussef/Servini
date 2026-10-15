part of 'reservation_edit_bloc.dart';

sealed class ReservationEditState extends Equatable {
  const ReservationEditState();

  @override
  List<Object?> get props => [];
}

final class ReservationEditInitial extends ReservationEditState {}

final class ReservationEditReady extends ReservationEditState {
  final Booking booking;
  final List<String> participants;
  final bool isAddingParticipant;
  final String name;
  final String phone;
  final String consumerProfile;
  final String area;
  final String tableNumber;
  final String occasion;
  final String numberOfGuests;
  final String specialRequest;

  const ReservationEditReady({
    required this.booking,
    required this.participants,
    required this.name,
    required this.phone,
    required this.consumerProfile,
    required this.area,
    required this.tableNumber,
    required this.occasion,
    required this.numberOfGuests,
    required this.specialRequest,
    this.isAddingParticipant = false,
  });

  @override
  List<Object?> get props => [
        booking,
        participants,
        isAddingParticipant,
        name,
        phone,
        consumerProfile,
        area,
        tableNumber,
        occasion,
        numberOfGuests,
        specialRequest,
      ];

  ReservationEditReady copyWith({
    Booking? booking,
    List<String>? participants,
    bool? isAddingParticipant,
    String? name,
    String? phone,
    String? consumerProfile,
    String? area,
    String? tableNumber,
    String? occasion,
    String? numberOfGuests,
    String? specialRequest,
  }) {
    return ReservationEditReady(
      booking: booking ?? this.booking,
      participants: participants ?? this.participants,
      isAddingParticipant: isAddingParticipant ?? this.isAddingParticipant,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      consumerProfile: consumerProfile ?? this.consumerProfile,
      area: area ?? this.area,
      tableNumber: tableNumber ?? this.tableNumber,
      occasion: occasion ?? this.occasion,
      numberOfGuests: numberOfGuests ?? this.numberOfGuests,
      specialRequest: specialRequest ?? this.specialRequest,
    );
  }
}

