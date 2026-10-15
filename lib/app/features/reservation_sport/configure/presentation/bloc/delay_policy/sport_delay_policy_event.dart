import 'sport_delay_policy_state.dart';

abstract class SportDelayPolicyEvent {}

class SportBufferChanged extends SportDelayPolicyEvent {
  final int minutes;

  SportBufferChanged({required this.minutes});
}

class SportDepositRequiredToggled extends SportDelayPolicyEvent {
  final bool isRequired;

  SportDepositRequiredToggled({required this.isRequired});
}

class SportDepositPercentageChanged extends SportDelayPolicyEvent {
  final int percentage;

  SportDepositPercentageChanged({required this.percentage});
}

class SportAutoRefundToggled extends SportDelayPolicyEvent {
  final bool isEnabled;

  SportAutoRefundToggled({required this.isEnabled});
}

class SportConfirmationModeChanged extends SportDelayPolicyEvent {
  final SportConfirmationMode mode;

  SportConfirmationModeChanged({required this.mode});
}

class SportAutoCancelDelayChanged extends SportDelayPolicyEvent {
  final String value;

  SportAutoCancelDelayChanged({required this.value});
}

class SportConfirmationMessageChanged extends SportDelayPolicyEvent {
  final String message;

  SportConfirmationMessageChanged({required this.message});
}


