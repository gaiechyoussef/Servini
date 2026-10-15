part of 'reservation_list_bloc.dart';

sealed class ReservationListEvent extends Equatable {
  const ReservationListEvent();

  @override
  List<Object?> get props => [];
}

class LoadReservations extends ReservationListEvent {
  const LoadReservations();
}

class FilterReservation extends ReservationListEvent {
  final List<String> status;
  const FilterReservation({required this.status});

  @override
  List<Object> get props => [status];
}

class FilterByDate extends ReservationListEvent {
  final DateFilterType filterType;
  final DateTimeRange? customDateRange;

  const FilterByDate({
    required this.filterType,
    this.customDateRange,
  });

  @override
  List<Object?> get props => [filterType, customDateRange];
}

class ApplyCombinedFilters extends ReservationListEvent {
  final List<String> status;
  final DateFilterType dateFilterType;
  final DateTimeRange? customDateRange;

  const ApplyCombinedFilters({
    required this.status,
    required this.dateFilterType,
    this.customDateRange,
  });

  @override
  List<Object?> get props => [status, dateFilterType, customDateRange];
}

class ResetAllFilters extends ReservationListEvent {
  const ResetAllFilters();
}

class ToggleQuickStats extends ReservationListEvent {
  final bool showQuickStats;

  const ToggleQuickStats({required this.showQuickStats});

  @override
  List<Object?> get props => [showQuickStats];
}

class UpdateBooking extends ReservationListEvent {
  final Booking updatedBooking;
  final Booking? previousBooking;

  const UpdateBooking({
    required this.updatedBooking,
    this.previousBooking,
  });

  @override
  List<Object?> get props => [updatedBooking, previousBooking];
}

class ToggleDateExpansion extends ReservationListEvent {
  final DateTime date;
  final bool isExpanded;

  const ToggleDateExpansion({
    required this.date,
    required this.isExpanded,
  });

  @override
  List<Object?> get props => [date, isExpanded];
}
