import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/pos_actions_helper.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_content_grid.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_order_status_panel.dart';
import 'package:srp/config/colors/app_colors.dart';

class POSMainContentContainer extends StatefulWidget {
  final POSCatalogue? catalogue;
  final String? selectedCategory;
  final List<MenuItem> currentMenuItems;
  final String? selectedMenuItem;
  final VoidCallback? onNavigateToBalance;
  final Function(String) onMenuItemSelected;

  const POSMainContentContainer({
    super.key,
    this.catalogue,
    this.selectedCategory,
    this.currentMenuItems = const [],
    this.selectedMenuItem,
    this.onNavigateToBalance,
    required this.onMenuItemSelected,
  });

  @override
  State<POSMainContentContainer> createState() =>
      _POSMainContentContainerState();
}

class _POSMainContentContainerState extends State<POSMainContentContainer> {
  String? _expandedTile;
  Map<String, List<bool>> _selectionStates = {};

  @override
  void initState() {
    super.initState();
    _initializeSelectionStates();
  }

  void _initializeSelectionStates() {
    _selectionStates = {
      'New Orders': List.filled(4, false),
      'Accepted': List.filled(2, false),
      'Being Prepared': List.filled(3, false),
      'Ready': List.filled(2, false),
      'Paid': List.filled(3, false),
      'Canceled': List.filled(1, false),
      'Assist Requests': List.filled(2, false),
    };
  }

  void _toggleExpansion(String tileTitle) {
    setState(() {
      _expandedTile = _expandedTile == tileTitle ? null : tileTitle;
    });
  }

  void _toggleSelectAll(String sectionTitle) {
    setState(() {
      bool allSelected =
          _selectionStates[sectionTitle]!.every((selected) => selected);
      _selectionStates[sectionTitle] =
          List.filled(_selectionStates[sectionTitle]!.length, !allSelected);
    });
  }

  void _toggleItemSelection(String sectionTitle, int index) {
    setState(() {
      _selectionStates[sectionTitle]![index] =
          !_selectionStates[sectionTitle]![index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<POSManagerBloc, POSManagerState>(
      builder: (context, managerState) {
        if (managerState is! POSManagerActive) {
          return const Center(child: CircularProgressIndicator());
        }

        return Row(
          children: [
            Expanded(
              child: BlocBuilder<TableBloc, TableState>(
                builder: (context, tableState) {
                  return BlocBuilder<OrderBloc, OrderState>(
                    builder: (context, orderState) {
                      if (tableState is TableActive) {
                        // Ensure OrderBloc is active and catalogue is loaded when in order mode
                        if (managerState.mode == 'order') {
                          if (orderState is! OrderActive) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              context.read<OrderBloc>().add(
                                InitializeOrderSession(
                                  tableNumber: tableState.selectedTable,
                                ),
                              );
                              context.read<OrderBloc>().add(LoadCatalogueMenu());
                            });
                          } else if (orderState.catalogue == null) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              context.read<OrderBloc>().add(LoadCatalogueMenu());
                            });
                          }
                        }

                        // Use OrderBloc state when available, otherwise fall back to widget values
                        final orderData = orderState is OrderActive ? orderState : null;
                        final catalogue = orderData?.catalogue ?? widget.catalogue;
                        final selectedCategory = orderData?.selectedCategory ?? widget.selectedCategory;
                        final currentMenuItems = orderData?.currentMenuItems ?? widget.currentMenuItems;
                        final selectedMenuItem = orderData?.selectedMenuItem ?? widget.selectedMenuItem;

                        return POSContentGrid(
                          selectedMode: managerState.mode,
                          catalogue: catalogue,
                          selectedCategory: selectedCategory,
                          currentMenuItems: currentMenuItems,
                          tables: tableState.filteredTables,
                          selectedTable: tableState.selectedTable,
                          selectedMenuItem: selectedMenuItem,
                          onCategoryChanged: (categoryId) {
                            // Ensure OrderBloc is active before selecting category
                            final currentOrderState = context.read<OrderBloc>().state;
                            if (currentOrderState is! OrderActive) {
                              context.read<OrderBloc>().add(
                                InitializeOrderSession(
                                  tableNumber: tableState.selectedTable,
                                ),
                              );
                              context.read<OrderBloc>().add(LoadCatalogueMenu());
                              // Wait for catalogue to load before selecting category
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                context.read<OrderBloc>().add(SelectCategory(categoryId));
                              });
                            } else {
                              context.read<OrderBloc>().add(SelectCategory(categoryId));
                            }
                          },
                          onTableSelected: (tableNumber) {
                            context
                                .read<POSManagerBloc>()
                                .add(SelectTableForOrder(tableNumber));
                          },
                          onMenuItemSelected: (itemId) {
                            context
                                .read<OrderBloc>()
                                .add(SelectMenuItem(itemId));
                            POSActionsHelper.selectMenuItem(
                              context,
                              itemId,
                              widget.catalogue,
                              widget.currentMenuItems,
                            );
                          },
                          onAssistRequest: (tableNumber) {
                            POSActionsHelper.handleAssistRequest(
                                context, tableNumber);
                          },
                          onRefresh: () {
                            POSActionsHelper.handleRefresh(context);
                          },
                          onTransfer: () {
                            POSActionsHelper.handleTransfer(context);
                          },
                          onReturn: () {
                            POSActionsHelper.handleReturn(context);
                          },
                          onBalance: () => widget.onNavigateToBalance?.call(),
                          onQuickOrder: () {
                            POSActionsHelper.handleQuickOrder(context);
                          },
                        );
                      }
                      return const Center(child: CircularProgressIndicator());
                    },
                  );
                },
              ),
            ),
            BlocBuilder<TableBloc, TableState>(
              builder: (context, tableState) {
                return BlocBuilder<OrderBloc, OrderState>(
                  builder: (context, orderState) {
                    final selectedTable = tableState is TableActive
                        ? tableState.selectedTable
                        : null;
                    final currentOrderItems = orderState is OrderActive
                        ? orderState.items
                        : <String, OrderItem>{};

                    return POSOrderStatusPanel(
                      selectedMode: managerState.mode,
                      selectedTable: selectedTable,
                      selectionStates: _selectionStates,
                      expandedTile: _expandedTile,
                      onToggleExpansion: _toggleExpansion,
                      onToggleItemSelection: _toggleItemSelection,
                      onToggleSelectAll: _toggleSelectAll,
                      currentOrderItems: currentOrderItems,
                      onRemoveOrderItem: (itemId) {
                        context
                            .read<OrderBloc>()
                            .add(RemoveItemFromOrder(itemId));
                      },
                      onUpdateOrderItem: (updatedItem) {
                        context.read<OrderBloc>().add(UpdateOrderItem(
                              itemId: updatedItem.id,
                              updatedItem: updatedItem,
                            ));
                      },
                      onConfirmOrder: () {
                        final orderState = context.read<OrderBloc>().state;
                        if (orderState is OrderActive) {
                          context.read<POSManagerBloc>().add(CompleteOrder(
                                tableNumber: orderState.tableNumber,
                                items: orderState.items,
                              ));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order confirmed successfully!'),
                              backgroundColor: AppColors.green4CAF50,
                            ),
                          );
                        }
                      },
                      onConfirmQuickOrder: () {
                        final orderState = context.read<OrderBloc>().state;
                        if (orderState is OrderActive &&
                            orderState.items.isNotEmpty) {
                          context.read<OrderBloc>().add(ConfirmOrder());
                          context
                              .read<POSManagerBloc>()
                              .add(InitializePaymentFlow(
                                tableNumber: 'QUICK-ORDER',
                                orderItems: orderState.items,
                              ));
                          context
                              .read<POSManagerBloc>()
                              .add(const ChangeMode('payment'));
                        }
                      },
                      onCancelOrder: () {
                        context
                            .read<POSManagerBloc>()
                            .add(const CancelOrderFlow());
                      },
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}
