import 'package:srp/app/features/hr/domain/available_role_entity.dart';

abstract class HrStaffState {}

class HrStaffInitial extends HrStaffState {}

class HrStaffLoaded extends HrStaffState {
  final List<AvailableRoleEntity> roles;

  HrStaffLoaded(this.roles);
}

class HrStaffError extends HrStaffState {
  final String message;

  HrStaffError(this.message);
}
