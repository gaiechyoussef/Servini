abstract class SportRulesSlotsEvent {}

class SportSessionDurationChanged extends SportRulesSlotsEvent {
  final int minutes;

  SportSessionDurationChanged({required this.minutes});
}

class SportMinAdvanceChanged extends SportRulesSlotsEvent {
  final int minutes;

  SportMinAdvanceChanged({required this.minutes});
}

class SportSharedReservationToggled extends SportRulesSlotsEvent {
  final bool isEnabled;

  SportSharedReservationToggled({required this.isEnabled});
}

class SportConsecutiveSlotsToggled extends SportRulesSlotsEvent {
  final bool isEnabled;

  SportConsecutiveSlotsToggled({required this.isEnabled});
}

class SportMaxParticipantsIncremented extends SportRulesSlotsEvent {}

class SportMaxParticipantsChanged extends SportRulesSlotsEvent {
  final int maxParticipants;

  SportMaxParticipantsChanged({required this.maxParticipants});
}
