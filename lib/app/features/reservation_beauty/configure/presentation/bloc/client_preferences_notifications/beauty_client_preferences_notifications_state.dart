import 'package:equatable/equatable.dart';

class BeautyClientPreferencesNotificationsState extends Equatable {
  final bool reminderEnabled;
  final bool reminderOneHourEnabled;
  final String reminderMessage;
  final bool cancelNotificationEnabled;
  final String cancelMessage;
  final bool vipBenefitsEnabled;
  final String vipBenefitsDescription;
  final bool autoBlacklistEnabled;
  final bool autoBlockEnabled;
  final int blockAfterCount;

  const BeautyClientPreferencesNotificationsState({
    this.reminderEnabled = true,
    this.reminderOneHourEnabled = true,
    this.reminderMessage = 'Votre rendez-vous commence bientôt !',
    this.cancelNotificationEnabled = true,
    this.cancelMessage = 'Votre rendez-vous a été annulé. Merci de reprogrammer',
    this.vipBenefitsEnabled = true,
    this.vipBenefitsDescription = 'Pas d’acompte requis',
    this.autoBlacklistEnabled = false,
    this.autoBlockEnabled = true,
    this.blockAfterCount = 3,
  });

  BeautyClientPreferencesNotificationsState copyWith({
    bool? reminderEnabled,
    bool? reminderOneHourEnabled,
    String? reminderMessage,
    bool? cancelNotificationEnabled,
    String? cancelMessage,
    bool? vipBenefitsEnabled,
    String? vipBenefitsDescription,
    bool? autoBlacklistEnabled,
    bool? autoBlockEnabled,
    int? blockAfterCount,
  }) {
    return BeautyClientPreferencesNotificationsState(
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderOneHourEnabled:
          reminderOneHourEnabled ?? this.reminderOneHourEnabled,
      reminderMessage: reminderMessage ?? this.reminderMessage,
      cancelNotificationEnabled:
          cancelNotificationEnabled ?? this.cancelNotificationEnabled,
      cancelMessage: cancelMessage ?? this.cancelMessage,
      vipBenefitsEnabled: vipBenefitsEnabled ?? this.vipBenefitsEnabled,
      vipBenefitsDescription:
          vipBenefitsDescription ?? this.vipBenefitsDescription,
      autoBlacklistEnabled: autoBlacklistEnabled ?? this.autoBlacklistEnabled,
      autoBlockEnabled: autoBlockEnabled ?? this.autoBlockEnabled,
      blockAfterCount: blockAfterCount ?? this.blockAfterCount,
    );
  }

  @override
  List<Object?> get props => [
        reminderEnabled,
        reminderOneHourEnabled,
        reminderMessage,
        cancelNotificationEnabled,
        cancelMessage,
        vipBenefitsEnabled,
        vipBenefitsDescription,
        autoBlacklistEnabled,
        autoBlockEnabled,
        blockAfterCount,
      ];
}


