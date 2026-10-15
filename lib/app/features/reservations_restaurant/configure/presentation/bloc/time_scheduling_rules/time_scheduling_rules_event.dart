abstract class TimeSchedulingRulesEvent {}

class SetMaxDailyReservationsEvent extends TimeSchedulingRulesEvent {
  final int maxReservations;

  SetMaxDailyReservationsEvent({required this.maxReservations});
}

class ToggleConsumerRequestHandlingEvent extends TimeSchedulingRulesEvent {
  final bool isEnabled;

  ToggleConsumerRequestHandlingEvent({required this.isEnabled});
}

class AddConsumerProfileEvent extends TimeSchedulingRulesEvent {}

class RemoveConsumerProfileEvent extends TimeSchedulingRulesEvent {
  final String entryId;

  RemoveConsumerProfileEvent({required this.entryId});
}

class UpdateConsumerProfileEvent extends TimeSchedulingRulesEvent {
  final String entryId;
  final String value;

  UpdateConsumerProfileEvent({
    required this.entryId,
    required this.value,
  });
}

class AddReservationAreaEvent extends TimeSchedulingRulesEvent {}

class RemoveReservationAreaEvent extends TimeSchedulingRulesEvent {
  final String entryId;

  RemoveReservationAreaEvent({required this.entryId});
}

class UpdateReservationAreaEvent extends TimeSchedulingRulesEvent {
  final String entryId;
  final String value;

  UpdateReservationAreaEvent({
    required this.entryId,
    required this.value,
  });
}

