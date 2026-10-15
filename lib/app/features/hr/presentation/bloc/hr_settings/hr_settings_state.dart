class HrSettingsState {
  final int timestamp; // Add a field to make state updates trigger rebuilds

  HrSettingsState({int? timestamp})
      : timestamp = timestamp ?? DateTime.now().millisecondsSinceEpoch;
}
