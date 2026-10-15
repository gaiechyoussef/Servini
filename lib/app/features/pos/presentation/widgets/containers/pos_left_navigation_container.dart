import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/pos_actions_helper.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_left_navigation.dart';

class POSLeftNavigationContainer extends StatelessWidget {
  final VoidCallback? onNavigateToBalance;

  const POSLeftNavigationContainer({
    super.key,
    this.onNavigateToBalance,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        return BlocBuilder<OrderBloc, OrderState>(
          builder: (context, orderState) {
            final selectedTable =
                tableState is TableActive ? tableState.selectedTable : null;

            List<OrderItem> tableOrders = [];
            if (selectedTable == 'QUICK-ORDER') {
              if (orderState is OrderActive) {
                tableOrders = orderState.items.values.toList();
              }
            } else if (selectedTable != null && tableState is TableActive) {
              final table = tableState.tables[selectedTable];
              if (table != null && table.orders.isNotEmpty) {
                tableOrders =
                    POSActionsHelper.getTableOrders(context, selectedTable);
              }
            }

            return BlocBuilder<POSManagerBloc, POSManagerState>(
              builder: (context, managerState) {
                if (managerState is! POSManagerActive) {
                  return const SizedBox.shrink();
                }

                return POSLeftNavigation(
                  selectedMode: managerState.mode,
                  selectedTable: selectedTable,
                  selectedTableForPayment:
                      managerState.selectedTableForPayment ?? selectedTable,
                  tableOrders: tableOrders,
                  shouldShowAssistBadge:
                      POSActionsHelper.shouldShowAssistBadge(context),
                  onModeChanged: (mode) {
                    context.read<POSManagerBloc>().add(ChangeMode(mode));
                  },
                  onNavigateToBalance: onNavigateToBalance,
                );
              },
            );
          },
        );
      },
    );
  }
}
