part of 'details_book_bloc.dart';

class DetailsBookState extends Equatable {
  final bool shouldOpenEditDialog;
  final BookingSport? bookingToEdit;

  const DetailsBookState({
    this.shouldOpenEditDialog = false,
    this.bookingToEdit,
  });

  DetailsBookState copyWith({
    bool? shouldOpenEditDialog,
    BookingSport? bookingToEdit,
    bool clearBooking = false,
  }) {
    return DetailsBookState(
      shouldOpenEditDialog: shouldOpenEditDialog ?? this.shouldOpenEditDialog,
      bookingToEdit:
          clearBooking ? null : (bookingToEdit ?? this.bookingToEdit),
    );
  }

  @override
  List<Object?> get props => [shouldOpenEditDialog, bookingToEdit];
}
