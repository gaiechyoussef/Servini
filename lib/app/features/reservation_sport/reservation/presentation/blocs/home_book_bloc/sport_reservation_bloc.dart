import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

part 'sport_reservation_event.dart';
part 'sport_reservation_state.dart';

class SportReservationListBloc
    extends Bloc<SportReservationEvent, SportReservationState> {
  SportReservationListBloc() : super(SportReservationInitial()) {
    on<LoadSportReservations>(_onLoadReservations);
    on<FilterSportReservation>(_onFilterReservation);
    on<FilterSportByDate>(_onFilterByDate);
    on<ApplySportCombinedFilters>(_onApplyCombinedFilters);
    on<ResetSportFilters>(_onResetAllFilters);
    on<ToggleSportQuickStats>(_onToggleQuickStats);
    on<UpdateSportBooking>(_onUpdateBooking);
    on<ToggleSportDateExpansion>(_onToggleDateExpansion);
  }

  final List<BookingSport> bookingsList = getSportBookings();

  void _onLoadReservations(
    LoadSportReservations event,
    Emitter<SportReservationState> emit,
  ) {
    emit(
      SportReservationLoaded(
        allBookings: bookingsList,
        filteredBookings: bookingsList,
        selectedStatuses: const [],
        dateFilterType: DateFilterType.allDates,
        showQuickStats: false,
        dateExpansionStates: _buildDateExpansionStates(bookingsList, null),
      ),
    );
  }

  void _onFilterReservation(
    FilterSportReservation event,
    Emitter<SportReservationState> emit,
  ) {
    final currentState = state;

    if (currentState is SportReservationLoaded) {
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: event.status,
        dateFilterType: currentState.dateFilterType,
        customDateRange: currentState.customDateRange,
      );

      emit(
        currentState.copyWith(
          filteredBookings: filteredBookings,
          selectedStatuses: event.status,
          dateExpansionStates:
              _buildDateExpansionStates(filteredBookings, currentState.dateExpansionStates),
        ),
      );
    }
  }

  void _onFilterByDate(
    FilterSportByDate event,
    Emitter<SportReservationState> emit,
  ) {
    final currentState = state;

    if (currentState is SportReservationLoaded) {
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: currentState.selectedStatuses,
        dateFilterType: event.filterType,
        customDateRange: event.customDateRange,
      );

      emit(
        currentState.copyWith(
          filteredBookings: filteredBookings,
          dateFilterType: event.filterType,
          customDateRange: event.customDateRange,
          clearCustomDateRange: event.customDateRange == null &&
              event.filterType != DateFilterType.custom,
          dateExpansionStates:
              _buildDateExpansionStates(filteredBookings, currentState.dateExpansionStates),
        ),
      );
    }
  }

  void _onApplyCombinedFilters(
    ApplySportCombinedFilters event,
    Emitter<SportReservationState> emit,
  ) {
    final currentState = state;

    if (currentState is SportReservationLoaded) {
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: event.status,
        dateFilterType: event.dateFilterType,
        customDateRange: event.customDateRange,
      );

      emit(
        currentState.copyWith(
          filteredBookings: filteredBookings,
          selectedStatuses: event.status,
          dateFilterType: event.dateFilterType,
          customDateRange: event.customDateRange,
          dateExpansionStates:
              _buildDateExpansionStates(filteredBookings, currentState.dateExpansionStates),
        ),
      );
    }
  }

  void _onResetAllFilters(
    ResetSportFilters event,
    Emitter<SportReservationState> emit,
  ) {
    emit(
      SportReservationLoaded(
        allBookings: bookingsList,
        filteredBookings: bookingsList,
        selectedStatuses: const [],
        dateFilterType: DateFilterType.allDates,
        showQuickStats: false,
        dateExpansionStates: _buildDateExpansionStates(bookingsList, null),
      ),
    );
  }

  void _onToggleQuickStats(
    ToggleSportQuickStats event,
    Emitter<SportReservationState> emit,
  ) {
    final currentState = state;

    if (currentState is SportReservationLoaded) {
      emit(currentState.copyWith(showQuickStats: event.showQuickStats));
    }
  }

  void _onUpdateBooking(
    UpdateSportBooking event,
    Emitter<SportReservationState> emit,
  ) {
    final currentState = state;

    if (currentState is SportReservationLoaded) {
      final previousBooking = event.previousBooking;
      if (previousBooking == null) return;

      final updatedAllBookings = currentState.allBookings
          .map(
            (booking) => identical(booking, previousBooking)
                ? event.updatedBooking
                : booking,
          )
          .toList();

      final updatedFilteredBookings = currentState.filteredBookings
          .map(
            (booking) => identical(booking, previousBooking)
                ? event.updatedBooking
                : booking,
          )
          .toList();

      final selectedIndex = bookingsList.indexWhere(
        (booking) => identical(booking, previousBooking),
      );

      if (selectedIndex != -1) {
        bookingsList[selectedIndex] = event.updatedBooking;
      }

      emit(
        currentState.copyWith(
          allBookings: updatedAllBookings,
          filteredBookings: updatedFilteredBookings,
          dateExpansionStates: _buildDateExpansionStates(
            updatedFilteredBookings,
            currentState.dateExpansionStates,
          ),
        ),
      );
    }
  }

  List<BookingSport> _applyFilters({
    required List<BookingSport> bookings,
    required List<String> statuses,
    required DateFilterType dateFilterType,
    DateTimeRange? customDateRange,
  }) {
    var filtered = bookings;

    if (statuses.isNotEmpty) {
      filtered = filtered
          .where(
            (booking) => statuses.contains(booking.status),
          )
          .toList();
    }

    final dateRange = _getDateRange(dateFilterType, customDateRange);
    if (dateRange != null) {
      filtered = filtered
          .where(
            (booking) =>
                booking.date
                    .isAfter(dateRange.start.subtract(const Duration(days: 1))) &&
                booking.date.isBefore(dateRange.end.add(const Duration(days: 1))),
          )
          .toList();
    }

    return filtered;
  }

  DateTimeRange? _getDateRange(
    DateFilterType filterType,
    DateTimeRange? customDateRange,
  ) {
    if (customDateRange != null) {
      return customDateRange;
    }

    final now = DateTime.now();

    switch (filterType) {
      case DateFilterType.day:
        return DateTimeRange(
          start: DateTime(now.year, now.month, now.day),
          end: DateTime(now.year, now.month, now.day, 23, 59, 59),
        );
      case DateFilterType.week:
        final startDate = now.subtract(Duration(days: now.weekday - 1));
        return DateTimeRange(
          start: startDate,
          end: startDate.add(
            const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
          ),
        );
      case DateFilterType.twoWeeks:
        final startDate = now.subtract(Duration(days: now.weekday - 1));
        return DateTimeRange(
          start: startDate,
          end: startDate.add(
            const Duration(days: 13, hours: 23, minutes: 59, seconds: 59),
          ),
        );
      case DateFilterType.month:
        return DateTimeRange(
          start: DateTime(now.year, now.month, 1),
          end: DateTime(now.year, now.month + 1, 0, 23, 59, 59),
        );
      default:
        return null;
    }
  }

  Map<DateTime, bool> _buildDateExpansionStates(
    List<BookingSport> bookings,
    Map<DateTime, bool>? previousStates,
  ) {
    final Map<DateTime, bool> states = {};

    for (final booking in bookings) {
      final date = DateTime(
        booking.date.year,
        booking.date.month,
        booking.date.day,
      );

      states[date] = previousStates?[date] ?? true;
    }

    return states;
  }

  void _onToggleDateExpansion(
    ToggleSportDateExpansion event,
    Emitter<SportReservationState> emit,
  ) {
    final currentState = state;

    if (currentState is SportReservationLoaded) {
      final normalizedDate = DateTime(
        event.date.year,
        event.date.month,
        event.date.day,
      );

      final updatedStates =
          Map<DateTime, bool>.from(currentState.dateExpansionStates);
      updatedStates[normalizedDate] = event.isExpanded;

      emit(currentState.copyWith(dateExpansionStates: updatedStates));
    }
  }
}

