import 'package:equatable/equatable.dart';

class SportRulesSlotsState extends Equatable {
  final int sessionDurationMinutes;
  final int minAdvanceMinutes;
  final bool sharedReservationEnabled;
  final bool consecutiveSlotsEnabled;
  final int maxParticipants;

  const SportRulesSlotsState({
    this.sessionDurationMinutes = 90,
    this.minAdvanceMinutes = 15,
    this.sharedReservationEnabled = true,
    this.consecutiveSlotsEnabled = true,
    this.maxParticipants = 0,
  });

  SportRulesSlotsState copyWith({
    int? sessionDurationMinutes,
    int? minAdvanceMinutes,
    bool? sharedReservationEnabled,
    bool? consecutiveSlotsEnabled,
    int? maxParticipants,
  }) {
    return SportRulesSlotsState(
      sessionDurationMinutes:
          sessionDurationMinutes ?? this.sessionDurationMinutes,
      minAdvanceMinutes: minAdvanceMinutes ?? this.minAdvanceMinutes,
      sharedReservationEnabled:
          sharedReservationEnabled ?? this.sharedReservationEnabled,
      consecutiveSlotsEnabled:
          consecutiveSlotsEnabled ?? this.consecutiveSlotsEnabled,
      maxParticipants: maxParticipants ?? this.maxParticipants,
    );
  }

  @override
  List<Object?> get props => [
        sessionDurationMinutes,
        minAdvanceMinutes,
        sharedReservationEnabled,
        consecutiveSlotsEnabled,
        maxParticipants,
      ];
}


