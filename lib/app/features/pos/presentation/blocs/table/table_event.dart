import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';

abstract class TableEvent extends Equatable {
  const TableEvent();

  @override
  List<Object?> get props => [];
}

class InitializeTables extends TableEvent {
  const InitializeTables();
}

class SelectTable extends TableEvent {
  final String tableNumber;

  const SelectTable(this.tableNumber);

  @override
  List<Object?> get props => [tableNumber];
}

class UpdateTableStatus extends TableEvent {
  final String tableNumber;
  final TableStatus status;

  const UpdateTableStatus({
    required this.tableNumber,
    required this.status,
  });

  @override
  List<Object?> get props => [tableNumber, status];
}

class AddTableOrder extends TableEvent {
  final String tableNumber;
  final Order order;

  const AddTableOrder({
    required this.tableNumber,
    required this.order,
  });

  @override
  List<Object?> get props => [tableNumber, order];
}

class TransferTableToTable extends TableEvent {
  final String sourceTable;
  final String destinationTable;

  const TransferTableToTable({
    required this.sourceTable,
    required this.destinationTable,
  });

  @override
  List<Object?> get props => [sourceTable, destinationTable];
}

class TransferCustomersToTable extends TableEvent {
  final String sourceTable;
  final String destinationTable;
  final List<String> customerIds;

  const TransferCustomersToTable({
    required this.sourceTable,
    required this.destinationTable,
    required this.customerIds,
  });

  @override
  List<Object?> get props => [sourceTable, destinationTable, customerIds];
}

class RequestAssist extends TableEvent {
  final String tableNumber;

  const RequestAssist(this.tableNumber);

  @override
  List<Object?> get props => [tableNumber];
}

class ClearAssistRequest extends TableEvent {
  final String tableNumber;

  const ClearAssistRequest(this.tableNumber);

  @override
  List<Object?> get props => [tableNumber];
}

class RefreshTables extends TableEvent {
  const RefreshTables();
}

class DeselectTable extends TableEvent {
  const DeselectTable();
}

class UpdateTableOrders extends TableEvent {
  final String tableNumber;
  final List<Order> orders;

  const UpdateTableOrders({
    required this.tableNumber,
    required this.orders,
  });

  @override
  List<Object?> get props => [tableNumber, orders];
}
// Add to lib/app/features/pos/presentation/blocs/table/table_event.dart

class FilterTablesByZone extends TableEvent {
  final List<String> selectedZones;

  const FilterTablesByZone(this.selectedZones);

  @override
  List<Object?> get props => [selectedZones];
}

class FilterTablesByStatus extends TableEvent {
  final List<TableStatus> selectedStatuses;

  const FilterTablesByStatus(this.selectedStatuses);

  @override
  List<Object?> get props => [selectedStatuses];
}

class ClearFilters extends TableEvent {
  const ClearFilters();
}
