import 'package:flutter_bloc/flutter_bloc.dart';

import 'beauty_client_preferences_notifications_event.dart';
import 'beauty_client_preferences_notifications_state.dart';

class BeautyClientPreferencesNotificationsBloc extends Bloc<
    BeautyClientPreferencesNotificationsEvent,
    BeautyClientPreferencesNotificationsState> {
  BeautyClientPreferencesNotificationsBloc()
      : super(const BeautyClientPreferencesNotificationsState()) {
    on<BeautyToggleReminderEvent>(_onToggleReminder);
    on<BeautyToggleReminderOneHourEvent>(_onToggleReminderOneHour);
    on<BeautyReminderMessageChanged>(_onReminderMessageChanged);
    on<BeautyToggleCancelNotificationEvent>(_onToggleCancelNotification);
    on<BeautyCancelMessageChanged>(_onCancelMessageChanged);
    on<BeautyToggleVipBenefitsEvent>(_onToggleVipBenefits);
    on<BeautyVipBenefitsDescriptionChanged>(_onVipBenefitsDescriptionChanged);
    on<BeautyToggleAutoBlacklistEvent>(_onToggleAutoBlacklist);
    on<BeautyToggleAutoBlockEvent>(_onToggleAutoBlock);
    on<BeautySetBlockAfterCountEvent>(_onSetBlockAfterCount);
    on<BeautyClientPreferencesResetEvent>(_onReset);
  }

  void _onToggleReminder(
    BeautyToggleReminderEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(reminderEnabled: event.isEnabled));
  }

  void _onToggleReminderOneHour(
    BeautyToggleReminderOneHourEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(reminderOneHourEnabled: event.isEnabled));
  }

  void _onReminderMessageChanged(
    BeautyReminderMessageChanged event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(reminderMessage: event.message));
  }

  void _onToggleCancelNotification(
    BeautyToggleCancelNotificationEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(cancelNotificationEnabled: event.isEnabled));
  }

  void _onCancelMessageChanged(
    BeautyCancelMessageChanged event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(cancelMessage: event.message));
  }

  void _onToggleVipBenefits(
    BeautyToggleVipBenefitsEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(vipBenefitsEnabled: event.isEnabled));
  }

  void _onVipBenefitsDescriptionChanged(
    BeautyVipBenefitsDescriptionChanged event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(vipBenefitsDescription: event.description));
  }

  void _onToggleAutoBlacklist(
    BeautyToggleAutoBlacklistEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(autoBlacklistEnabled: event.isEnabled));
  }

  void _onToggleAutoBlock(
    BeautyToggleAutoBlockEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(autoBlockEnabled: event.isEnabled));
  }

  void _onSetBlockAfterCount(
    BeautySetBlockAfterCountEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(state.copyWith(blockAfterCount: event.count));
  }

  void _onReset(
    BeautyClientPreferencesResetEvent event,
    Emitter<BeautyClientPreferencesNotificationsState> emit,
  ) {
    emit(const BeautyClientPreferencesNotificationsState());
  }
}


