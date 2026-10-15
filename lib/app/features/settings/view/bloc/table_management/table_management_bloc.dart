import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/settings/domain/entities/chair_position.dart';
import 'package:srp/app/features/settings/domain/entities/staff_entity_model.dart';
import 'package:srp/app/features/settings/domain/entities/table_entity.dart';
import 'package:srp/app/features/settings/view/bloc/table_management/table_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/table_management/table_management_state.dart';

class TableManagementBloc
    extends Bloc<TableManagementEvent, TableManagementState> {
  TextEditingController numberOfChairsToApplyTextEditingController =
      TextEditingController();
  final FocusNode numberOfChairsFocusNode = FocusNode();
  bool get hasSelectedTables {
    return state.tables.any((table) => table.isSelected);
  }

  TableManagementBloc()
      : super(TableManagementState(
          tables: [
            TableEntity(tableName: 'T-01', personsPerTable: 4),
            TableEntity(tableName: 'T-02', personsPerTable: 4),
            TableEntity(tableName: 'T-03', personsPerTable: 6),
            TableEntity(tableName: 'T-04', personsPerTable: 7),
            TableEntity(tableName: 'T-05', personsPerTable: 5),
            TableEntity(tableName: 'T-06', personsPerTable: 4),
            TableEntity(tableName: 'T-07', personsPerTable: 4),
          ],
          staffs: [
            StaffEntityModel(
              staffImageUrl:
                  'https://scontent.ftun15-1.fna.fbcdn.net/v/t39.30808-6/497498556_29503093522670020_7179968265368962245_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=rcNIFuAPg8EQ7kNvwHCsSA-&_nc_oc=Adlc-xyPoOIBfnMSdLjcA2lfL5UyHXnQl59ObL3G_YglbIzj9Wy6MOR61d-kbtyHiL4&_nc_zt=23&_nc_ht=scontent.ftun15-1.fna&_nc_gid=piTFtQ3Z44NUIjGxxMJb0A&oh=00_AfbsUEadiPRmRgyvkC3y1vC9WiYVNzTNbG_q5oYQfpZqqw&oe=68D6FA5E',
              staffFullName: 'Wassef Hassine',
            ),
            StaffEntityModel(
              staffImageUrl:
                  'https://scontent.ftun15-1.fna.fbcdn.net/v/t39.30808-6/497498556_29503093522670020_7179968265368962245_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=rcNIFuAPg8EQ7kNvwHCsSA-&_nc_oc=Adlc-xyPoOIBfnMSdLjcA2lfL5UyHXnQl59ObL3G_YglbIzj9Wy6MOR61d-kbtyHiL4&_nc_zt=23&_nc_ht=scontent.ftun15-1.fna&_nc_gid=piTFtQ3Z44NUIjGxxMJb0A&oh=00_AfbsUEadiPRmRgyvkC3y1vC9WiYVNzTNbG_q5oYQfpZqqw&oe=68D6FA5E',
              staffFullName: 'Wassef Hassine',
            ),
            StaffEntityModel(
              staffImageUrl:
                  'https://scontent.ftun15-1.fna.fbcdn.net/v/t39.30808-6/497498556_29503093522670020_7179968265368962245_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=rcNIFuAPg8EQ7kNvwHCsSA-&_nc_oc=Adlc-xyPoOIBfnMSdLjcA2lfL5UyHXnQl59ObL3G_YglbIzj9Wy6MOR61d-kbtyHiL4&_nc_zt=23&_nc_ht=scontent.ftun15-1.fna&_nc_gid=piTFtQ3Z44NUIjGxxMJb0A&oh=00_AfbsUEadiPRmRgyvkC3y1vC9WiYVNzTNbG_q5oYQfpZqqw&oe=68D6FA5E',
              staffFullName: 'Wassef Hassine',
            ),
            StaffEntityModel(
              staffImageUrl:
                  'https://scontent.ftun15-1.fna.fbcdn.net/v/t39.30808-6/497498556_29503093522670020_7179968265368962245_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=rcNIFuAPg8EQ7kNvwHCsSA-&_nc_oc=Adlc-xyPoOIBfnMSdLjcA2lfL5UyHXnQl59ObL3G_YglbIzj9Wy6MOR61d-kbtyHiL4&_nc_zt=23&_nc_ht=scontent.ftun15-1.fna&_nc_gid=piTFtQ3Z44NUIjGxxMJb0A&oh=00_AfbsUEadiPRmRgyvkC3y1vC9WiYVNzTNbG_q5oYQfpZqqw&oe=68D6FA5E',
              staffFullName: 'Wassef Hassine',
            ),
            StaffEntityModel(
              staffImageUrl:
                  'https://scontent.ftun15-1.fna.fbcdn.net/v/t39.30808-6/497498556_29503093522670020_7179968265368962245_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=rcNIFuAPg8EQ7kNvwHCsSA-&_nc_oc=Adlc-xyPoOIBfnMSdLjcA2lfL5UyHXnQl59ObL3G_YglbIzj9Wy6MOR61d-kbtyHiL4&_nc_zt=23&_nc_ht=scontent.ftun15-1.fna&_nc_gid=piTFtQ3Z44NUIjGxxMJb0A&oh=00_AfbsUEadiPRmRgyvkC3y1vC9WiYVNzTNbG_q5oYQfpZqqw&oe=68D6FA5E',
              staffFullName: 'Wassef Hassine',
            ),
          ],
        )) {
    on<ToggleSelectionModeEvent>(_onToggleSelectionMode);
    on<AddTableEvent>(_onAddTable);
    on<RemoveSelectedTablesEvent>(_onRemoveSelectedTables);
    on<ToggleTableSelectionEvent>(_onToggleTableSelection);
    on<IncrementTableChairsEvent>(_onIncrementTableChairs);
    on<DecrementTableChairsEvent>(_onDecrementTableChairs);
    on<ApplyChairsToAllTablesEvent>(_onApplyChairsToAllTables);
    on<ClearTableSelectionsEvent>(_onClearTableSelections);
  }
  void _onClearTableSelections(
    ClearTableSelectionsEvent event,
    Emitter<TableManagementState> emit,
  ) {
    final updatedTables = state.tables.map((table) {
      return TableEntity(
        tableName: table.tableName,
        personsPerTable: table.personsPerTable,
        isSelected: false,
      );
    }).toList();

    emit(state.copyWith(tables: updatedTables));
  }

  void _onToggleSelectionMode(
    ToggleSelectionModeEvent event,
    Emitter<TableManagementState> emit,
  ) {
    emit(state.copyWith(selectionMode: event.isSelected));
  }

  void _onAddTable(
    AddTableEvent event,
    Emitter<TableManagementState> emit,
  ) {
    int maxTableNumber = 0;
    for (var table in state.tables) {
      String numberPart = table.tableName.replaceAll('T-', '');
      int tableNumber = int.tryParse(numberPart) ?? 0;
      if (tableNumber > maxTableNumber) {
        maxTableNumber = tableNumber;
      }
    }

    String newTableName =
        'T-${(maxTableNumber + 1).toString().padLeft(2, '0')}';

    final updatedTables = List<TableEntity>.from(state.tables)
      ..add(TableEntity(
        tableName: newTableName,
        personsPerTable: 4,
      ));

    emit(state.copyWith(tables: updatedTables));
  }

  void _onRemoveSelectedTables(
    RemoveSelectedTablesEvent event,
    Emitter<TableManagementState> emit,
  ) {
    final updatedTables = state.tables
        .where((table) => !table.isSelected)
        .map((table) => TableEntity(
              tableName: table.tableName,
              personsPerTable: table.personsPerTable,
              isSelected: false,
            ))
        .toList();

    emit(state.copyWith(
      tables: updatedTables,
      selectionMode: false,
    ));
  }

  void _onToggleTableSelection(
    ToggleTableSelectionEvent event,
    Emitter<TableManagementState> emit,
  ) {
    final updatedTables = state.tables.map((table) {
      if (table.tableName == event.tableName) {
        return TableEntity(
          tableName: table.tableName,
          personsPerTable: table.personsPerTable,
          isSelected: !table.isSelected,
        );
      }
      return table;
    }).toList();

    emit(state.copyWith(tables: updatedTables));
  }

  void _onIncrementTableChairs(
    IncrementTableChairsEvent event,
    Emitter<TableManagementState> emit,
  ) {
    final updatedTables = state.tables.map((table) {
      if (table.tableName == event.tableName) {
        return TableEntity(
          tableName: table.tableName,
          personsPerTable: table.personsPerTable + 1,
          isSelected: table.isSelected,
        );
      }
      return table;
    }).toList();

    emit(state.copyWith(tables: updatedTables));
  }

  void _onDecrementTableChairs(
    DecrementTableChairsEvent event,
    Emitter<TableManagementState> emit,
  ) {
    final updatedTables = state.tables.map((table) {
      if (table.tableName == event.tableName) {
        if (table.personsPerTable > 1) {
          return TableEntity(
            tableName: table.tableName,
            personsPerTable: table.personsPerTable - 1,
            isSelected: table.isSelected,
          );
        }
      }
      return table;
    }).toList();

    emit(state.copyWith(tables: updatedTables));
  }

  void _onApplyChairsToAllTables(
    ApplyChairsToAllTablesEvent event,
    Emitter<TableManagementState> emit,
  ) {
    if (event.numberOfChairs < 1) return;

    final updatedTables = state.tables.map((table) {
      return TableEntity(
        tableName: table.tableName,
        personsPerTable: event.numberOfChairs,
        isSelected: table.isSelected,
      );
    }).toList();

    emit(state.copyWith(tables: updatedTables));
    numberOfChairsToApplyTextEditingController.clear();
  }

  List<ChairPosition> calculateChairPositions({
    required int personsPerTable,
    required double chairWidth,
    required double chairHeight,
    required double tableWidth,
    required double tableHeight,
    required double tableOffsetLeft,
    required double tableOffsetTop,
    required double spacing,
  }) {
    List<ChairPosition> positions = [];

    for (int index = 0; index < personsPerTable; index++) {
      double left = 0;
      double top = 0;
      double width = chairWidth;
      double height = chairHeight;

      if (personsPerTable == 1) {
        left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
        top = tableOffsetTop - chairHeight - spacing;
      } else if (personsPerTable == 2) {
        if (index == 0) {
          left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
          top = tableOffsetTop - chairHeight - spacing;
        } else {
          left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
          top = tableOffsetTop + tableHeight + spacing;
        }
      } else if (personsPerTable == 3) {
        int topChairs = (personsPerTable / 2).ceil();
        int bottomChairs = personsPerTable - topChairs;

        if (index < topChairs) {
          top = tableOffsetTop - chairHeight - spacing;
          if (topChairs == 1) {
            left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
          } else {
            double totalChairsWidth =
                topChairs * chairWidth + (topChairs - 1) * spacing;
            double startLeft =
                tableOffsetLeft + (tableWidth - totalChairsWidth) / 2;
            left = startLeft + index * (chairWidth + spacing);
          }
        } else {
          int bottomIndex = index - topChairs;
          top = tableOffsetTop + tableHeight + spacing;
          if (bottomChairs == 1) {
            left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
          } else {
            double totalChairsWidth =
                bottomChairs * chairWidth + (bottomChairs - 1) * spacing;
            double startLeft =
                tableOffsetLeft + (tableWidth - totalChairsWidth) / 2;
            left = startLeft + bottomIndex * (chairWidth + spacing);
          }
        }
      } else if (personsPerTable == 4) {
        if (index < 2) {
          top = tableOffsetTop - chairHeight - spacing;
          double totalChairsWidth = 2 * chairWidth + spacing;
          double startLeft =
              tableOffsetLeft + (tableWidth - totalChairsWidth) / 2;
          left = startLeft + index * (chairWidth + spacing);
        } else {
          int bottomIndex = index - 2;
          top = tableOffsetTop + tableHeight + spacing;
          double totalChairsWidth = 2 * chairWidth + spacing;
          double startLeft =
              tableOffsetLeft + (tableWidth - totalChairsWidth) / 2;
          left = startLeft + bottomIndex * (chairWidth + spacing);
        }
      } else {
        // More than 4 persons - add side chairs
        if (index < 2) {
          if (index == 0) {
            left = tableOffsetLeft - chairHeight - spacing;
            top = tableOffsetTop + (tableHeight - chairWidth) / 2;
            width = chairHeight;
            height = chairWidth;
          } else {
            left = tableOffsetLeft + tableWidth + spacing;
            top = tableOffsetTop + (tableHeight - chairWidth) / 2;
            width = chairHeight;
            height = chairWidth;
          }
        } else {
          int remainingChairs = personsPerTable - 2;
          int topChairs = (remainingChairs / 2).ceil();
          int bottomChairs = remainingChairs - topChairs;
          int adjustedIndex = index - 2;

          if (adjustedIndex < topChairs) {
            top = tableOffsetTop - chairHeight - spacing;
            if (topChairs == 1) {
              left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
            } else {
              double totalChairsWidth =
                  topChairs * chairWidth + (topChairs - 1) * spacing;
              double startLeft =
                  tableOffsetLeft + (tableWidth - totalChairsWidth) / 2;
              left = startLeft + adjustedIndex * (chairWidth + spacing);
            }
          } else {
            int bottomIndex = adjustedIndex - topChairs;
            top = tableOffsetTop + tableHeight + spacing;
            if (bottomChairs == 1) {
              left = tableOffsetLeft + (tableWidth - chairWidth) / 2;
            } else {
              double totalChairsWidth =
                  bottomChairs * chairWidth + (bottomChairs - 1) * spacing;
              double startLeft =
                  tableOffsetLeft + (tableWidth - totalChairsWidth) / 2;
              left = startLeft + bottomIndex * (chairWidth + spacing);
            }
          }
        }
      }

      positions.add(ChairPosition(
        left: left,
        top: top,
        width: width,
        height: height,
      ));
    }
    return positions;
  }

  @override
  Future<void> close() {
    numberOfChairsToApplyTextEditingController.dispose();
    numberOfChairsFocusNode.dispose();
    return super.close();
  }
}
