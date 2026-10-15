import 'package:equatable/equatable.dart';

import 'package:srp/app/features/reservations_restaurant/configure/domain/entities/configure_entries.dart';

class TableCapacityState extends Equatable {
  final List<ZoneCapacityEntry> zones;
  final String? selectedZoneId;

  const TableCapacityState({
    this.zones = const <ZoneCapacityEntry>[],
    this.selectedZoneId,
  });

  bool get hasZones => zones.isNotEmpty;

  ZoneCapacityEntry? get selectedZone {
    if (selectedZoneId == null) return null;
    for (final zone in zones) {
      if (zone.id == selectedZoneId) {
        return zone;
      }
    }
    return null;
  }

  TableCapacityState copyWith({
    List<ZoneCapacityEntry>? zones,
    Object? selectedZoneId = _unset,
  }) {
    return TableCapacityState(
      zones: zones == null ? this.zones : List.unmodifiable(zones),
      selectedZoneId: identical(selectedZoneId, _unset)
          ? this.selectedZoneId
          : selectedZoneId as String?,
    );
  }

  @override
  List<Object?> get props => [
        zones,
        selectedZoneId,
      ];
}

const _unset = Object();
