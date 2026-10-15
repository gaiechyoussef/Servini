import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_status_expansion_tile.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_item_tile.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_item_card.dart';
import 'package:srp/core/widgets/dashed_separator.dart';

class POSPanelContent extends StatelessWidget {
  final String selectedMode;
  final String? selectedTable;
  final Map<String, List<bool>> selectionStates;
  final String? expandedTile;
  final Function(String) onToggleExpansion;
  final Function(String, int) onToggleItemSelection;
  final Function(String) onToggleSelectAll;
  final Map<String, OrderItem> currentOrderItems;
  final Function(String) onRemoveOrderItem;
  final Function(OrderItem) onUpdateOrderItem;
  final Function() onConfirmOrder;
  final Function() onConfirmQuickOrder;
  final Function() onCancelOrder;

  const POSPanelContent({
    super.key,
    required this.selectedMode,
    this.selectedTable,
    required this.selectionStates,
    this.expandedTile,
    required this.onToggleExpansion,
    required this.onToggleItemSelection,
    required this.onToggleSelectAll,
    required this.currentOrderItems,
    required this.onRemoveOrderItem,
    required this.onUpdateOrderItem,
    required this.onConfirmOrder,
    required this.onConfirmQuickOrder,
    required this.onCancelOrder,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedMode == 'order') {
      return _buildOrderModeContent(context);
    }

    if (selectedTable == null) {
      return _buildNoTableSelectedState(context);
    }

    if (selectedMode == 'assist') {
      return _buildAssistState(context);
    }

    if (_isTableEmpty(selectedTable!)) {
      return _buildNoOrdersState(context);
    }

    return _buildOrdersState(context);
  }

  Widget _buildOrderModeContent(BuildContext context) {
    final isQuickOrder = selectedTable == 'QUICK-ORDER';

    return Column(
      children: [
        Expanded(
          child: currentOrderItems.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        color: AppColors.whiteColor.withOpacity(0.5),
                        size: 48.sp,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        isQuickOrder
                            ? 'No items added to quick order yet'
                            : 'No items added yet',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.whiteColor.withOpacity(0.7),
                            ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: currentOrderItems.length,
                  itemBuilder: (context, index) {
                    final item = currentOrderItems.values.elementAt(index);
                    return OrderItemCard(
                      item: item,
                      onRemove: () => onRemoveOrderItem(item.id),
                      onUpdate: (updatedItem) => onUpdateOrderItem(updatedItem),
                    );
                  },
                ),
        ),

        if (currentOrderItems.isNotEmpty)
          Container(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                DashedSeparator(
                  color: AppColors.whiteColor,
                  height: 1.h,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        '${_calculateTotal().toStringAsFixed(1)} DT',
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onCancelOrder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.redB42B30,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (isQuickOrder) {
                            onConfirmQuickOrder();
                          } else {
                            onConfirmOrder();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.green4CAF50,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                        ),
                        child: Text(isQuickOrder ? 'Next' : 'Confirm'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildNoTableSelectedState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.table_restaurant_outlined,
            color: AppColors.whiteColor.withOpacity(0.5),
            size: 48.sp,
          ),
          SizedBox(height: 16.h),
          Text(
            'No table selected',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor.withOpacity(0.7),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoOrdersState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ThemedSvg(AppImages.noOrdersPos),
          SizedBox(height: 16.h),
          Text(
            'No orders yet',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor.withOpacity(0.7),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersState(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          OrderStatusExpansionTile(
            title: 'New Orders',
            count: 4,
            color: AppColors.blue0066FF,
            icon: Icons.send,
            status: UIOrderStatus.newOrders,
            isExpanded: expandedTile == 'New Orders',
            onToggle: () => onToggleExpansion('New Orders'),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildSelectAllCheckbox('New Orders', context),
                ],
              ),
              SizedBox(height: 8.h),
              OrderItemTile(
                customerName: 'Ahmed Ben Ali',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'pizza-margherita-1',
                    name: 'Pizza Margherita',
                    quantity: 2,
                    price: 18.0,
                    extras: ['Extra Cheese', 'Olives'],
                  ),
                  OrderItem(
                    id: 'coca-cola-1',
                    name: 'Coca Cola',
                    quantity: 2,
                    price: 3.0,
                  ),
                ],
                total: 42.0,
                note: 'Please make it extra crispy',
                isSelected: selectionStates['New Orders']![0],
                onSelect: () => onToggleItemSelection('New Orders', 0),
              ),
            ],
          ),
          OrderStatusExpansionTile(
            title: 'Accepted',
            count: 2,
            color: AppColors.whiteColor,
            icon: Icons.check_circle,
            status: UIOrderStatus.accepted,
            isExpanded: expandedTile == 'Accepted',
            onToggle: () => onToggleExpansion('Accepted'),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildSelectAllCheckbox('Accepted', context),
                ],
              ),
              SizedBox(height: 8.h),
              OrderItemTile(
                customerName: 'Mohamed Amine',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'burger-classic-1',
                    name: 'Burger Classic',
                    quantity: 1,
                    price: 20.0,
                    extras: ['Extra Bacon'],
                  ),
                  OrderItem(
                    id: 'fries-1',
                    name: 'French Fries',
                    quantity: 1,
                    price: 8.0,
                  ),
                ],
                total: 28.0,
                note: 'Medium rare burger',
                isSelected: selectionStates['Accepted']![0],
                onSelect: () => onToggleItemSelection('Accepted', 0),
              ),
              OrderItemTile(
                customerName: 'Aicha Mansouri',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'chicken-grill-1',
                    name: 'Grilled Chicken',
                    quantity: 1,
                    price: 22.0,
                  ),
                ],
                total: 22.0,
                note: 'Well done',
                isSelected: selectionStates['Accepted']![1],
                onSelect: () => onToggleItemSelection('Accepted', 1),
              ),
            ],
          ),

          OrderStatusExpansionTile(
            title: 'Being Prepared',
            count: 3,
            color: AppColors.orangeFF9800,
            icon: Icons.restaurant,
            status: UIOrderStatus.beingPrepared,
            isExpanded: expandedTile == 'Being Prepared',
            onToggle: () => onToggleExpansion('Being Prepared'),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildSelectAllCheckbox('Being Prepared', context),
                ],
              ),
              SizedBox(height: 8.h),
              OrderItemTile(
                customerName: 'Karim Ben Salem',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'pizza-pepperoni-1',
                    name: 'Pizza Pepperoni',
                    quantity: 1,
                    price: 20.0,
                  ),
                  OrderItem(
                    id: 'beer-1',
                    name: 'Beer',
                    quantity: 2,
                    price: 5.0,
                  ),
                ],
                total: 30.0,
                note: 'Extra spicy',
                isSelected: selectionStates['Being Prepared']![0],
                onSelect: () => onToggleItemSelection('Being Prepared', 0),
              ),
              OrderItemTile(
                customerName: 'Nour Ben Ali',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'lasagna-1',
                    name: 'Lasagna',
                    quantity: 1,
                    price: 18.0,
                  ),
                ],
                total: 18.0,
                note: 'Extra cheese',
                isSelected: selectionStates['Being Prepared']![1],
                onSelect: () => onToggleItemSelection('Being Prepared', 1),
              ),
              OrderItemTile(
                customerName: 'Omar Khelil',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'steak-1',
                    name: 'Steak',
                    quantity: 1,
                    price: 35.0,
                    extras: ['Mushroom Sauce'],
                  ),
                  OrderItem(
                    id: 'wine-1',
                    name: 'Red Wine',
                    quantity: 1,
                    price: 15.0,
                  ),
                ],
                total: 50.0,
                note: 'Medium rare',
                isSelected: selectionStates['Being Prepared']![2],
                onSelect: () => onToggleItemSelection('Being Prepared', 2),
              ),
            ],
          ),

          OrderStatusExpansionTile(
            title: 'Ready',
            count: 2,
            color: AppColors.orangeFF4500,
            icon: Icons.restaurant_menu,
            status: UIOrderStatus.ready,
            isExpanded: expandedTile == 'Ready',
            onToggle: () => onToggleExpansion('Ready'),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildSelectAllCheckbox('Ready', context),
                ],
              ),
              SizedBox(height: 8.h),
              OrderItemTile(
                customerName: 'Salma Trabelsi',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'pizza-quattro-1',
                    name: 'Pizza Quattro Stagioni',
                    quantity: 1,
                    price: 25.0,
                  ),
                  OrderItem(
                    id: 'tiramisu-1',
                    name: 'Tiramisu',
                    quantity: 1,
                    price: 8.0,
                  ),
                ],
                total: 33.0,
                note: 'For delivery',
                isSelected: selectionStates['Ready']![0],
                onSelect: () => onToggleItemSelection('Ready', 0),
              ),
              OrderItemTile(
                customerName: 'Hassan Mansouri',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'pasta-bolognese-1',
                    name: 'Pasta Bolognese',
                    quantity: 1,
                    price: 16.0,
                  ),
                ],
                total: 16.0,
                note: 'Takeaway',
                isSelected: selectionStates['Ready']![1],
                onSelect: () => onToggleItemSelection('Ready', 1),
              ),
            ],
          ),

          OrderStatusExpansionTile(
            title: 'Paid',
            count: 3,
            color: AppColors.green3E9353,
            icon: Icons.payment,
            status: UIOrderStatus.paid,
            isExpanded: expandedTile == 'Paid',
            onToggle: () => onToggleExpansion('Paid'),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildSelectAllCheckbox('Paid', context),
                ],
              ),
              SizedBox(height: 8.h),
              OrderItemTile(
                customerName: 'Rania Ben Ali',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'pizza-margherita-2',
                    name: 'Pizza Margherita',
                    quantity: 1,
                    price: 18.0,
                  ),
                  OrderItem(
                    id: 'coca-cola-2',
                    name: 'Coca Cola',
                    quantity: 1,
                    price: 3.0,
                  ),
                ],
                total: 21.0,
                note: 'Paid by card',
                isSelected: selectionStates['Paid']![0],
                onSelect: () => onToggleItemSelection('Paid', 0),
              ),
              OrderItemTile(
                customerName: 'Tarek Khelil',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'chicken-wings-1',
                    name: 'Chicken Wings',
                    quantity: 12,
                    price: 15.0,
                    extras: ['BBQ Sauce'],
                  ),
                  OrderItem(
                    id: 'beer-2',
                    name: 'Beer',
                    quantity: 3,
                    price: 5.0,
                  ),
                ],
                total: 30.0,
                note: 'Paid in cash',
                isSelected: selectionStates['Paid']![1],
                onSelect: () => onToggleItemSelection('Paid', 1),
              ),
              OrderItemTile(
                customerName: 'Lina Ben Salem',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'salad-greek-1',
                    name: 'Greek Salad',
                    quantity: 1,
                    price: 14.0,
                  ),
                  OrderItem(
                    id: 'smoothie-1',
                    name: 'Fruit Smoothie',
                    quantity: 1,
                    price: 6.0,
                  ),
                ],
                total: 20.0,
                note: 'Paid by transfer',
                isSelected: selectionStates['Paid']![2],
                onSelect: () => onToggleItemSelection('Paid', 2),
              ),
            ],
          ),

          OrderStatusExpansionTile(
            title: 'Canceled',
            count: 1,
            color: AppColors.redB7001A,
            icon: Icons.cancel,
            status: UIOrderStatus.canceled,
            isExpanded: expandedTile == 'Canceled',
            onToggle: () => onToggleExpansion('Canceled'),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildSelectAllCheckbox('Canceled', context),
                ],
              ),
              SizedBox(height: 8.h),
              OrderItemTile(
                customerName: 'Zied Trabelsi',
                avatarUrl:
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                items: [
                  OrderItem(
                    id: 'pizza-hawaiian-1',
                    name: 'Pizza Hawaiian',
                    quantity: 1,
                    price: 22.0,
                  ),
                ],
                total: 22.0,
                note: 'Customer canceled - out of ingredients',
                isSelected: selectionStates['Canceled']![0],
                onSelect: () => onToggleItemSelection('Canceled', 0),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAssistState(BuildContext context) {
    return BlocBuilder<AssistBloc, AssistState>(
      builder: (context, assistState) {
        if (assistState is! AssistActive) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final pendingRequests = assistState.pendingRequests;

        return SingleChildScrollView(
          child: Column(
            children: [
              if (pendingRequests.isEmpty)
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(32.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppColors.green4CAF50,
                          size: 64.sp,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'No pending assist requests',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: AppColors.whiteColor.withOpacity(0.7),
                                fontSize: 16.sp,
                              ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                OrderStatusExpansionTile(
                  title: 'Assist Requests',
                  count: pendingRequests.length,
                  color: AppColors.redB42B30,
                  icon: Icons.help,
                  status: UIOrderStatus.canceled,
                  isExpanded: expandedTile == 'Assist Requests',
                  onToggle: () => onToggleExpansion('Assist Requests'),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _buildSelectAllCheckbox('Assist Requests', context),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    ...pendingRequests.asMap().entries.map((entry) {
                      final index = entry.key;
                      final request = entry.value;
                      return Column(
                        children: [
                          OrderItemTile(
                            customerName: request.customerName,
                            avatarUrl: request.avatarUrl,
                            items: const [],
                            total: 0.0,
                            note: request.note,
                            isSelected: selectionStates['Assist Requests']
                                    ?[index] ??
                                false,
                            onSelect: () =>
                                onToggleItemSelection('Assist Requests', index),
                            onDone: () {
                              context.read<AssistBloc>().add(
                                    CompleteAssistRequest(request.id),
                                  );
                            },
                          ),
                          SizedBox(height: 8.h),
                        ],
                      );
                    }),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSelectAllCheckbox(String sectionTitle, BuildContext context) {
    bool allSelected =
        selectionStates[sectionTitle]!.every((selected) => selected);

    return GestureDetector(
      onTap: () => onToggleSelectAll(sectionTitle),
      child: Row(
        children: [
          Text(
            'Select All',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline),
          ),
          SizedBox(width: 8.w),
          Icon(
            allSelected ? Icons.check_box : Icons.check_box_outline_blank,
            color: AppColors.green4CAF50,
            size: 25.sp,
          ),
        ],
      ),
    );
  }

  double _calculateTotal() {
    return currentOrderItems.values
        .fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  bool _isTableEmpty(String tableNumber) {
    if (tableNumber == 'QUICK-ORDER') {
      return false;
    }
    return false;
  }
}
