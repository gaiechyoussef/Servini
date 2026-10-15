import 'package:srp/app/features/settings/domain/entities/role_entity.dart';
import 'package:srp/app/features/settings/domain/entities/zone_entity.dart';

abstract class ZoneManagementState {}

class NewZoneInitial extends ZoneManagementState {}

class ZonesLoadingState extends ZoneManagementState {}

class ZonesLoadedState extends ZoneManagementState {
  final List<ZoneEntity> zones;

  ZonesLoadedState({required this.zones});
}

class ZonesLoadErrorState extends ZoneManagementState {
  final String error;

  ZonesLoadErrorState({required this.error});
}

class RoleSelectionChangedState extends ZoneManagementState {
  final List<RoleEntity> roles;

  RoleSelectionChangedState({required this.roles});
}

class ZoneSubmittingState extends ZoneManagementState {}

class ZoneSubmittedSuccessState extends ZoneManagementState {
  final String zoneName;
  final List<RoleEntity> selectedRoles;

  ZoneSubmittedSuccessState({
    required this.zoneName,
    required this.selectedRoles,
  });
}

class ZoneSubmissionErrorState extends ZoneManagementState {
  final String error;

  ZoneSubmissionErrorState({required this.error});
}

class ZoneLoadedForEditState extends ZoneManagementState {
  final ZoneEntity zone;

  ZoneLoadedForEditState({required this.zone});
}

class ZoneUpdatingState extends ZoneManagementState {}

class ZoneUpdatedSuccessState extends ZoneManagementState {
  final String zoneName;

  ZoneUpdatedSuccessState({required this.zoneName});
}

class ZoneUpdateErrorState extends ZoneManagementState {
  final String error;

  ZoneUpdateErrorState({required this.error});
}
