import 'package:srp/app/features/settings/domain/entities/zone_entity.dart';

abstract class ZoneManagementEvent {}

class LoadZonesEvent extends ZoneManagementEvent {
  final Map<String, dynamic>? input;

  LoadZonesEvent({this.input});
}

class ChangeRoleSelectionEvent extends ZoneManagementEvent {
  final int index;

  ChangeRoleSelectionEvent({required this.index});
}

class SubmitZoneEvent extends ZoneManagementEvent {}

class UpdateZoneEvent extends ZoneManagementEvent {
  final String zoneId;

  UpdateZoneEvent({required this.zoneId});
}

class ResetZoneFormEvent extends ZoneManagementEvent {}

class LoadZoneForEditEvent extends ZoneManagementEvent {
  final ZoneEntity zone;

  LoadZoneForEditEvent({required this.zone});
}
