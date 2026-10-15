import 'sport_notifications_state.dart';

abstract class SportNotificationsEvent {}

class SportNotificationToggled extends SportNotificationsEvent {
  final SportNotificationType type;
  final bool isEnabled;

  SportNotificationToggled({required this.type, required this.isEnabled});
}

class SportNotificationChannelToggled extends SportNotificationsEvent {
  final SportNotificationType type;
  final SportNotificationChannel channel;
  final bool isSelected;

  SportNotificationChannelToggled({
    required this.type,
    required this.channel,
    required this.isSelected,
  });
}

class SportNotificationMessageChanged extends SportNotificationsEvent {
  final SportNotificationType type;
  final String message;

  SportNotificationMessageChanged({
    required this.type,
    required this.message,
  });
}


