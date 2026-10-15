import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/order/pos_category_selector.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/order/pos_menu_items_grid.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_quick_actions.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_tables_grid.dart';

class POSContentGrid extends StatelessWidget {
  final String selectedMode;
  final dynamic catalogue;
  final String? selectedCategory;
  final List<dynamic> currentMenuItems;
  final Map<String, PosTable> tables;
  final String? selectedTable;
  final String? selectedMenuItem;
  final Function(String) onCategoryChanged;
  final Function(String) onTableSelected;
  final Function(String) onMenuItemSelected;
  final Function(String) onAssistRequest;
  final Function() onRefresh;
  final Function() onTransfer;
  final Function() onReturn;
  final Function() onBalance;
  final Function() onQuickOrder;

  const POSContentGrid({
    super.key,
    required this.selectedMode,
    this.catalogue,
    this.selectedCategory,
    required this.currentMenuItems,
    required this.tables,
    this.selectedTable,
    this.selectedMenuItem,
    required this.onCategoryChanged,
    required this.onTableSelected,
    required this.onMenuItemSelected,
    required this.onAssistRequest,
    required this.onRefresh,
    required this.onTransfer,
    required this.onReturn,
    required this.onBalance,
    required this.onQuickOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                selectedMode == 'order'
                    ? POSCategorySelector(
                        catalogue: catalogue,
                        selectedCategory: selectedCategory,
                        onCategoryChanged: onCategoryChanged,
                      )
                    : BlocBuilder<TableBloc, TableState>(
                        builder: (context, tableState) {
                          return POSQuickActions(
                            onQuickOrder: onQuickOrder,
                            onFirstFloor: () {
                              if (tableState is TableActive) {
                                final currentZones = tableState.selectedZones;
                                if (currentZones
                                    .contains('First floor (01-20)')) {
                                  context
                                      .read<TableBloc>()
                                      .add(const ClearFilters());
                                } else {
                                  context.read<TableBloc>().add(
                                        const FilterTablesByZone(
                                            ['First floor (01-20)']),
                                      );
                                }
                              }
                            },
                            onSecondFloor: () {
                              if (tableState is TableActive) {
                                final currentZones = tableState.selectedZones;
                                if (currentZones
                                    .contains('Second floor (20-40)')) {
                                  context
                                      .read<TableBloc>()
                                      .add(const ClearFilters());
                                } else {
                                  context.read<TableBloc>().add(
                                        const FilterTablesByZone(
                                            ['Second floor (20-40)']),
                                      );
                                }
                              }
                            },
                          );
                        },
                      ),
                SizedBox(width: 8.w),
                Expanded(
                  child: selectedMode == 'order'
                      ? POSMenuItemsGrid(
                          currentMenuItems: currentMenuItems,
                          selectedMenuItem: selectedMenuItem,
                          onMenuItemSelected: onMenuItemSelected,
                        )
                      : BlocBuilder<TableBloc, TableState>(
                          builder: (context, tableState) {
                            final tablesToShow = tableState is TableActive
                                ? tableState.filteredTables
                                : tables;

                            return POSTablesGrid(
                              tables: tablesToShow,
                              selectedTable: selectedTable,
                              onTableSelected: onTableSelected,
                              onAssistRequest: onAssistRequest,
                              onRefresh: onRefresh,
                              onTransfer: onTransfer,
                              onReturn: onReturn,
                              onBalance: onBalance,
                            );
                          },
                        ),
                ),
                SizedBox(width: 8.w)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
