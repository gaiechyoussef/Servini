import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/kds/domain/order_entity.dart';
import 'package:srp/app/features/kds/view/widgets/order_card_widget.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/generated/l10n.dart';

class KdsDetailsView extends StatefulWidget {
  const KdsDetailsView({super.key});

  @override
  State<KdsDetailsView> createState() => _KdsDetailsViewState();
}

enum OrderFilter {
  all,
  priority,
  inProgress,
  newOrders,
}

class _KdsDetailsViewState extends State<KdsDetailsView> {
  bool _isAdvancedMode = false;
  late List<OrderEntity> _orders;
  Timer? _timer;
  int _currentTimerSeconds = 0;
  int _totalOrderTimeSeconds = 0;
  OrderEntity? _activeOrder;
  OrderFilter _selectedFilter = OrderFilter.all;

  @override
  void initState() {
    super.initState();
    _initializeOrders();
    _startFirstOrderTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _activeOrder = null;
    super.dispose();
  }

  List<OrderEntity> get _filteredOrders {
    List<OrderEntity> filtered;
    switch (_selectedFilter) {
      case OrderFilter.all:
        filtered = _orders;
        break;
      case OrderFilter.priority:
        filtered = _orders
            .where((order) => order.status == OrderStatus.ready)
            .toList();
        break;
      case OrderFilter.inProgress:
        filtered = _orders
            .where((order) => order.status == OrderStatus.inProgress)
            .toList();
        break;
      case OrderFilter.newOrders:
        filtered = _orders
            .where((order) => order.status == OrderStatus.pending)
            .toList();
        break;
    }

    if (_isAdvancedMode) {
      return filtered;
    } else {
      return filtered;
    }
  }

  Map<FoodCategory, List<OrderEntity>> get _ordersByCategory {
    final filtered = _filteredOrders;
    final Map<FoodCategory, List<OrderEntity>> grouped = {};

    for (final order in filtered) {
      if (!grouped.containsKey(order.category)) {
        grouped[order.category] = [];
      }
      grouped[order.category]!.add(order);
    }

    return grouped;
  }

  int get _allOrdersCount => _orders.length;
  int get _priorityOrdersCount =>
      _orders.where((order) => order.status == OrderStatus.ready).length;
  int get _inProgressOrdersCount =>
      _orders.where((order) => order.status == OrderStatus.inProgress).length;
  int get _newOrdersCount =>
      _orders.where((order) => order.status == OrderStatus.pending).length;

  void _initializeOrders() {
    _orders = [
      OrderEntity(
        id: '1',
        tableName: 'Table T-01',
        orderType: 'Sur place',
        orderNumber: '30',
        orderTime: '05:30 PM',
        totalItems: 4,
        technicalSheetsAvailable: 2,
        timeElapsed: '10 min',
        status: OrderStatus.ready,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 10,
        category: FoodCategory.pizza,
        isUrgent: false,
        staffAvatar: 'assets/images/ic_avatar.png',
        items: [
          OrderItemEntity(
            id: '1',
            name: 'Pizza Thon',
            quantity: 2,
            isCompleted: false,
            preparationTime: '4Min',
            modifiers: ['Sauce Rouge'],
            hasInfo: false,
            preparationTimeMinutes: 4,
            isTimerComplete: false,
          ),
          OrderItemEntity(
            id: '2',
            name: 'Burger au poulet',
            quantity: 1,
            isCompleted: false,
            preparationTime: '6Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 6,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '2',
        tableName: 'Table T-09',
        orderType: 'Takeaway',
        orderNumber: '31',
        orderTime: '05:40 PM',
        totalItems: 2,
        technicalSheetsAvailable: 1,
        timeElapsed: '12 min',
        status: OrderStatus.ready,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 12,
        category: FoodCategory.burger,
        isUrgent: false,
        items: [
          OrderItemEntity(
            id: '5',
            name: 'Burger au poulet',
            quantity: 1,
            isCompleted: false,
            preparationTime: '8Min',
            modifiers: [],
            hasInfo: false,
            preparationTimeMinutes: 8,
            isTimerComplete: false,
          ),
          OrderItemEntity(
            id: '6',
            name: 'Burger escalope',
            quantity: 1,
            isCompleted: false,
            preparationTime: '4Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 4,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '3',
        tableName: 'Table T-03',
        orderType: 'Sur place',
        orderNumber: '32',
        orderTime: '5:45 PM',
        totalItems: 2,
        technicalSheetsAvailable: 0,
        timeElapsed: '20 min',
        status: OrderStatus.inProgress,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 20,
        category: FoodCategory.pasta,
        isUrgent: false,
        items: [
          OrderItemEntity(
            id: '7',
            name: 'Crêpe au Nutella',
            quantity: 1,
            isCompleted: false,
            preparationTime: '15Min',
            modifiers: [],
            hasInfo: false,
            preparationTimeMinutes: 15,
            isTimerComplete: false,
          ),
          OrderItemEntity(
            id: '8',
            name: 'Cheesecake au citron',
            quantity: 2,
            isCompleted: false,
            preparationTime: '5Min',
            modifiers: [],
            hasInfo: false,
            preparationTimeMinutes: 5,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '4',
        tableName: 'Non Table',
        orderType: 'Sur place',
        orderNumber: '33',
        orderTime: '5:46 PM',
        totalItems: 1,
        technicalSheetsAvailable: 0,
        timeElapsed: '15 min',
        status: OrderStatus.inProgress,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 15,
        category: FoodCategory.tacos,
        isUrgent: true,
        items: [
          OrderItemEntity(
            id: '9',
            name: 'Sandwich Poulet',
            quantity: 1,
            isCompleted: false,
            preparationTime: '15Min',
            modifiers: [],
            hasInfo: false,
            preparationTimeMinutes: 15,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '5',
        tableName: 'Table T-13',
        orderType: 'Sur place',
        orderNumber: '34',
        orderTime: '05:49 PM',
        totalItems: 2,
        technicalSheetsAvailable: 2,
        timeElapsed: '15 min',
        status: OrderStatus.pending,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 15,
        category: FoodCategory.burger,
        isUrgent: false,
        items: [
          OrderItemEntity(
            id: '10',
            name: 'Burger au escalope',
            quantity: 1,
            isCompleted: false,
            preparationTime: '8Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 8,
            isTimerComplete: false,
          ),
          OrderItemEntity(
            id: '11',
            name: 'Burger au poulet',
            quantity: 1,
            isCompleted: false,
            preparationTime: '7Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 7,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '6',
        tableName: 'Table T-12',
        orderType: 'Sur place',
        orderNumber: '35',
        orderTime: '05:59 PM',
        totalItems: 1,
        technicalSheetsAvailable: 1,
        timeElapsed: '30 min',
        status: OrderStatus.pending,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 30,
        category: FoodCategory.pasta,
        isUrgent: false,
        items: [
          OrderItemEntity(
            id: '12',
            name: 'Spaghetti au Caviar',
            quantity: 1,
            isCompleted: false,
            preparationTime: '30Min',
            modifiers: ['Sans Épices'],
            hasInfo: false,
            preparationTimeMinutes: 30,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '7',
        tableName: 'Table T-13',
        orderType: 'Sur place',
        orderNumber: '34',
        orderTime: '05:49 PM',
        totalItems: 2,
        technicalSheetsAvailable: 2,
        timeElapsed: '15 min',
        status: OrderStatus.pending,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 15,
        category: FoodCategory.burger,
        isUrgent: false,
        items: [
          OrderItemEntity(
            id: '13',
            name: 'Burger au escalope',
            quantity: 1,
            isCompleted: false,
            preparationTime: '8Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 8,
            isTimerComplete: false,
          ),
          OrderItemEntity(
            id: '14',
            name: 'Burger au poulet',
            quantity: 1,
            isCompleted: false,
            preparationTime: '7Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 7,
            isTimerComplete: false,
          ),
        ],
      ),
      OrderEntity(
        id: '8',
        tableName: 'Table T-13',
        orderType: 'Sur place',
        orderNumber: '34',
        orderTime: '05:49 PM',
        totalItems: 2,
        technicalSheetsAvailable: 2,
        timeElapsed: '15 min',
        status: OrderStatus.pending,
        isTimerActive: false,
        isTimerComplete: false,
        preparationTimeMinutes: 15,
        category: FoodCategory.burger,
        isUrgent: false,
        items: [
          OrderItemEntity(
            id: '15',
            name: 'Burger au escalope',
            quantity: 1,
            isCompleted: false,
            preparationTime: '8Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 8,
            isTimerComplete: false,
          ),
          OrderItemEntity(
            id: '16',
            name: 'Burger au poulet',
            quantity: 1,
            isCompleted: false,
            preparationTime: '7Min',
            modifiers: ['Spicy'],
            hasInfo: false,
            preparationTimeMinutes: 7,
            isTimerComplete: false,
          ),
        ],
      ),
    ];
  }

  void _startFirstOrderTimer() {
    // Find the first order that should start timing
    final firstOrder = _orders.firstWhere(
      (order) => order.status == OrderStatus.ready && !order.isTimerComplete,
      orElse: () => _orders.first,
    );

    if (firstOrder.preparationTimeMinutes > 0) {
      _startTimerForOrder(firstOrder);
    }
  }

  void _startTimerForOrder(OrderEntity order) {
    _timer?.cancel();

    // DEMO MODE: Use seconds directly instead of minutes
    // Calculate total order time (sum of all item preparation times)
    _totalOrderTimeSeconds = order.items.fold(
      0,
      (sum, item) =>
          sum + item.preparationTimeMinutes, // Using seconds for demo
    );

    // Start countdown from total time
    _currentTimerSeconds = _totalOrderTimeSeconds;
    _activeOrder = order;

    setState(() {
      order.isTimerActive = true;
      order.isTimerComplete = false;

      // Reset all items to not completed
      for (var item in order.items) {
        item.isCompleted = false;
        item.isTimerComplete = false;
      }
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_currentTimerSeconds > 0) {
          _currentTimerSeconds--;

          // Calculate elapsed time from total
          int elapsedSeconds = _totalOrderTimeSeconds - _currentTimerSeconds;

          // Update the order's time display (countdown) - showing seconds for demo
          if (_activeOrder != null && _activeOrder!.id == order.id) {
            _activeOrder!.timeElapsed = '$_currentTimerSeconds sec';

            // Calculate cumulative time for sequential item completion
            int cumulativeTime = 0;
            for (var item in _activeOrder!.items) {
              cumulativeTime += item.preparationTimeMinutes;

              // Only mark item complete if elapsed time reaches its cumulative time
              // and it hasn't been completed yet
              if (!item.isTimerComplete && elapsedSeconds >= cumulativeTime) {
                item.isCompleted = true;
                item.isTimerComplete = true;
              }
            }
          }
        } else {
          // Timer reached zero - all items complete
          if (_activeOrder != null) {
            _activeOrder!.isTimerComplete = true;
            _activeOrder!.isTimerActive = false;
            _activeOrder!.timeElapsed = '0 sec';

            // Mark all remaining items as complete
            for (var item in _activeOrder!.items) {
              item.isCompleted = true;
              item.isTimerComplete = true;
            }
          }
          timer.cancel();
        }
      });
    });
  }

  void _startNextOrderTimer() {
    // Find the next order to start timing based on the display order
    final filteredOrders = _filteredOrders;

    // Find the next order that hasn't completed its timer yet
    final nextOrder = filteredOrders.firstWhere(
      (order) => !order.isTimerComplete && !order.isTimerActive,
      orElse: () =>
          filteredOrders.isNotEmpty ? filteredOrders.first : _orders.first,
    );

    if (nextOrder.preparationTimeMinutes > 0 && !nextOrder.isTimerComplete) {
      _startTimerForOrder(nextOrder);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilterBar(),
            16.h.verticalSpace,
            Expanded(
              child: _isAdvancedMode
                  ? _buildAdvancedModeView()
                  : _buildNormalModeView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNormalModeView() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1.1,
      ),
      itemCount: _filteredOrders.length,
      itemBuilder: (context, index) {
        final order = _filteredOrders[index];
        return OrderCardWidget(
          order: order,
          onReadyToServe: () => _handleReadyToServe(order),
        );
      },
    );
  }

  Widget _buildAdvancedModeView() {
    final ordersByCategory = _ordersByCategory;
    final entries = ordersByCategory.entries.toList();

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300.w,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.6,
      ),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        return _buildCategoryCard(entry.key, entry.value);
      },
    );
  }

  Widget _buildCategoryCard(FoodCategory category, List<OrderEntity> orders) {
    final categoryName = _getCategoryName(category);
    final categoryColor = _getCategoryColor(category);
    final totalItems = orders.fold(0, (sum, order) => sum + order.totalItems);
    final totalTime =
        orders.fold(0, (sum, order) => sum + order.preparationTimeMinutes);
    final hasTechnicalSheets =
        orders.any((order) => order.technicalSheetsAvailable > 0);
    final technicalSheetsCount =
        orders.fold(0, (sum, order) => sum + order.technicalSheetsAvailable);
    final hasUrgent = orders.any((order) => order.isUrgent);

    return Container(
      margin: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: categoryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        categoryName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$totalItems X',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                        ),
                      ),
                      Text(
                        '$totalTime min',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                if (hasUrgent)
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      'Urgent',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$totalItems ${Localized.of(context).articles}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (hasTechnicalSheets)
                    Text(
                      '$technicalSheetsCount ${Localized.of(context).technical_sheets_plural}',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  8.h.verticalSpace,
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: orders
                            .map((order) => _buildOrderItemInCategory(order))
                            .toList(),
                      ),
                    ),
                  ),
                  8.h.verticalSpace,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: orders.every((order) => order.isTimerComplete)
                          ? () => _handleCategoryReady(orders)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: categoryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                      ),
                      child: Text(
                        Localized.of(context).ready_to_serve,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItemInCategory(OrderEntity order) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'CMD: #${order.orderNumber}',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                order.orderTime,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          4.h.verticalSpace,
          Text(
            '${order.totalItems} Articles',
            style: TextStyle(
              fontSize: 10.sp,
              color: Colors.grey.shade600,
            ),
          ),
          if (order.technicalSheetsAvailable > 0)
            Text(
              '${order.technicalSheetsAvailable} ',
              style: TextStyle(
                fontSize: 10.sp,
                color: Colors.blue.shade600,
              ),
            ),
        ],
      ),
    );
  }

  String _getCategoryName(FoodCategory category) {
    switch (category) {
      case FoodCategory.pizza:
        return 'Pizza';
      case FoodCategory.tacos:
        return 'Tacos';
      case FoodCategory.burger:
        return 'Burger';
      case FoodCategory.pasta:
        return 'Pasta';
    }
  }

  Color _getCategoryColor(FoodCategory category) {
    switch (category) {
      case FoodCategory.pizza:
        return Colors.red;
      case FoodCategory.tacos:
        return Colors.orange;
      case FoodCategory.burger:
        return Colors.teal;
      case FoodCategory.pasta:
        return Colors.green;
    }
  }

  void _handleCategoryReady(List<OrderEntity> orders) {
    setState(() {
      for (final order in orders) {
        _orders.removeWhere((o) => o.id == order.id);
      }
      _startNextOrderTimer();
    });
  }

  Widget _buildFilterBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.regularBorderRadius,
        color: AppColors.whiteColor,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                _buildFilterButton(
                  '($_allOrdersCount) ${Localized.of(context).all_orders}',
                  OrderFilter.all,
                  Colors.blue,
                ),
                16.w.horizontalSpace,
                _buildFilterButton(
                  '($_priorityOrdersCount) ${Localized.of(context).priority_to_serve}',
                  OrderFilter.priority,
                  Colors.red.shade700,
                ),
                16.w.horizontalSpace,
                _buildFilterButton(
                  '($_inProgressOrdersCount) ${Localized.of(context).pending}',
                  OrderFilter.inProgress,
                  Colors.orange,
                ),
                16.w.horizontalSpace,
                _buildFilterButton(
                  '($_newOrdersCount) ${Localized.of(context).new_orders}',
                  OrderFilter.newOrders,
                  Colors.teal,
                ),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                Localized.of(context).advanced_mode,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              8.w.horizontalSpace,
              Transform.scale(
                scale: 1.4,
                child: AppSwitchWidget(
                  isActive: _isAdvancedMode,
                  switchValueUpdated: (value) {
                    setState(() {
                      _isAdvancedMode = value;
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String text, OrderFilter filter, Color color) {
    final isSelected = _selectedFilter == filter;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = filter;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: .1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: isSelected
              ? Border.all(color: color.withValues(alpha: .3))
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 12.h,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            8.w.horizontalSpace,
            Text(
              text,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? color : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleReadyToServe(OrderEntity order) {
    setState(() {
      _orders.removeWhere((o) => o.id == order.id);

      if (_activeOrder != null && _activeOrder!.id == order.id) {
        _activeOrder = null;
        _startNextOrderTimer();
      }
    });
  }
}
