class DepartmentEntity {
  final String? departmentName;
  final String? managerFullName;
  final List<DepartmentEntity>? subDepartments;

  DepartmentEntity({
    required this.departmentName,
    required this.managerFullName,
    this.subDepartments,
  });
}
