import 'package:equatable/equatable.dart';

enum SportNotificationType { confirmation, reminder24h, reminder1h, cancellation }

enum SportNotificationChannel { sms, inApp, push }

class SportNotificationSetting extends Equatable {
  final bool enabled;
  final Set<SportNotificationChannel> channels;
  final String message;

  const SportNotificationSetting({
    required this.enabled,
    required this.channels,
    required this.message,
  });

  SportNotificationSetting copyWith({
    bool? enabled,
    Set<SportNotificationChannel>? channels,
    String? message,
  }) {
    return SportNotificationSetting(
      enabled: enabled ?? this.enabled,
      channels: channels ?? this.channels,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [enabled, channels, message];
}

class SportNotificationsState extends Equatable {
  final SportNotificationSetting confirmation;
  final SportNotificationSetting reminder24h;
  final SportNotificationSetting reminder1h;
  final SportNotificationSetting cancellation;

  const SportNotificationsState({
    required this.confirmation,
    required this.reminder24h,
    required this.reminder1h,
    required this.cancellation,
  });

  factory SportNotificationsState.initial() {
    return SportNotificationsState(
      confirmation: SportNotificationSetting(
        enabled: true,
        channels: const {SportNotificationChannel.sms, SportNotificationChannel.inApp},
        message: 'Votre rendez-vous est confirmé pour le 25 avril à 16h.',
      ),
      reminder24h: SportNotificationSetting(
        enabled: true,
        channels: const {SportNotificationChannel.sms, SportNotificationChannel.inApp},
        message: 'Petit rappel : votre session demain à 16h.',
      ),
      reminder1h: SportNotificationSetting(
        enabled: true,
        channels: const {SportNotificationChannel.push},
        message: 'Votre rendez-vous commence bientôt !',
      ),
      cancellation: SportNotificationSetting(
        enabled: true,
        channels: const {SportNotificationChannel.sms, SportNotificationChannel.inApp},
        message: 'Votre rendez-vous a été annulé. Merci de reprogrammer',
      ),
    );
  }

  SportNotificationsState copyWith({
    SportNotificationSetting? confirmation,
    SportNotificationSetting? reminder24h,
    SportNotificationSetting? reminder1h,
    SportNotificationSetting? cancellation,
  }) {
    return SportNotificationsState(
      confirmation: confirmation ?? this.confirmation,
      reminder24h: reminder24h ?? this.reminder24h,
      reminder1h: reminder1h ?? this.reminder1h,
      cancellation: cancellation ?? this.cancellation,
    );
  }

  @override
  List<Object?> get props => [
        confirmation,
        reminder24h,
        reminder1h,
        cancellation,
      ];
}


