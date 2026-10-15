import 'package:flutter_bloc/flutter_bloc.dart';

import 'beauty_general_settings_event.dart';
import 'beauty_general_settings_state.dart';

class BeautyGeneralSettingsBloc
    extends Bloc<BeautyGeneralSettingsEvent, BeautyGeneralSettingsState> {
  BeautyGeneralSettingsBloc() : super(const BeautyGeneralSettingsState()) {
    on<BeautyToggleReservationEvent>(_onToggleReservation);
    on<BeautyToggleGroupReservationsEvent>(_onToggleGroupReservations);
    on<BeautySetModificationLimitEvent>(_onSetModificationLimit);
    on<BeautySetCancellationLimitEvent>(_onSetCancellationLimit);
    on<BeautyCancellationPolicyChanged>(_onCancellationPolicyChanged);
    on<BeautyToggleDepositRequiredEvent>(_onToggleDepositRequired);
    on<BeautySetDepositPercentageEvent>(_onSetDepositPercentage);
    on<BeautyToggleAutoRefundEvent>(_onToggleAutoRefund);
    on<BeautyGeneralSettingsResetEvent>(_onReset);
  }

  void _onToggleReservation(
    BeautyToggleReservationEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(isReservationEnabled: event.isEnabled));
  }

  void _onToggleGroupReservations(
    BeautyToggleGroupReservationsEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(groupReservationsEnabled: event.isEnabled));
  }

  void _onSetModificationLimit(
    BeautySetModificationLimitEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(modificationLimitMinutes: event.minutes));
  }

  void _onSetCancellationLimit(
    BeautySetCancellationLimitEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(cancellationLimitMinutes: event.minutes));
  }

  void _onCancellationPolicyChanged(
    BeautyCancellationPolicyChanged event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(cancellationPolicyMessage: event.message));
  }

  void _onToggleDepositRequired(
    BeautyToggleDepositRequiredEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(depositRequired: event.isRequired));
  }

  void _onSetDepositPercentage(
    BeautySetDepositPercentageEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(depositPercentage: event.percentage));
  }

  void _onToggleAutoRefund(
    BeautyToggleAutoRefundEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(state.copyWith(autoRefundEnabled: event.isEnabled));
  }

  void _onReset(
    BeautyGeneralSettingsResetEvent event,
    Emitter<BeautyGeneralSettingsState> emit,
  ) {
    emit(const BeautyGeneralSettingsState());
  }
}


