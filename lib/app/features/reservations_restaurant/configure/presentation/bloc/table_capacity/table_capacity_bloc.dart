import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:srp/app/features/reservations_restaurant/configure/domain/entities/configure_entries.dart';
import 'table_capacity_event.dart';
import 'table_capacity_state.dart';

class TableCapacityBloc extends Bloc<TableCapacityEvent, TableCapacityState> {
  /// Zone input controllers and focus nodes
  final Map<String, TextEditingController> zoneControllers = {};
  final Map<String, FocusNode> zoneFocusNodes = {};

  TableCapacityBloc() : super(const TableCapacityState()) {
    on<AddZoneEvent>(_onAddZone);
    on<RemoveZoneEvent>(_onRemoveZone);
    on<UpdateZoneNameEvent>(_onUpdateZoneName);
    on<SelectZoneEvent>(_onSelectZone);
  }

  int _idCounter = 0;

  void _onAddZone(AddZoneEvent event, Emitter<TableCapacityState> emit) {
    final newZone = _createEmptyZone();
    _attachZoneInputs(newZone);

    final updatedZones = List<ZoneCapacityEntry>.from(state.zones)
      ..add(newZone);

    emit(state.copyWith(zones: updatedZones));
  }

  void _onRemoveZone(RemoveZoneEvent event, Emitter<TableCapacityState> emit) {
    final updatedZones =
        state.zones.where((zone) => zone.id != event.zoneId).toList();

    if (updatedZones.length == state.zones.length) {
      return;
    }

    final updatedSelectedId =
        state.selectedZoneId == event.zoneId ? null : state.selectedZoneId;

    _detachZoneInputs(event.zoneId);

    emit(state.copyWith(
      zones: updatedZones,
      selectedZoneId: updatedSelectedId,
    ));
  }

  void _onUpdateZoneName(
      UpdateZoneNameEvent event, Emitter<TableCapacityState> emit) {
    final index = state.zones.indexWhere((zone) => zone.id == event.zoneId);

    if (index == -1) return;

    final updatedZones = List<ZoneCapacityEntry>.from(state.zones)
      ..[index] = state.zones[index].copyWith(name: event.name);

    _syncZoneInputValue(event.zoneId, event.name);

    emit(state.copyWith(zones: updatedZones));
  }

  void _onSelectZone(SelectZoneEvent event, Emitter<TableCapacityState> emit) {
    final exists = state.zones.any((zone) => zone.id == event.zoneId);
    if (!exists) return;

    final nextSelection =
        state.selectedZoneId == event.zoneId ? null : event.zoneId;

    emit(state.copyWith(selectedZoneId: nextSelection));
  }

  ZoneCapacityEntry _createEmptyZone() =>
      ZoneCapacityEntry(id: _nextId(), name: '');

  void _attachZoneInputs(ZoneCapacityEntry zone) {
    zoneControllers.putIfAbsent(
      zone.id,
      () => TextEditingController(text: zone.name),
    );
    zoneFocusNodes.putIfAbsent(zone.id, () => FocusNode());
  }

  void _detachZoneInputs(String zoneId) {
    zoneControllers.remove(zoneId)?.dispose();
    zoneFocusNodes.remove(zoneId)?.dispose();
  }

  void _syncZoneInputValue(String zoneId, String name) {
    final controller = zoneControllers[zoneId];
    if (controller == null) return;

    if (controller.text != name) {
      controller
        ..text = name
        ..selection = TextSelection.collapsed(offset: controller.text.length);
    }
  }

  String _nextId() {
    _idCounter++;
    return _idCounter.toString();
  }

  @override
  Future<void> close() {
    for (final controller in zoneControllers.values) {
      controller.dispose();
    }
    for (final node in zoneFocusNodes.values) {
      node.dispose();
    }
    return super.close();
  }
}
