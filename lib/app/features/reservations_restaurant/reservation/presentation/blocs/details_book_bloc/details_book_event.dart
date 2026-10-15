import 'package:equatable/equatable.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/booking_entity.dart';

sealed class DetailsBookEvent extends Equatable {
  const DetailsBookEvent();

  @override
  List<Object?> get props => [];
}

class RequestEditBooking extends DetailsBookEvent {
  final Booking booking;

  const RequestEditBooking(this.booking);

  @override
  List<Object?> get props => [booking];
}

class ClearEditRequest extends DetailsBookEvent {
  const ClearEditRequest();
}

