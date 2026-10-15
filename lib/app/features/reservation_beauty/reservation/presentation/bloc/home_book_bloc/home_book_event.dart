part of 'home_book_bloc.dart';

sealed class HomeBookEvent extends Equatable {
  const HomeBookEvent();

  @override
  List<Object?> get props => [];
}

class LoadHomeReservations extends HomeBookEvent {
  const LoadHomeReservations();
}

class ToggleHomeStatusFilter extends HomeBookEvent {
  final ReservationStatus status;

  const ToggleHomeStatusFilter({required this.status});

  @override
  List<Object?> get props => [status];
}

class FilterHomeReservationsByDate extends HomeBookEvent {
  final DateFilterType filterType;
  final DateTimeRange? customDateRange;

  const FilterHomeReservationsByDate({
    required this.filterType,
    this.customDateRange,
  });

  @override
  List<Object?> get props => [filterType, customDateRange];
}

class ApplyHomeReservationFilters extends HomeBookEvent {
  final List<ReservationStatus> statuses;
  final DateFilterType dateFilterType;
  final DateTimeRange? customDateRange;

  const ApplyHomeReservationFilters({
    required this.statuses,
    required this.dateFilterType,
    this.customDateRange,
  });

  @override
  List<Object?> get props => [statuses, dateFilterType, customDateRange];
}

class ResetHomeReservationFilters extends HomeBookEvent {
  const ResetHomeReservationFilters();
}

class ToggleHomeQuickStats extends HomeBookEvent {
  final bool showQuickStats;

  const ToggleHomeQuickStats({required this.showQuickStats});

  @override
  List<Object?> get props => [showQuickStats];
}

class OpenHomeReservationDetails extends HomeBookEvent {
  final BookingEst booking;

  const OpenHomeReservationDetails({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class OpenHomeServiceTypeDialog extends HomeBookEvent {
  const OpenHomeServiceTypeDialog();
}

class OpenHomeAddService extends HomeBookEvent {
  const OpenHomeAddService();
}

class OpenHomeAddPack extends HomeBookEvent {
  const OpenHomeAddPack();
}

class UpdateHomeReservationBooking extends HomeBookEvent {
  final BookingEst previousBooking;
  final BookingEst updatedBooking;

  const UpdateHomeReservationBooking({
    required this.previousBooking,
    required this.updatedBooking,
  });

  @override
  List<Object?> get props => [previousBooking, updatedBooking];
}
