import 'package:flutter_bloc/flutter_bloc.dart';

import 'notifications_integration_event.dart';
import 'notifications_integration_state.dart';

class NotificationsIntegrationBloc extends Bloc<NotificationsIntegrationEvent,
    NotificationsIntegrationState> {
  NotificationsIntegrationBloc()
      : super(const NotificationsIntegrationState()) {
    on<ToggleReminderNotificationsEvent>(_onToggleReminderNotifications);
    on<ToggleModificationAlertsEvent>(_onToggleModificationAlerts);
  }

  void _onToggleReminderNotifications(ToggleReminderNotificationsEvent event,
      Emitter<NotificationsIntegrationState> emit) {
    emit(state.copyWith(isReminderNotificationsEnabled: event.isEnabled));
  }

  void _onToggleModificationAlerts(ToggleModificationAlertsEvent event,
      Emitter<NotificationsIntegrationState> emit) {
    emit(state.copyWith(isModificationAlertsEnabled: event.isEnabled));
  }
}

