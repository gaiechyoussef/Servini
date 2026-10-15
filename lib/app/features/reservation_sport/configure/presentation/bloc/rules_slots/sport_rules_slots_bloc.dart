import 'package:flutter_bloc/flutter_bloc.dart';

import 'sport_rules_slots_event.dart';
import 'sport_rules_slots_state.dart';

class SportRulesSlotsBloc
    extends Bloc<SportRulesSlotsEvent, SportRulesSlotsState> {
  SportRulesSlotsBloc() : super(const SportRulesSlotsState()) {
    on<SportSessionDurationChanged>(_onSessionDurationChanged);
    on<SportMinAdvanceChanged>(_onMinAdvanceChanged);
    on<SportSharedReservationToggled>(_onSharedReservationToggled);
    on<SportConsecutiveSlotsToggled>(_onConsecutiveSlotsToggled);
    on<SportMaxParticipantsIncremented>(_onMaxParticipantsIncremented);
    on<SportMaxParticipantsChanged>(_onMaxParticipantsChanged);
  }

  void _onSessionDurationChanged(
    SportSessionDurationChanged event,
    Emitter<SportRulesSlotsState> emit,
  ) {
    emit(state.copyWith(sessionDurationMinutes: event.minutes));
  }

  void _onMinAdvanceChanged(
    SportMinAdvanceChanged event,
    Emitter<SportRulesSlotsState> emit,
  ) {
    emit(state.copyWith(minAdvanceMinutes: event.minutes));
  }

  void _onSharedReservationToggled(
    SportSharedReservationToggled event,
    Emitter<SportRulesSlotsState> emit,
  ) {
    emit(state.copyWith(sharedReservationEnabled: event.isEnabled));
  }

  void _onConsecutiveSlotsToggled(
    SportConsecutiveSlotsToggled event,
    Emitter<SportRulesSlotsState> emit,
  ) {
    emit(state.copyWith(consecutiveSlotsEnabled: event.isEnabled));
  }

  void _onMaxParticipantsIncremented(
    SportMaxParticipantsIncremented event,
    Emitter<SportRulesSlotsState> emit,
  ) {
    emit(state.copyWith(maxParticipants: state.maxParticipants + 1));
  }

  void _onMaxParticipantsChanged(
    SportMaxParticipantsChanged event,
    Emitter<SportRulesSlotsState> emit,
  ) {
    emit(state.copyWith(maxParticipants: event.maxParticipants));
  }
}


