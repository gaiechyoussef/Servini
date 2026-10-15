import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:srp/app/features/reservations_restaurant/configure/domain/entities/configure_entries.dart';
import 'time_scheduling_rules_event.dart';
import 'time_scheduling_rules_state.dart';

class TimeSchedulingRulesBloc
    extends Bloc<TimeSchedulingRulesEvent, TimeSchedulingRulesState> {
  /// Consumer profile inputs
  final Map<String, TextEditingController> profileControllers = {};
  final Map<String, FocusNode> profileFocusNodes = {};

  /// Area inputs
  final Map<String, TextEditingController> areaControllers = {};
  final Map<String, FocusNode> areaFocusNodes = {};

  TimeSchedulingRulesBloc() : super(const TimeSchedulingRulesState()) {
    on<SetMaxDailyReservationsEvent>(_onSetMaxDailyReservations);
    on<ToggleConsumerRequestHandlingEvent>(_onToggleConsumerRequestHandling);
    on<AddConsumerProfileEvent>(_onAddConsumerProfile);
    on<RemoveConsumerProfileEvent>(_onRemoveConsumerProfile);
    on<UpdateConsumerProfileEvent>(_onUpdateConsumerProfile);
    on<AddReservationAreaEvent>(_onAddReservationArea);
    on<RemoveReservationAreaEvent>(_onRemoveReservationArea);
    on<UpdateReservationAreaEvent>(_onUpdateReservationArea);
  }

  int _idCounter = 0;

  void _onSetMaxDailyReservations(SetMaxDailyReservationsEvent event,
      Emitter<TimeSchedulingRulesState> emit) {
    emit(state.copyWith(maxDailyReservations: event.maxReservations));
  }

  void _onToggleConsumerRequestHandling(
      ToggleConsumerRequestHandlingEvent event,
      Emitter<TimeSchedulingRulesState> emit) {
    emit(state.copyWith(isConsumerRequestHandlingEnabled: event.isEnabled));
  }

  void _onAddConsumerProfile(
      AddConsumerProfileEvent event, Emitter<TimeSchedulingRulesState> emit) {
    final newEntry = _createEmptyTimeRuleEntry();
    _attachProfileInputs(newEntry);

    final updatedProfiles = List<TimeRuleEntry>.from(state.consumerProfiles)
      ..add(newEntry);
    emit(state.copyWith(consumerProfiles: updatedProfiles));
  }

  void _onRemoveConsumerProfile(RemoveConsumerProfileEvent event,
      Emitter<TimeSchedulingRulesState> emit) {
    final updatedProfiles = state.consumerProfiles
        .where((entry) => entry.id != event.entryId)
        .toList();
    if (updatedProfiles.length == state.consumerProfiles.length) return;
    _detachProfileInputs(event.entryId);
    emit(state.copyWith(consumerProfiles: updatedProfiles));
  }

  void _onUpdateConsumerProfile(UpdateConsumerProfileEvent event,
      Emitter<TimeSchedulingRulesState> emit) {
    final index =
        state.consumerProfiles.indexWhere((entry) => entry.id == event.entryId);
    if (index == -1) return;

    final updatedProfiles = List<TimeRuleEntry>.from(state.consumerProfiles)
      ..[index] = state.consumerProfiles[index].copyWith(value: event.value);
    _syncProfileInputValue(event.entryId, event.value);
    emit(state.copyWith(consumerProfiles: updatedProfiles));
  }

  void _onAddReservationArea(
      AddReservationAreaEvent event, Emitter<TimeSchedulingRulesState> emit) {
    final newEntry = _createEmptyTimeRuleEntry();
    _attachAreaInputs(newEntry);

    final updatedAreas = List<TimeRuleEntry>.from(state.areas)..add(newEntry);
    emit(state.copyWith(areas: updatedAreas));
  }

  void _onRemoveReservationArea(RemoveReservationAreaEvent event,
      Emitter<TimeSchedulingRulesState> emit) {
    final updatedAreas =
        state.areas.where((entry) => entry.id != event.entryId).toList();
    if (updatedAreas.length == state.areas.length) return;
    _detachAreaInputs(event.entryId);
    emit(state.copyWith(areas: updatedAreas));
  }

  void _onUpdateReservationArea(UpdateReservationAreaEvent event,
      Emitter<TimeSchedulingRulesState> emit) {
    final index = state.areas.indexWhere((entry) => entry.id == event.entryId);
    if (index == -1) return;

    final updatedAreas = List<TimeRuleEntry>.from(state.areas)
      ..[index] = state.areas[index].copyWith(value: event.value);
    _syncAreaInputValue(event.entryId, event.value);
    emit(state.copyWith(areas: updatedAreas));
  }

  TimeRuleEntry _createEmptyTimeRuleEntry() =>
      TimeRuleEntry(id: _nextId(), value: '');

  void _attachProfileInputs(TimeRuleEntry entry) {
    profileControllers.putIfAbsent(
      entry.id,
      () => TextEditingController(text: entry.value),
    );
    profileFocusNodes.putIfAbsent(entry.id, () => FocusNode());
  }

  void _detachProfileInputs(String entryId) {
    profileControllers.remove(entryId)?.dispose();
    profileFocusNodes.remove(entryId)?.dispose();
  }

  void _syncProfileInputValue(String entryId, String value) {
    final controller = profileControllers[entryId];
    if (controller == null) return;
    if (controller.text != value) {
      controller
        ..text = value
        ..selection = TextSelection.collapsed(offset: controller.text.length);
    }
  }

  void _attachAreaInputs(TimeRuleEntry entry) {
    areaControllers.putIfAbsent(
      entry.id,
      () => TextEditingController(text: entry.value),
    );
    areaFocusNodes.putIfAbsent(entry.id, () => FocusNode());
  }

  void _detachAreaInputs(String entryId) {
    areaControllers.remove(entryId)?.dispose();
    areaFocusNodes.remove(entryId)?.dispose();
  }

  void _syncAreaInputValue(String entryId, String value) {
    final controller = areaControllers[entryId];
    if (controller == null) return;
    if (controller.text != value) {
      controller
        ..text = value
        ..selection = TextSelection.collapsed(offset: controller.text.length);
    }
  }

  String _nextId() {
    _idCounter++;
    return _idCounter.toString();
  }

  @override
  Future<void> close() {
    for (final controller in profileControllers.values) {
      controller.dispose();
    }
    for (final controller in areaControllers.values) {
      controller.dispose();
    }
    for (final node in profileFocusNodes.values) {
      node.dispose();
    }
    for (final node in areaFocusNodes.values) {
      node.dispose();
    }
    return super.close();
  }
}
