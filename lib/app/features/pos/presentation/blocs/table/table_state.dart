// Update lib/app/features/pos/presentation/blocs/table/table_state.dart
import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';

abstract class TableState extends Equatable {
  const TableState();

  @override
  List<Object?> get props => [];
}

class TableInitial extends TableState {}

class TableLoading extends TableState {}

class TableActive extends TableState {
  final Map<String, PosTable> tables;
  final String? selectedTable;
  final List<String> selectedZones;
  final List<TableStatus> selectedStatuses;
  final Map<String, PosTable> filteredTables;

  const TableActive({
    required this.tables,
    this.selectedTable,
    this.selectedZones = const [],
    this.selectedStatuses = const [],
    Map<String, PosTable>? filteredTables,
  }) : filteredTables = filteredTables ?? tables;

  TableActive copyWith({
    Map<String, PosTable>? tables,
    String? Function()? selectedTable,
    bool? clearSelectedTable,
    List<String>? selectedZones,
    List<TableStatus>? selectedStatuses,
  }) {
    // Determine the final filter values
    final finalZones = selectedZones ?? this.selectedZones;
    final finalStatuses = selectedStatuses ?? this.selectedStatuses;
    final baseTables = tables ?? this.tables;

    // Start with all tables
    Map<String, PosTable> filtered = Map.from(baseTables);

    // Apply zone filter if zones are selected
    if (finalZones.isNotEmpty) {
      filtered = Map.fromEntries(filtered.entries.where((entry) =>
          entry.value.zone != null && finalZones.contains(entry.value.zone)));
    }

    // Apply status filter if statuses are selected (on already filtered result)
    if (finalStatuses.isNotEmpty) {
      filtered = Map.fromEntries(filtered.entries
          .where((entry) => finalStatuses.contains(entry.value.status)));
    }

    return TableActive(
      tables: baseTables,
      selectedTable: clearSelectedTable == true
          ? null
          : (selectedTable != null ? selectedTable() : this.selectedTable),
      selectedZones: finalZones,
      selectedStatuses: finalStatuses,
      filteredTables: filtered,
    );
  }

  @override
  List<Object?> get props =>
      [tables, selectedTable, selectedZones, selectedStatuses, filteredTables];
}

class TableError extends TableState {
  final String error;

  const TableError(this.error);

  @override
  List<Object?> get props => [error];
}






