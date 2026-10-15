part of 'details_book_bloc.dart';

sealed class DetailsBookEvent extends Equatable {
  const DetailsBookEvent();

  @override
  List<Object?> get props => [];
}

class RequestDetailsEdit extends DetailsBookEvent {
  final BookingEst booking;

  const RequestDetailsEdit({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class ResetDetailsBookSignals extends DetailsBookEvent {
  const ResetDetailsBookSignals();
}

