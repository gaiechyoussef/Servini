part of 'edit_reservation_bloc.dart';

sealed class EditReservationEvent extends Equatable {
  const EditReservationEvent();

  @override
  List<Object?> get props => [];
}

class SaveReservationChangesEvent extends EditReservationEvent {
  final BookingEst updatedBooking;

  const SaveReservationChangesEvent({required this.updatedBooking});

  @override
  List<Object?> get props => [updatedBooking];
}

class ResetEditReservationSignals extends EditReservationEvent {
  const ResetEditReservationSignals();
}

