class TableManagementEvent {}

class ToggleSelectionModeEvent extends TableManagementEvent {
  final bool isSelected;

  ToggleSelectionModeEvent({required this.isSelected});
}

class AddTableEvent extends TableManagementEvent {}

class RemoveSelectedTablesEvent extends TableManagementEvent {}

class ToggleTableSelectionEvent extends TableManagementEvent {
  final String tableName;

  ToggleTableSelectionEvent({required this.tableName});
}

class IncrementTableChairsEvent extends TableManagementEvent {
  final String tableName;

  IncrementTableChairsEvent({required this.tableName});
}

class DecrementTableChairsEvent extends TableManagementEvent {
  final String tableName;

  DecrementTableChairsEvent({required this.tableName});
}

class ApplyChairsToAllTablesEvent extends TableManagementEvent {
  final int numberOfChairs;

  ApplyChairsToAllTablesEvent({required this.numberOfChairs});
}

class ClearTableSelectionsEvent extends TableManagementEvent {}
