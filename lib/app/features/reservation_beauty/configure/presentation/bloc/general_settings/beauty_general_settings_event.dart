abstract class BeautyGeneralSettingsEvent {}

class BeautyToggleReservationEvent extends BeautyGeneralSettingsEvent {
  final bool isEnabled;

  BeautyToggleReservationEvent({required this.isEnabled});
}

class BeautyToggleGroupReservationsEvent extends BeautyGeneralSettingsEvent {
  final bool isEnabled;

  BeautyToggleGroupReservationsEvent({required this.isEnabled});
}

class BeautySetModificationLimitEvent extends BeautyGeneralSettingsEvent {
  final int minutes;

  BeautySetModificationLimitEvent({required this.minutes});
}

class BeautySetCancellationLimitEvent extends BeautyGeneralSettingsEvent {
  final int minutes;

  BeautySetCancellationLimitEvent({required this.minutes});
}

class BeautyCancellationPolicyChanged extends BeautyGeneralSettingsEvent {
  final String message;

  BeautyCancellationPolicyChanged({required this.message});
}

class BeautyToggleDepositRequiredEvent extends BeautyGeneralSettingsEvent {
  final bool isRequired;

  BeautyToggleDepositRequiredEvent({required this.isRequired});
}

class BeautySetDepositPercentageEvent extends BeautyGeneralSettingsEvent {
  final int percentage;

  BeautySetDepositPercentageEvent({required this.percentage});
}

class BeautyToggleAutoRefundEvent extends BeautyGeneralSettingsEvent {
  final bool isEnabled;

  BeautyToggleAutoRefundEvent({required this.isEnabled});
}

class BeautyGeneralSettingsResetEvent extends BeautyGeneralSettingsEvent {}


