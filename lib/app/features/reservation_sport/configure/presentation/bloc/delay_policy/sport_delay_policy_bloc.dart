import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'sport_delay_policy_event.dart';
import 'sport_delay_policy_state.dart';

class SportDelayPolicyBloc
    extends Bloc<SportDelayPolicyEvent, SportDelayPolicyState> {
  final TextEditingController autoCancelController = TextEditingController();
  final FocusNode autoCancelFocusNode = FocusNode();
  final TextEditingController confirmationMessageController =
      TextEditingController();
  final FocusNode confirmationMessageFocusNode = FocusNode();

  SportDelayPolicyBloc() : super(const SportDelayPolicyState()) {
    on<SportBufferChanged>(_onBufferChanged);
    on<SportDepositRequiredToggled>(_onDepositRequiredToggled);
    on<SportDepositPercentageChanged>(_onDepositPercentageChanged);
    on<SportAutoRefundToggled>(_onAutoRefundToggled);
    on<SportConfirmationModeChanged>(_onConfirmationModeChanged);
    on<SportAutoCancelDelayChanged>(_onAutoCancelDelayChanged);
    on<SportConfirmationMessageChanged>(_onConfirmationMessageChanged);
  }

  void _onBufferChanged(
    SportBufferChanged event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(bufferMinutes: event.minutes));
  }

  void _onDepositRequiredToggled(
    SportDepositRequiredToggled event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(depositRequired: event.isRequired));
  }

  void _onDepositPercentageChanged(
    SportDepositPercentageChanged event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(depositPercentage: event.percentage));
  }

  void _onAutoRefundToggled(
    SportAutoRefundToggled event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(autoRefundEnabled: event.isEnabled));
  }

  void _onConfirmationModeChanged(
    SportConfirmationModeChanged event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(confirmationMode: event.mode));
  }

  void _onAutoCancelDelayChanged(
    SportAutoCancelDelayChanged event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(autoCancelDelay: event.value));
  }

  void _onConfirmationMessageChanged(
    SportConfirmationMessageChanged event,
    Emitter<SportDelayPolicyState> emit,
  ) {
    emit(state.copyWith(confirmationMessage: event.message));
  }

  @override
  Future<void> close() {
    autoCancelController.dispose();
    autoCancelFocusNode.dispose();
    confirmationMessageController.dispose();
    confirmationMessageFocusNode.dispose();
    return super.close();
  }
}
