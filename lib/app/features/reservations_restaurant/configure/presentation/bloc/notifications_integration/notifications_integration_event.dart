abstract class NotificationsIntegrationEvent {}

class ToggleReminderNotificationsEvent extends NotificationsIntegrationEvent {
  final bool isEnabled;

  ToggleReminderNotificationsEvent({required this.isEnabled});
}

class ToggleModificationAlertsEvent extends NotificationsIntegrationEvent {
  final bool isEnabled;

  ToggleModificationAlertsEvent({required this.isEnabled});
}

