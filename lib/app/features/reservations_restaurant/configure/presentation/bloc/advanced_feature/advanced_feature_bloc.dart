import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'advanced_feature_event.dart';
import 'advanced_feature_state.dart';

class AdvancedFeatureRelease {
  final int id;
  final String label;
  final TextEditingController dateController;
  final TextEditingController timeController;
  final TextEditingController priceController;

  AdvancedFeatureRelease({
    required this.id,
    required this.label,
    required this.dateController,
    required this.timeController,
    required this.priceController,
  });
}

class AdvancedFeatureBloc
    extends Bloc<AdvancedFeatureEvent, AdvancedFeatureState> {
  /// Controllers
  final TextEditingController priceController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController dateEventController = TextEditingController();
  final TextEditingController timeEventController = TextEditingController();
  final TextEditingController priceEventController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController firstNameTextEditingController =
      TextEditingController();
  final TextEditingController consumableValueController =
      TextEditingController();

  /// Focus nodes
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode timeFocusNode = FocusNode();
  final FocusNode priceEventFocusNode = FocusNode();
  final FocusNode firstNameFocusNode = FocusNode();
  final FocusNode consumableValueFocusNode = FocusNode();

  /// Releases
  final List<AdvancedFeatureRelease> _releases = [];
  int _nextReleaseId = 1;

  List<AdvancedFeatureRelease> get releases => List.unmodifiable(_releases);

  AdvancedFeatureBloc() : super(const AdvancedFeatureState()) {
    on<AdvancedFeatureToggled>(_onToggled);
    on<AdvancedFeatureSpecialEventToggleChanged>(
      _onSpecialEventToggleChanged,
    );
    on<AdvancedFeatureEventReleaseToggleChanged>(
      _onEventReleaseToggleChanged,
    );
    on<AdvancedFeatureWaitListToggleChanged>(_onWaitListToggleChanged);
    on<AdvancedFeatureAutoFillWaitListToggleChanged>(
      _onAutoFillWaitListToggleChanged,
    );
    on<AdvancedFeatureGuestAllowedChanged>(_onGuestAllowedChanged);
    on<AdvancedFeatureTypeEventChanged>(_onTypeEventChanged);
    on<AdvancedFeatureAddReleaseRequested>(_onAddReleaseRequested);
    on<AdvancedFeatureReleaseRemoved>(_onReleaseRemoved);
    on<AdvancedFeatureReset>(_onReset);
  }

  void _onToggled(
    AdvancedFeatureToggled event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(state.copyWith(isEnabled: event.isEnabled, errorMessage: null));
  }

  void _onSpecialEventToggleChanged(
    AdvancedFeatureSpecialEventToggleChanged event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(
      state.copyWith(
        specialEventIsRequestEnabled: event.isEnabled,
        errorMessage: null,
      ),
    );
  }

  void _onEventReleaseToggleChanged(
    AdvancedFeatureEventReleaseToggleChanged event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(
      state.copyWith(
        eventReleaseIsRequestEnabled: event.isEnabled,
        errorMessage: null,
      ),
    );
  }

  void _onWaitListToggleChanged(
    AdvancedFeatureWaitListToggleChanged event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(
      state.copyWith(
        waitListEnabled: event.isEnabled,
        errorMessage: null,
      ),
    );
  }

  void _onAutoFillWaitListToggleChanged(
    AdvancedFeatureAutoFillWaitListToggleChanged event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(
      state.copyWith(
        autoFillWaitListEnabled: event.isEnabled,
        errorMessage: null,
      ),
    );
  }

  void _onGuestAllowedChanged(
    AdvancedFeatureGuestAllowedChanged event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(
      state.copyWith(
        guestAllowed: event.guestAllowed,
        errorMessage: null,
      ),
    );
  }

  void _onTypeEventChanged(
    AdvancedFeatureTypeEventChanged event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    emit(
      state.copyWith(
        selectedTypeEvent: event.selectedTypeEvent,
        errorMessage: null,
      ),
    );
  }

  void _onReset(
    AdvancedFeatureReset event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    for (final release in _releases) {
      _disposeReleaseControllers(release);
    }
    _releases.clear();
    _nextReleaseId = 1;
    emit(const AdvancedFeatureState());
  }

  void _onAddReleaseRequested(
    AdvancedFeatureAddReleaseRequested event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    final release = AdvancedFeatureRelease(
      id: _nextReleaseId,
      label: _getReleaseLabel(_nextReleaseId),
      dateController: TextEditingController(),
      timeController: TextEditingController(),
      priceController: TextEditingController(),
    );
    _releases.add(release);
    _nextReleaseId++;
    emit(
      state.copyWith(
        releasesVersion: state.releasesVersion + 1,
        errorMessage: null,
      ),
    );
  }

  void _onReleaseRemoved(
    AdvancedFeatureReleaseRemoved event,
    Emitter<AdvancedFeatureState> emit,
  ) {
    final index = _releases.indexWhere((r) => r.id == event.id);
    if (index == -1) return;
    final release = _releases.removeAt(index);
    _disposeReleaseControllers(release);
    emit(
      state.copyWith(
        releasesVersion: state.releasesVersion + 1,
        errorMessage: null,
      ),
    );
  }

  void addRelease() {
    add(AdvancedFeatureAddReleaseRequested());
  }

  void removeRelease(int id) {
    add(AdvancedFeatureReleaseRemoved(id: id));
  }

  String _getReleaseLabel(int id) {
    switch (id) {
      case 1:
        return 'First Release';
      case 2:
        return 'Second Release';
      case 3:
        return 'Third Release';
      default:
        return 'Release $id';
    }
  }

  void _disposeReleaseControllers(AdvancedFeatureRelease release) {
    release.dateController.dispose();
    release.timeController.dispose();
    release.priceController.dispose();
  }

  @override
  Future<void> close() {
    priceController.dispose();
    dateController.dispose();
    dateEventController.dispose();
    timeEventController.dispose();
    priceEventController.dispose();
    timeController.dispose();
    firstNameTextEditingController.dispose();
    consumableValueController.dispose();

    dateFocusNode.dispose();
    timeFocusNode.dispose();
    priceEventFocusNode.dispose();
    firstNameFocusNode.dispose();
    consumableValueFocusNode.dispose();

    for (final release in _releases) {
      _disposeReleaseControllers(release);
    }

    return super.close();
  }
}
