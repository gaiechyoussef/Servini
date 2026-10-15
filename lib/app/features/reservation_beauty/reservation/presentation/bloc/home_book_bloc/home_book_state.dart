part of 'home_book_bloc.dart';

sealed class HomeBookState extends Equatable {
  const HomeBookState();

  @override
  List<Object?> get props => [];
}

final class HomeBookInitial extends HomeBookState {}

final class HomeBookLoaded extends HomeBookState {
  final List<BookingEst> allBookings;
  final List<BookingEst> filteredBookings;
  final List<ReservationStatus> selectedStatuses;
  final DateFilterType dateFilterType;
  final DateTimeRange? customDateRange;
  final bool showQuickStats;
  final bool shouldShowServiceTypePopup;
  final bool shouldOpenAddService;
  final bool shouldOpenAddPack;
  final bool shouldShowDetailsDialog;
  final BookingEst? selectedBooking;

  const HomeBookLoaded({
    required this.allBookings,
    required this.filteredBookings,
    required this.selectedStatuses,
    this.dateFilterType = DateFilterType.allDates,
    this.customDateRange,
    this.showQuickStats = false,
    this.shouldShowServiceTypePopup = false,
    this.shouldOpenAddService = false,
    this.shouldOpenAddPack = false,
    this.shouldShowDetailsDialog = false,
    this.selectedBooking,
  });

  @override
  List<Object?> get props => [
        allBookings,
        filteredBookings,
        selectedStatuses,
        dateFilterType,
        customDateRange,
        showQuickStats,
        shouldShowServiceTypePopup,
        shouldOpenAddService,
        shouldOpenAddPack,
        shouldShowDetailsDialog,
        selectedBooking,
      ];

  HomeBookLoaded copyWith({
    List<BookingEst>? allBookings,
    List<BookingEst>? filteredBookings,
    List<ReservationStatus>? selectedStatuses,
    DateFilterType? dateFilterType,
    DateTimeRange? customDateRange,
    bool? showQuickStats,
    bool? shouldShowServiceTypePopup,
    bool? shouldOpenAddService,
    bool? shouldOpenAddPack,
    bool? shouldShowDetailsDialog,
    BookingEst? selectedBooking,
    bool clearCustomDateRange = false,
    bool clearSelectedBooking = false,
  }) {
    return HomeBookLoaded(
      allBookings: allBookings ?? this.allBookings,
      filteredBookings: filteredBookings ?? this.filteredBookings,
      selectedStatuses: selectedStatuses ?? this.selectedStatuses,
      dateFilterType: dateFilterType ?? this.dateFilterType,
      customDateRange:
          clearCustomDateRange ? null : (customDateRange ?? this.customDateRange),
      showQuickStats: showQuickStats ?? this.showQuickStats,
      shouldShowServiceTypePopup:
          shouldShowServiceTypePopup ?? this.shouldShowServiceTypePopup,
      shouldOpenAddService: shouldOpenAddService ?? this.shouldOpenAddService,
      shouldOpenAddPack: shouldOpenAddPack ?? this.shouldOpenAddPack,
      shouldShowDetailsDialog:
          shouldShowDetailsDialog ?? this.shouldShowDetailsDialog,
      selectedBooking:
          clearSelectedBooking ? null : (selectedBooking ?? this.selectedBooking),
    );
  }
}

