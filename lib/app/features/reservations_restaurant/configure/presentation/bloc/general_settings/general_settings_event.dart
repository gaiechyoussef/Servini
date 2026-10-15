abstract class GeneralSettingsEvent {}

class ToggleReservationEvent extends GeneralSettingsEvent {
  final bool isEnabled;

  ToggleReservationEvent({required this.isEnabled});
}

class SetMinGuestsEvent extends GeneralSettingsEvent {
  final int minGuests;

  SetMinGuestsEvent({required this.minGuests});
}

class SetMaxGuestsEvent extends GeneralSettingsEvent {
  final int maxGuests;

  SetMaxGuestsEvent({required this.maxGuests});
}

class SelectDateOptionEvent extends GeneralSettingsEvent {
  final String option;

  SelectDateOptionEvent({required this.option});
}

class SelectCustomDateEvent extends GeneralSettingsEvent {}

class SetDateRangeEvent extends GeneralSettingsEvent {
  final DateTime? startDate;
  final DateTime? endDate;

  SetDateRangeEvent({required this.startDate, required this.endDate});
}

