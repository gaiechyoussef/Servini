import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/booking_data.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/domain/entities/booking_entity.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/date_filter_section.dart';

part 'reservation_list_event.dart';
part 'reservation_list_state.dart';

class ReservationListBloc
    extends Bloc<ReservationListEvent, ReservationListState> {
  ReservationListBloc() : super(ReservationListInitial()) {
    on<LoadReservations>(_onLoadReservations);
    on<FilterReservation>(_onFilterReservation);
    on<FilterByDate>(_onFilterByDate);
    on<ApplyCombinedFilters>(_onApplyCombinedFilters);
    on<ResetAllFilters>(_onResetAllFilters);
    on<ToggleQuickStats>(_onToggleQuickStats);
    on<UpdateBooking>(_onUpdateBooking);
    on<ToggleDateExpansion>(_onToggleDateExpansion);
  }

  final List<Booking> bookingsList = getBookings();

  void _onLoadReservations(
      LoadReservations event, Emitter<ReservationListState> emit) {
    emit(ReservationListLoaded(
      allBookings: bookingsList,
      filteredBookings: bookingsList,
      selectedStatuses: const [],
      dateFilterType: DateFilterType.allDates,
      showQuickStats: false,
      dateExpansionStates: _buildDateExpansionStates(bookingsList, null),
    ));
  }

  void _onFilterReservation(
      FilterReservation event, Emitter<ReservationListState> emit) {
    final currentState = state;

    if (currentState is ReservationListLoaded) {
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: event.status,
        dateFilterType: currentState.dateFilterType,
        customDateRange: currentState.customDateRange,
      );

      emit(currentState.copyWith(
        filteredBookings: filteredBookings,
        selectedStatuses: event.status,
        dateExpansionStates: _buildDateExpansionStates(
            filteredBookings, currentState.dateExpansionStates),
      ));
    }
  }

  void _onFilterByDate(FilterByDate event, Emitter<ReservationListState> emit) {
    final currentState = state;

    if (currentState is ReservationListLoaded) {
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: currentState.selectedStatuses,
        dateFilterType: event.filterType,
        customDateRange: event.customDateRange,
      );

      emit(currentState.copyWith(
        filteredBookings: filteredBookings,
        dateFilterType: event.filterType,
        customDateRange: event.customDateRange,
        clearCustomDateRange: event.customDateRange == null &&
            event.filterType != DateFilterType.custom,
        dateExpansionStates: _buildDateExpansionStates(
            filteredBookings, currentState.dateExpansionStates),
      ));
    }
  }

  void _onApplyCombinedFilters(
      ApplyCombinedFilters event, Emitter<ReservationListState> emit) {
    final currentState = state;

    if (currentState is ReservationListLoaded) {
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: event.status,
        dateFilterType: event.dateFilterType,
        customDateRange: event.customDateRange,
      );

      emit(currentState.copyWith(
        filteredBookings: filteredBookings,
        selectedStatuses: event.status,
        dateFilterType: event.dateFilterType,
        customDateRange: event.customDateRange,
        dateExpansionStates: _buildDateExpansionStates(
            filteredBookings, currentState.dateExpansionStates),
      ));
    }
  }

  void _onResetAllFilters(
      ResetAllFilters event, Emitter<ReservationListState> emit) {
    emit(ReservationListLoaded(
      allBookings: bookingsList,
      filteredBookings: bookingsList,
      selectedStatuses: const [],
      dateFilterType: DateFilterType.allDates,
      showQuickStats: false,
      dateExpansionStates: _buildDateExpansionStates(bookingsList, null),
    ));
  }

  void _onToggleQuickStats(
      ToggleQuickStats event, Emitter<ReservationListState> emit) {
    final currentState = state;

    if (currentState is ReservationListLoaded) {
      emit(currentState.copyWith(
        showQuickStats: event.showQuickStats,
      ));
    }
  }

  void _onUpdateBooking(
      UpdateBooking event, Emitter<ReservationListState> emit) {
    final currentState = state;

    if (currentState is ReservationListLoaded) {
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

      emit(currentState.copyWith(
        allBookings: updatedAllBookings,
        filteredBookings: updatedFilteredBookings,
        dateExpansionStates: _buildDateExpansionStates(
          updatedFilteredBookings,
          currentState.dateExpansionStates,
        ),
      ));
    }
  }

  List<Booking> _applyFilters({
    required List<Booking> bookings,
    required List<String> statuses,
    required DateFilterType dateFilterType,
    DateTimeRange? customDateRange,
  }) {
    var filtered = bookings;

    if (statuses.isNotEmpty) {
      filtered = filtered.where((booking) {
        return statuses.contains(booking.status);
      }).toList();
    }

    final dateRange = _getDateRange(dateFilterType, customDateRange);
    if (dateRange != null) {
      filtered = filtered.where((booking) {
        return booking.date
                .isAfter(dateRange.start.subtract(const Duration(days: 1))) &&
            booking.date.isBefore(dateRange.end.add(const Duration(days: 1)));
      }).toList();
    }

    return filtered;
  }

  DateTimeRange? _getDateRange(
      DateFilterType filterType, DateTimeRange? customDateRange) {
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
              const Duration(days: 6, hours: 23, minutes: 59, seconds: 59)),
        );
      case DateFilterType.twoWeeks:
        final startDate = now.subtract(Duration(days: now.weekday - 1));
        return DateTimeRange(
          start: startDate,
          end: startDate.add(
              const Duration(days: 13, hours: 23, minutes: 59, seconds: 59)),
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
    List<Booking> bookings,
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
      ToggleDateExpansion event, Emitter<ReservationListState> emit) {
    final currentState = state;

    if (currentState is ReservationListLoaded) {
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
