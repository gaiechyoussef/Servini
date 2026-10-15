abstract class AdvancedFeatureEvent {}

class AdvancedFeatureToggled extends AdvancedFeatureEvent {
  final bool isEnabled;

  AdvancedFeatureToggled({required this.isEnabled});
}

class AdvancedFeatureReset extends AdvancedFeatureEvent {}

class AdvancedFeatureSpecialEventToggleChanged extends AdvancedFeatureEvent {
  final bool isEnabled;

  AdvancedFeatureSpecialEventToggleChanged({required this.isEnabled});
}

class AdvancedFeatureEventReleaseToggleChanged extends AdvancedFeatureEvent {
  final bool isEnabled;

  AdvancedFeatureEventReleaseToggleChanged({required this.isEnabled});
}

class AdvancedFeatureWaitListToggleChanged extends AdvancedFeatureEvent {
  final bool isEnabled;

  AdvancedFeatureWaitListToggleChanged({required this.isEnabled});
}

class AdvancedFeatureAutoFillWaitListToggleChanged
    extends AdvancedFeatureEvent {
  final bool isEnabled;

  AdvancedFeatureAutoFillWaitListToggleChanged({required this.isEnabled});
}

class AdvancedFeatureGuestAllowedChanged extends AdvancedFeatureEvent {
  final int guestAllowed;

  AdvancedFeatureGuestAllowedChanged({required this.guestAllowed});
}

class AdvancedFeatureTypeEventChanged extends AdvancedFeatureEvent {
  final String selectedTypeEvent;

  AdvancedFeatureTypeEventChanged({required this.selectedTypeEvent});
}

class AdvancedFeatureAddReleaseRequested extends AdvancedFeatureEvent {
  AdvancedFeatureAddReleaseRequested();
}

class AdvancedFeatureReleaseRemoved extends AdvancedFeatureEvent {
  final int id;

  AdvancedFeatureReleaseRemoved({required this.id});
}


