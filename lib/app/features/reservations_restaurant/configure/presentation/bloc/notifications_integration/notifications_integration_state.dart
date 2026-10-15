import 'package:equatable/equatable.dart';

class NotificationsIntegrationState extends Equatable {
  final bool isReminderNotificationsEnabled;
  final bool isModificationAlertsEnabled;

  const NotificationsIntegrationState({
    this.isReminderNotificationsEnabled = false,
    this.isModificationAlertsEnabled = false,
  });

  NotificationsIntegrationState copyWith({
    bool? isReminderNotificationsEnabled,
    bool? isModificationAlertsEnabled,
  }) {
    return NotificationsIntegrationState(
      isReminderNotificationsEnabled: isReminderNotificationsEnabled ??
          this.isReminderNotificationsEnabled,
      isModificationAlertsEnabled:
          isModificationAlertsEnabled ?? this.isModificationAlertsEnabled,
    );
  }

  @override
  List<Object?> get props => [
        isReminderNotificationsEnabled,
        isModificationAlertsEnabled,
      ];
}

