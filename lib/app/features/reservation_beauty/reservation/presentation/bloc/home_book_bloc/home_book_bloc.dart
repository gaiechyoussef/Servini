import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
part 'home_book_event.dart';
part 'home_book_state.dart';

class HomeBookBloc extends Bloc<HomeBookEvent, HomeBookState> {
  HomeBookBloc() : super(HomeBookInitial()) {
    on<LoadHomeReservations>(_onLoadReservations);
    on<ToggleHomeStatusFilter>(_onToggleStatusFilter);
    on<FilterHomeReservationsByDate>(_onFilterByDate);
    on<ApplyHomeReservationFilters>(_onApplyFilters);
    on<ResetHomeReservationFilters>(_onResetFilters);
    on<ToggleHomeQuickStats>(_onToggleQuickStats);
    on<OpenHomeServiceTypeDialog>(_onOpenServiceTypeDialog);
    on<OpenHomeAddService>(_onOpenAddService);
    on<OpenHomeAddPack>(_onOpenAddPack);
    on<OpenHomeReservationDetails>(_onOpenDetails);
    on<UpdateHomeReservationBooking>(_onUpdateBooking);
  }

  final List<BookingEst> bookingsList = getBookingsEst();

  void _onLoadReservations(
    LoadHomeReservations event,
    Emitter<HomeBookState> emit,
  ) {
    emit(
      HomeBookLoaded(
        allBookings: bookingsList,
        filteredBookings: bookingsList,
        selectedStatuses: const [],
        dateFilterType: DateFilterType.allDates,
        showQuickStats: false,
        shouldShowServiceTypePopup: false,
        shouldShowDetailsDialog: false,
        shouldOpenAddService: false,
        shouldOpenAddPack: false,
        selectedBooking: null,
      ),
    );
  }

  void _onToggleStatusFilter(
    ToggleHomeStatusFilter event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      final updatedStatuses =
          List<ReservationStatus>.from(currentState.selectedStatuses);

      if (updatedStatuses.contains(event.status)) {
        updatedStatuses.remove(event.status);
      } else {
        updatedStatuses.add(event.status);
      }

      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: updatedStatuses,
        dateFilterType: currentState.dateFilterType,
        customDateRange: currentState.customDateRange,
      );

      emit(
        currentState.copyWith(
          filteredBookings: filteredBookings,
          selectedStatuses: updatedStatuses,
        ),
      );
    }
  }

  void _onFilterByDate(
    FilterHomeReservationsByDate event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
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
        ),
      );
    }
  }

  void _onApplyFilters(
    ApplyHomeReservationFilters event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      final updatedStatuses = List<ReservationStatus>.from(event.statuses);
      final filteredBookings = _applyFilters(
        bookings: bookingsList,
        statuses: updatedStatuses,
        dateFilterType: event.dateFilterType,
        customDateRange: event.customDateRange,
      );

      emit(
        currentState.copyWith(
          filteredBookings: filteredBookings,
          selectedStatuses: updatedStatuses,
          dateFilterType: event.dateFilterType,
          customDateRange: event.customDateRange,
          clearCustomDateRange: event.customDateRange == null &&
              event.dateFilterType != DateFilterType.custom,
        ),
      );
    }
  }

  void _onResetFilters(
    ResetHomeReservationFilters event,
    Emitter<HomeBookState> emit,
  ) {
    emit(
      HomeBookLoaded(
        allBookings: bookingsList,
        filteredBookings: bookingsList,
        selectedStatuses: const [],
        dateFilterType: DateFilterType.allDates,
        showQuickStats: false,
        shouldShowServiceTypePopup: false,
        shouldShowDetailsDialog: false,
        shouldOpenAddService: false,
        shouldOpenAddPack: false,
        selectedBooking: null,
      ),
    );
  }

  void _onToggleQuickStats(
    ToggleHomeQuickStats event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      emit(currentState.copyWith(showQuickStats: event.showQuickStats));
    }
  }

  void _onOpenDetails(
    OpenHomeReservationDetails event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      emit(
        currentState.copyWith(
          shouldShowDetailsDialog: true,
          selectedBooking: event.booking,
        ),
      );
      emit(currentState.copyWith(shouldShowDetailsDialog: false));
    }
  }

  void _onOpenServiceTypeDialog(
    OpenHomeServiceTypeDialog event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      emit(currentState.copyWith(shouldShowServiceTypePopup: true));
      emit(currentState.copyWith(shouldShowServiceTypePopup: false));
    }
  }

  void _onOpenAddService(
    OpenHomeAddService event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      emit(currentState.copyWith(shouldOpenAddService: true));
      emit(currentState.copyWith(shouldOpenAddService: false));
    }
  }

  void _onOpenAddPack(
    OpenHomeAddPack event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      emit(currentState.copyWith(shouldOpenAddPack: true));
      emit(currentState.copyWith(shouldOpenAddPack: false));
    }
  }

  void _onUpdateBooking(
    UpdateHomeReservationBooking event,
    Emitter<HomeBookState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeBookLoaded) {
      final updatedAllBookings = currentState.allBookings
          .map(
            (booking) => identical(booking, event.previousBooking)
                ? event.updatedBooking
                : booking,
          )
          .toList();

      final updatedFilteredBookings = currentState.filteredBookings
          .map(
            (booking) => identical(booking, event.previousBooking)
                ? event.updatedBooking
                : booking,
          )
          .toList();

      final selectedIndex = bookingsList.indexWhere(
        (booking) => identical(booking, event.previousBooking),
      );

      if (selectedIndex != -1) {
        bookingsList[selectedIndex] = event.updatedBooking;
      }

      emit(
        currentState.copyWith(
          allBookings: updatedAllBookings,
          filteredBookings: updatedFilteredBookings,
          selectedBooking: event.updatedBooking,
        ),
      );
    }
  }

  List<BookingEst> _applyFilters({
    required List<BookingEst> bookings,
    required List<ReservationStatus> statuses,
    required DateFilterType dateFilterType,
    DateTimeRange? customDateRange,
  }) {
    var filtered = bookings;

    if (statuses.isNotEmpty) {
      final statusTexts =
          statuses.map((status) => status.getStatusText()).toList();

      filtered = filtered
          .where((booking) => statusTexts.contains(booking.status))
          .toList();
    }

    final dateRange = _getDateRange(dateFilterType, customDateRange);
    if (dateRange != null) {
      filtered = filtered
          .where(
            (booking) =>
                booking.date.isAfter(
                    dateRange.start.subtract(const Duration(days: 1))) &&
                booking.date
                    .isBefore(dateRange.end.add(const Duration(days: 1))),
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
}
