part of 'details_book_bloc.dart';

class DetailsBookState extends Equatable {
  final bool shouldOpenEditDialog;
  final BookingEst? selectedBooking;

  const DetailsBookState({
    this.shouldOpenEditDialog = false,
    this.selectedBooking,
  });

  DetailsBookState copyWith({
    bool? shouldOpenEditDialog,
    BookingEst? selectedBooking,
    bool clearSelectedBooking = false,
  }) {
    return DetailsBookState(
      shouldOpenEditDialog:
          shouldOpenEditDialog ?? this.shouldOpenEditDialog,
      selectedBooking:
          clearSelectedBooking ? null : (selectedBooking ?? this.selectedBooking),
    );
  }

  @override
  List<Object?> get props => [shouldOpenEditDialog, selectedBooking];
}

