abstract class BeautyClientPreferencesNotificationsEvent {}

class BeautyToggleReminderEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final bool isEnabled;

  BeautyToggleReminderEvent({required this.isEnabled});
}

class BeautyToggleReminderOneHourEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final bool isEnabled;

  BeautyToggleReminderOneHourEvent({required this.isEnabled});
}

class BeautyReminderMessageChanged
    extends BeautyClientPreferencesNotificationsEvent {
  final String message;

  BeautyReminderMessageChanged({required this.message});
}

class BeautyToggleCancelNotificationEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final bool isEnabled;

  BeautyToggleCancelNotificationEvent({required this.isEnabled});
}

class BeautyCancelMessageChanged
    extends BeautyClientPreferencesNotificationsEvent {
  final String message;

  BeautyCancelMessageChanged({required this.message});
}

class BeautyToggleVipBenefitsEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final bool isEnabled;

  BeautyToggleVipBenefitsEvent({required this.isEnabled});
}

class BeautyVipBenefitsDescriptionChanged
    extends BeautyClientPreferencesNotificationsEvent {
  final String description;

  BeautyVipBenefitsDescriptionChanged({required this.description});
}

class BeautyToggleAutoBlacklistEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final bool isEnabled;

  BeautyToggleAutoBlacklistEvent({required this.isEnabled});
}

class BeautyToggleAutoBlockEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final bool isEnabled;

  BeautyToggleAutoBlockEvent({required this.isEnabled});
}

class BeautySetBlockAfterCountEvent
    extends BeautyClientPreferencesNotificationsEvent {
  final int count;

  BeautySetBlockAfterCountEvent({required this.count});
}

class BeautyClientPreferencesResetEvent
    extends BeautyClientPreferencesNotificationsEvent {}
