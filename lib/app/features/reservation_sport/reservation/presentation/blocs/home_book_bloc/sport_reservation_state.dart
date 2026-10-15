part of 'sport_reservation_bloc.dart';

sealed class SportReservationState extends Equatable {
  const SportReservationState();

  @override
  List<Object?> get props => [];
}

class SportReservationInitial extends SportReservationState {}

class SportReservationLoaded extends SportReservationState {
  final List<BookingSport> allBookings;
  final List<BookingSport> filteredBookings;
  final List<String> selectedStatuses;
  final DateFilterType dateFilterType;
  final DateTimeRange? customDateRange;
  final bool? clearCustomDateRange;
  final bool showQuickStats;
  final Map<DateTime, bool> dateExpansionStates;

  const SportReservationLoaded({
    required this.allBookings,
    required this.filteredBookings,
    required this.selectedStatuses,
    required this.dateFilterType,
    this.customDateRange,
    this.clearCustomDateRange,
    required this.showQuickStats,
    required this.dateExpansionStates,
  });

  SportReservationLoaded copyWith({
    List<BookingSport>? allBookings,
    List<BookingSport>? filteredBookings,
    List<String>? selectedStatuses,
    DateFilterType? dateFilterType,
    DateTimeRange? customDateRange,
    bool? clearCustomDateRange,
    bool? showQuickStats,
    Map<DateTime, bool>? dateExpansionStates,
  }) {
    return SportReservationLoaded(
      allBookings: allBookings ?? this.allBookings,
      filteredBookings: filteredBookings ?? this.filteredBookings,
      selectedStatuses: selectedStatuses ?? this.selectedStatuses,
      dateFilterType: dateFilterType ?? this.dateFilterType,
      customDateRange: clearCustomDateRange == true
          ? null
          : customDateRange ?? this.customDateRange,
      clearCustomDateRange: clearCustomDateRange ?? this.clearCustomDateRange,
      showQuickStats: showQuickStats ?? this.showQuickStats,
      dateExpansionStates: dateExpansionStates ?? this.dateExpansionStates,
    );
  }

  @override
  List<Object?> get props => [
        allBookings,
        filteredBookings,
        selectedStatuses,
        dateFilterType,
        customDateRange,
        clearCustomDateRange,
        showQuickStats,
        dateExpansionStates,
      ];
}

