part of 'sport_reservation_bloc.dart';

sealed class SportReservationEvent extends Equatable {
  const SportReservationEvent();

  @override
  List<Object?> get props => [];
}

class LoadSportReservations extends SportReservationEvent {
  const LoadSportReservations();
}

class FilterSportReservation extends SportReservationEvent {
  final List<String> status;

  const FilterSportReservation({required this.status});

  @override
  List<Object?> get props => [status];
}

class FilterSportByDate extends SportReservationEvent {
  final DateFilterType filterType;
  final DateTimeRange? customDateRange;

  const FilterSportByDate({
    required this.filterType,
    this.customDateRange,
  });

  @override
  List<Object?> get props => [filterType, customDateRange];
}

class ApplySportCombinedFilters extends SportReservationEvent {
  final List<String> status;
  final DateFilterType dateFilterType;
  final DateTimeRange? customDateRange;

  const ApplySportCombinedFilters({
    required this.status,
    required this.dateFilterType,
    this.customDateRange,
  });

  @override
  List<Object?> get props => [status, dateFilterType, customDateRange];
}

class ResetSportFilters extends SportReservationEvent {
  const ResetSportFilters();
}

class ToggleSportQuickStats extends SportReservationEvent {
  final bool showQuickStats;

  const ToggleSportQuickStats({required this.showQuickStats});

  @override
  List<Object?> get props => [showQuickStats];
}

class UpdateSportBooking extends SportReservationEvent {
  final BookingSport? previousBooking;
  final BookingSport updatedBooking;

  const UpdateSportBooking({
    required this.previousBooking,
    required this.updatedBooking,
  });

  @override
  List<Object?> get props => [previousBooking, updatedBooking];
}

class ToggleSportDateExpansion extends SportReservationEvent {
  final DateTime date;
  final bool isExpanded;

  const ToggleSportDateExpansion({
    required this.date,
    required this.isExpanded,
  });

  @override
  List<Object?> get props => [date, isExpanded];
}

