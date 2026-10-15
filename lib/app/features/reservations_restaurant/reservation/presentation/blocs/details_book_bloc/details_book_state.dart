import 'package:equatable/equatable.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/booking_entity.dart';

class DetailsBookState extends Equatable {
  final bool shouldOpenEditDialog;
  final Booking? bookingToEdit;

  const DetailsBookState({
    this.shouldOpenEditDialog = false,
    this.bookingToEdit,
  });

  DetailsBookState copyWith({
    bool? shouldOpenEditDialog,
    Booking? bookingToEdit,
    bool clearBooking = false,
  }) {
    return DetailsBookState(
      shouldOpenEditDialog:
          shouldOpenEditDialog ?? this.shouldOpenEditDialog,
      bookingToEdit: clearBooking ? null : (bookingToEdit ?? this.bookingToEdit),
    );
  }

  @override
  List<Object?> get props => [shouldOpenEditDialog, bookingToEdit];
}

