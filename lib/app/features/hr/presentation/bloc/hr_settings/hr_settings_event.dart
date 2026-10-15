class HrSettingsEvent {}

class UpdateDepartmentManagerEvent extends HrSettingsEvent {
  final int departmentIndex;
  final String newManager;

  UpdateDepartmentManagerEvent(this.departmentIndex, this.newManager);
}
