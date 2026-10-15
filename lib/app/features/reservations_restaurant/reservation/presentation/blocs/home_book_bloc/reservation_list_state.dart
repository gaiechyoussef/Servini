part of 'reservation_list_bloc.dart';

sealed class ReservationListState extends Equatable {
  const ReservationListState();

  @override
  List<Object?> get props => [];
}

final class ReservationListInitial extends ReservationListState {}

final class ReservationListLoaded extends ReservationListState {
  final List<Booking> allBookings;
  final List<Booking> filteredBookings;
  final List<String> selectedStatuses;
  final DateFilterType dateFilterType;
  final DateTimeRange? customDateRange;
  final bool showQuickStats;
  final Map<DateTime, bool> dateExpansionStates;

  const ReservationListLoaded({
    required this.allBookings,
    required this.filteredBookings,
    required this.selectedStatuses,
    this.dateFilterType = DateFilterType.allDates,
    this.customDateRange,
    this.showQuickStats = false,
    this.dateExpansionStates = const {},
  });

  @override
  List<Object?> get props => [
        allBookings,
        filteredBookings,
        selectedStatuses,
        dateFilterType,
        customDateRange,
        showQuickStats,
        dateExpansionStates,
      ];

  ReservationListLoaded copyWith({
    List<Booking>? allBookings,
    List<Booking>? filteredBookings,
    List<String>? selectedStatuses,
    DateFilterType? dateFilterType,
    DateTimeRange? customDateRange,
    bool? showQuickStats,
    Map<DateTime, bool>? dateExpansionStates,
    bool clearCustomDateRange = false,
  }) {
    return ReservationListLoaded(
      allBookings: allBookings ?? this.allBookings,
      filteredBookings: filteredBookings ?? this.filteredBookings,
      selectedStatuses: selectedStatuses ?? this.selectedStatuses,
      dateFilterType: dateFilterType ?? this.dateFilterType,
      customDateRange: clearCustomDateRange
          ? null
          : (customDateRange ?? this.customDateRange),
      showQuickStats: showQuickStats ?? this.showQuickStats,
      dateExpansionStates: dateExpansionStates ?? this.dateExpansionStates,
    );
  }
}
