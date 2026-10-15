import 'package:equatable/equatable.dart';

const _unset = Object();

class AdvancedFeatureState extends Equatable {
  final bool isEnabled;
  final bool isLoading;
  final String? errorMessage;
  final bool specialEventIsRequestEnabled;
  final bool eventReleaseIsRequestEnabled;
  final bool waitListEnabled;
  final bool autoFillWaitListEnabled;
  final int guestAllowed;
  final String selectedTypeEvent;
  final int releasesVersion;

  const AdvancedFeatureState({
    this.isEnabled = false,
    this.isLoading = false,
    this.errorMessage,
    this.specialEventIsRequestEnabled = false,
    this.eventReleaseIsRequestEnabled = false,
    this.waitListEnabled = false,
    this.autoFillWaitListEnabled = false,
    this.guestAllowed = 0,
    this.selectedTypeEvent = 'Event-01',
    this.releasesVersion = 0,
  });

  AdvancedFeatureState copyWith({
    bool? isEnabled,
    bool? isLoading,
    Object? errorMessage = _unset,
    bool? specialEventIsRequestEnabled,
    bool? eventReleaseIsRequestEnabled,
    bool? waitListEnabled,
    bool? autoFillWaitListEnabled,
    int? guestAllowed,
    String? selectedTypeEvent,
    int? releasesVersion,
  }) {
    return AdvancedFeatureState(
      isEnabled: isEnabled ?? this.isEnabled,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: identical(errorMessage, _unset)
          ? this.errorMessage
          : errorMessage as String?,
      specialEventIsRequestEnabled:
          specialEventIsRequestEnabled ?? this.specialEventIsRequestEnabled,
      eventReleaseIsRequestEnabled:
          eventReleaseIsRequestEnabled ?? this.eventReleaseIsRequestEnabled,
      waitListEnabled: waitListEnabled ?? this.waitListEnabled,
      autoFillWaitListEnabled:
          autoFillWaitListEnabled ?? this.autoFillWaitListEnabled,
      guestAllowed: guestAllowed ?? this.guestAllowed,
      selectedTypeEvent: selectedTypeEvent ?? this.selectedTypeEvent,
      releasesVersion: releasesVersion ?? this.releasesVersion,
    );
  }

  @override
  List<Object?> get props => [
        isEnabled,
        isLoading,
        errorMessage,
        specialEventIsRequestEnabled,
        eventReleaseIsRequestEnabled,
        waitListEnabled,
        autoFillWaitListEnabled,
        guestAllowed,
        selectedTypeEvent,
        releasesVersion,
      ];
}
