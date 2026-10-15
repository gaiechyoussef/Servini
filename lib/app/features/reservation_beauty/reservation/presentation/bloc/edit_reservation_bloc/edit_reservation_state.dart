part of 'edit_reservation_bloc.dart';

class EditReservationState extends Equatable {
  final bool saveSuccess;
  final BookingEst? updatedBooking;

  const EditReservationState({
    this.saveSuccess = false,
    this.updatedBooking,
  });

  EditReservationState copyWith({
    bool? saveSuccess,
    BookingEst? updatedBooking,
    bool clearUpdatedBooking = false,
  }) {
    return EditReservationState(
      saveSuccess: saveSuccess ?? this.saveSuccess,
      updatedBooking:
          clearUpdatedBooking ? null : (updatedBooking ?? this.updatedBooking),
    );
  }

  @override
  List<Object?> get props => [saveSuccess, updatedBooking];
}

