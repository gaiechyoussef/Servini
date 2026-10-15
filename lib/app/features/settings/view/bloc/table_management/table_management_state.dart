import 'package:srp/app/features/settings/domain/entities/staff_entity_model.dart';
import 'package:srp/app/features/settings/domain/entities/table_entity.dart';

class TableManagementState {
  final bool selectionMode;
  final List<TableEntity> tables;
  final List<StaffEntityModel> staffs;

  const TableManagementState({
    this.selectionMode = false,
    required this.tables,
    required this.staffs,
  });

  TableManagementState copyWith({
    bool? selectionMode,
    List<TableEntity>? tables,
    List<StaffEntityModel>? staffs,
  }) {
    return TableManagementState(
      selectionMode: selectionMode ?? this.selectionMode,
      tables: tables ?? this.tables,
      staffs: staffs ?? this.staffs,
    );
  }
}
