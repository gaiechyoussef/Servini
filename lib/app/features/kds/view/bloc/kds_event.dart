abstract class KdsEvent {
  const KdsEvent();
}

class LoadKdsDepartments extends KdsEvent {
  const LoadKdsDepartments();
}

class AddKdsDepartment extends KdsEvent {
  final String departmentName;
  final String description;
  final String chiefName;

  const AddKdsDepartment({
    required this.departmentName,
    required this.description,
    required this.chiefName,
  });
}

class UpdateKdsDepartment extends KdsEvent {
  final int index;
  final String departmentName;
  final String description;
  final String chiefName;

  const UpdateKdsDepartment({
    required this.index,
    required this.departmentName,
    required this.description,
    required this.chiefName,
  });
}

class DeleteKdsDepartment extends KdsEvent {
  final int index;

  const DeleteKdsDepartment({required this.index});
}

// NEW EVENT: Toggle special category selection
class ToggleSpecialCategory extends KdsEvent {
  final int index;

  const ToggleSpecialCategory({required this.index});
}
