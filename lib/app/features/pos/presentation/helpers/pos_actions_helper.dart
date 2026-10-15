import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/item_choices_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/refund_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/transfert_mobile_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/transfert_modal.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/responsive.dart';

class POSActionsHelper {
  static List<OrderItem> getTableOrders(
      BuildContext context, String tableNumber) {
    if (tableNumber == 'QUICK-ORDER') {
      final orderState = context.read<OrderBloc>().state;
      if (orderState is OrderActive) {
        return orderState.items.values.toList();
      }
      return [];
    }

    final tableState = context.read<TableBloc>().state;
    if (tableState is TableActive) {
      final table = tableState.tables[tableNumber];
      if (table != null && table.orders.isNotEmpty) {
        final allItems = <OrderItem>[];
        for (final order in table.orders) {
          final isOrderPaid =
              order.status == OrderStatus.paid || order.status.name == 'paid';
          for (final posItem in order.items) {
            allItems.add(OrderItem(
              id: posItem.id,
              name: posItem.name,
              quantity: posItem.quantity,
              price: posItem.price,
              extras: posItem.extras,
              notes: posItem.notes,
              isPaid: isOrderPaid,
            ));
          }
        }
        return allItems;
      }
    }
    return [];
  }

  static bool shouldShowAssistBadge(BuildContext context) {
    final assistState = context.read<AssistBloc>().state;
    if (assistState is AssistActive) {
      return assistState.hasPendingRequests;
    }
    return false;
  }

  static void handleAssistRequest(BuildContext context, String tableNumber) {
    final tableState = context.read<TableBloc>().state;
    if (tableState is! TableActive) return;

    final table = tableState.tables[tableNumber];
    if (table == null) return;

    final customerName =
        table.guestCount != null ? 'Table $tableNumber' : 'Guest';
    final timeNote = DateTime.now().toString().substring(11, 16);

    context.read<TableBloc>().add(RequestAssist(tableNumber));
    context.read<AssistBloc>().add(CreateAssistRequest(
          tableNumber: tableNumber,
          customerName: customerName,
          note: timeNote,
        ));
  }

  static void handleRefresh(BuildContext context) {
    context.read<TableBloc>().add(const RefreshTables());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Table status refreshed'),
        backgroundColor: AppColors.blue0066FF,
      ),
    );
  }

  static void handleQuickOrder(BuildContext context) {
    context.read<POSManagerBloc>().add(const ChangeMode('order'));
    context.read<TableBloc>().add(const SelectTable('QUICK-ORDER'));

    // Initialize order session and immediately load catalogue
    context
        .read<OrderBloc>()
        .add(InitializeOrderSession(tableNumber: 'QUICK-ORDER'));
    context.read<OrderBloc>().add(LoadCatalogueMenu());
  }

  static void showRefundSuccessPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.black212121,
        content: Container(
          height: 300.h,
          width: 300.w,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.checkMarkIcon),
              SizedBox(height: 24.h),
              Text(
                'Refund Processed Successfully',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green4CAF50,
                  minimumSize: Size(150.w, 45.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  'OK',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void selectMenuItem(
    BuildContext context,
    String itemId,
    POSCatalogue? catalogue,
    List<MenuItem> fallbackItems,
  ) {
    final orderState = context.read<OrderBloc>().state;
    MenuItem? item;

    if (orderState is OrderActive && orderState.catalogue != null) {
      item = orderState.catalogue!.items[itemId];
    } else {
      item = fallbackItems.firstWhere((item) => item.id == itemId,
          orElse: () => fallbackItems.first);
    }

    if (item == null) return;

    if (item.hasChoices || item.hasOptions) {
      showChoicesBottomSheet(context, item, catalogue);
    } else {
      context.read<OrderBloc>().add(AddItemToOrder(OrderItem(
            id: itemId,
            name: item.name,
            quantity: 1,
            price: item.price,
            extras: [],
            notes: '',
          )));
    }
  }

  static void handleTransfer(BuildContext context) {
    final tableState = context.read<TableBloc>().state;
    if (tableState is! TableActive || tableState.selectedTable == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a table to transfer'),
          backgroundColor: AppColors.redB42B30,
        ),
      );
      return;
    }

    final sourceTableNumber = tableState.selectedTable!;
    final sourceTable = tableState.tables[sourceTableNumber];

    if (sourceTable == null || sourceTable.orders.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selected table has no orders to transfer'),
          backgroundColor: AppColors.redB42B30,
        ),
      );
      return;
    }

    List<String> emptyTables = [];
    tableState.tables.forEach((tableNumber, table) {
      if (table.status == TableStatus.empty &&
          tableNumber != sourceTableNumber) {
        emptyTables.add(tableNumber);
      }
    });

    final tableBloc = context.read<TableBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => BlocProvider.value(
        value: tableBloc,
        child: Responsive.isMobile(context)
            ? TransfertMobileModal(
                sourceTable: sourceTableNumber,
                emptyTables: emptyTables,
                customers: sourceTable.orders.map((order) {
                  return CustomerData(
                    id: order.id,
                    name: 'Customer ${order.id.split('_').last}',
                    avatarUrl:
                        'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                    total: order.total,
                  );
                }).toList(),
                onTransferTable: (destinationTable) {
                  tableBloc.add(TransferTableToTable(
                    sourceTable: sourceTableNumber,
                    destinationTable: destinationTable,
                  ));
                  Navigator.pop(modalContext);
                },
                onTransferCustomers: (destinationTable, customerIds) {
                  tableBloc.add(TransferCustomersToTable(
                    sourceTable: sourceTableNumber,
                    destinationTable: destinationTable,
                    customerIds: customerIds,
                  ));
                  Navigator.pop(modalContext);
                },
              )
            : TransfertModal(
                sourceTable: sourceTableNumber,
                emptyTables: emptyTables,
                customers: sourceTable.orders.map((order) {
                  return CustomerData(
                    id: order.id,
                    name: 'Customer ${order.id.split('_').last}',
                    avatarUrl:
                        'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                    total: order.total,
                  );
                }).toList(),
                onTransferTable: (destinationTable) {
                  tableBloc.add(TransferTableToTable(
                    sourceTable: sourceTableNumber,
                    destinationTable: destinationTable,
                  ));
                  Navigator.pop(modalContext);
                },
                onTransferCustomers: (destinationTable, customerIds) {
                  tableBloc.add(TransferCustomersToTable(
                    sourceTable: sourceTableNumber,
                    destinationTable: destinationTable,
                    customerIds: customerIds,
                  ));
                  Navigator.pop(modalContext);
                },
              ),
      ),
    );
  }

  static void handleReturn(BuildContext context) {
    final tableState = context.read<TableBloc>().state;
    if (tableState is! TableActive || tableState.selectedTable == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a table to process return'),
          backgroundColor: AppColors.redB42B30,
        ),
      );
      return;
    }

    final tableOrders = getTableOrders(context, tableState.selectedTable!);
    if (tableOrders.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selected table has no orders'),
          backgroundColor: AppColors.redB42B30,
        ),
      );
      return;
    }

    final posManagerBloc = context.read<POSManagerBloc>();
    final tableBloc = context.read<TableBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: posManagerBloc),
          BlocProvider.value(value: tableBloc),
        ],
        child: RefundModal(
          tableNumber: tableState.selectedTable!,
          orderItems: tableOrders,
          onConfirm: (selectedItems, reason) {
            final hasPaidItems = selectedItems.any((item) => item.isPaid);

            if (hasPaidItems) {
              posManagerBloc.add(InitializePaymentFlow(
                tableNumber: tableState.selectedTable,
                orderItems: Map.fromEntries(selectedItems
                    .asMap()
                    .entries
                    .map((e) => MapEntry('item_${e.key}', e.value))),
                isRefundMode: true,
                refundItems: selectedItems,
                refundReason: reason,
              ));
              Navigator.pop(modalContext);
              posManagerBloc.add(const ChangeMode('refund'));
            } else {
              Navigator.pop(modalContext);
              showRefundSuccessPopup(modalContext);
            }
          },
        ),
      ),
    );
  }

  static void showChoicesBottomSheet(
    BuildContext context,
    MenuItem item,
    POSCatalogue? catalogue,
  ) {
    final orderState = context.read<OrderBloc>().state;
    POSCatalogue? activeCatalogue;

    if (orderState is OrderActive && orderState.catalogue != null) {
      activeCatalogue = orderState.catalogue;
    } else {
      activeCatalogue = catalogue;
    }

    if (activeCatalogue == null) return;

    final orderBloc = context.read<OrderBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => BlocProvider.value(
        value: orderBloc,
        child: ItemChoicesModal(
          menuItem: item,
          catalogue: activeCatalogue!,
          onConfirm: (menuItem, selectedChoices) {
            Navigator.pop(modalContext);
            final extras =
                selectedChoices.map((choice) => choice.name).toList();
            final itemId = '${menuItem.id}_${extras.join('_')}';
            final orderItem = OrderItem(
              id: itemId,
              name: menuItem.name,
              quantity: 1,
              price: menuItem.price,
              extras: extras,
              notes: '',
            );
            orderBloc.add(AddItemToOrder(orderItem));
          },
          onCancel: () => Navigator.pop(modalContext),
        ),
      ),
    );
  }
}
