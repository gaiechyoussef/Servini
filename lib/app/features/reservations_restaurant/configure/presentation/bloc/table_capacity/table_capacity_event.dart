abstract class TableCapacityEvent {}

class AddZoneEvent extends TableCapacityEvent {}

class RemoveZoneEvent extends TableCapacityEvent {
  final String zoneId;

  RemoveZoneEvent({required this.zoneId});
}

class UpdateZoneNameEvent extends TableCapacityEvent {
  final String zoneId;
  final String name;

  UpdateZoneNameEvent({
    required this.zoneId,
    required this.name,
  });
}

class SelectZoneEvent extends TableCapacityEvent {
  final String zoneId;

  SelectZoneEvent({required this.zoneId});
}