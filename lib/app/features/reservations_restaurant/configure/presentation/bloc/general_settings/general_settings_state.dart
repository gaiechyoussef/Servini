import 'package:equatable/equatable.dart';

class GeneralSettingsState extends Equatable {
  final bool isReservationEnabled;
  final int minGuests;
  final int maxGuests;
  final String? selectedDateOption;
  final DateTime? localStartDate;
  final DateTime? localEndDate;

  const GeneralSettingsState({
    this.isReservationEnabled = false,
    this.minGuests = 2,
    this.maxGuests = 30,
    this.selectedDateOption,
    this.localStartDate,
    this.localEndDate,
  });

  bool get shouldShowCalendar => selectedDateOption == 'custom';
  bool get isAllDatesSelected => selectedDateOption == 'all';

  GeneralSettingsState copyWith({
    bool? isReservationEnabled,
    int? minGuests,
    int? maxGuests,
    Object? selectedDateOption = _unset,
    Object? localStartDate = _unset,
    Object? localEndDate = _unset,
  }) {
    return GeneralSettingsState(
      isReservationEnabled: isReservationEnabled ?? this.isReservationEnabled,
      minGuests: minGuests ?? this.minGuests,
      maxGuests: maxGuests ?? this.maxGuests,
      selectedDateOption: identical(selectedDateOption, _unset)
          ? this.selectedDateOption
          : selectedDateOption as String?,
      localStartDate: identical(localStartDate, _unset)
          ? this.localStartDate
          : localStartDate as DateTime?,
      localEndDate: identical(localEndDate, _unset)
          ? this.localEndDate
          : localEndDate as DateTime?,
    );
  }

  @override
  List<Object?> get props => [
        isReservationEnabled,
        minGuests,
        maxGuests,
        selectedDateOption,
        localStartDate,
        localEndDate,
      ];
}

const _unset = Object();

