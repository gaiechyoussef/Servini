part of 'details_book_bloc.dart';

sealed class DetailsBookEvent extends Equatable {
  const DetailsBookEvent();

  @override
  List<Object?> get props => [];
}

class RequestEditBooking extends DetailsBookEvent {
  final BookingSport booking;

  const RequestEditBooking(this.booking);

  @override
  List<Object?> get props => [booking];
}

class ClearEditRequest extends DetailsBookEvent {
  const ClearEditRequest();
}
