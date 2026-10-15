import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status/order_action_buttons.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status/order_item_card_mobile.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status/order_selection_toolbar.dart';
import 'package:srp/config/colors/app_colors.dart';

class OrderStatusActionButton {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;
  final VoidCallback? onPressed;

  const OrderStatusActionButton({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.icon,
    this.onPressed,
  });
}

class OrderStatusExpansionTileMobile extends StatefulWidget {
  final String title;
  final int count;
  final Color color;
  final IconData icon;
  final List<Widget> children;
  final List<Order> orders;
  final UIOrderStatus? status;
  final bool? isExpanded;
  final VoidCallback? onToggle;
  final bool enableSelection;
  final String? selectionHint;
  final List<OrderStatusActionButton> actionButtons;
  final VoidCallback? onAcceptAll;
  final void Function(Order order)? onDenyOrder;
  final void Function(Order order, POSItem item)? onDenyOrderItem;
  final VoidCallback? onSelectionHintTap;

  const OrderStatusExpansionTileMobile({
    super.key,
    required this.title,
    required this.count,
    required this.color,
    required this.icon,
    this.children = const [],
    this.orders = const [],
    this.status,
    this.isExpanded,
    this.onToggle,
    this.enableSelection = false,
    this.selectionHint,
    this.actionButtons = const [],
    this.onAcceptAll,
    this.onDenyOrder,
    this.onDenyOrderItem,
    this.onSelectionHintTap,
  });

  @override
  State<OrderStatusExpansionTileMobile> createState() =>
      _OrderStatusExpansionTileMobileState();
}

class _OrderStatusExpansionTileMobileState
    extends State<OrderStatusExpansionTileMobile> {
  bool _isExpanded = false;
  final Set<String> _selectedOrderIds = <String>{};

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpanded ?? false;
  }

  @override
  void didUpdateWidget(OrderStatusExpansionTileMobile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != null) {
      _isExpanded = widget.isExpanded!;
    }

    final currentOrderIds = widget.orders.map((order) => order.id).toSet();
    _selectedOrderIds
        .removeWhere((orderId) => !currentOrderIds.contains(orderId));

    if (!widget.enableSelection) {
      _selectedOrderIds.clear();
    }
  }

  Color get _headerColor {
    if (widget.status == null) return widget.color;

    switch (widget.status!) {
      case UIOrderStatus.newOrders:
        return AppColors.blue0066FF;
      case UIOrderStatus.accepted:
        return AppColors.whiteColor;
      case UIOrderStatus.beingPrepared:
        return AppColors.orangeFF9800;
      case UIOrderStatus.ready:
        return AppColors.orangeFF4500;
      case UIOrderStatus.paid:
        return AppColors.green3E9353;
      case UIOrderStatus.canceled:
        return AppColors.redB7001A;
    }
  }

  Color get _contentBackgroundColor {
    if (widget.status == null) {
      return widget.color.withValues(alpha: 0.3);
    }

    switch (widget.status!) {
      case UIOrderStatus.newOrders:
        return const Color(0xFF091323);
      case UIOrderStatus.accepted:
        return AppColors.black2F2F2F;
      case UIOrderStatus.beingPrepared:
        return AppColors.orange261C0D;
      case UIOrderStatus.ready:
        return AppColors.orange24120B;
      case UIOrderStatus.paid:
        return AppColors.green010B03;
      case UIOrderStatus.canceled:
        return AppColors.red190A0A;
    }
  }

  Color get _headerTextColor {
    if (widget.status == UIOrderStatus.accepted) {
      return AppColors.black0E0E0E;
    }
    return AppColors.whiteColor;
  }

  Color get _headerIconColor {
    if (widget.status == UIOrderStatus.accepted) {
      return AppColors.black0E0E0E;
    }
    return AppColors.whiteColor;
  }

  Color get _contentTextColor {
    if (widget.status == UIOrderStatus.accepted) {
      return AppColors.black0E0E0E;
    }
    return AppColors.whiteColor;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: _headerColor,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: _headerColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: widget.onToggle ??
                () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    color: _headerIconColor,
                    size: 18.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      '${widget.title} (${widget.count})',
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: _headerTextColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp,
                          ),
                    ),
                  ),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: _headerIconColor,
                    size: 18.sp,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded && widget.children.isNotEmpty) _buildCustomChildren(),
          if (_isExpanded && widget.orders.isNotEmpty)
            _buildOrdersContent(context),
        ],
      ),
    );
  }

  Widget _buildCustomChildren() {
    return Container(
      decoration: BoxDecoration(
        color: _contentBackgroundColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10.r),
          bottomRight: Radius.circular(10.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: DefaultTextStyle(
        style: TextStyle(
          color: _contentTextColor,
        ),
        child: Column(
          children: [
            ...widget.children,
            if (widget.actionButtons.isNotEmpty)
              OrderActionButtons(
                actionButtons: widget.actionButtons,
                status: widget.status,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersContent(BuildContext context) {
    final displayOrders =
        (widget.status == null || widget.status == UIOrderStatus.newOrders)
            ? widget.orders
            : widget.orders.take(1).toList();

    return Container(
      decoration: BoxDecoration(
        color: _contentBackgroundColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10.r),
          bottomRight: Radius.circular(10.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.enableSelection &&
              displayOrders.isNotEmpty &&
              widget.status == UIOrderStatus.newOrders)
            OrderSelectionToolbar(
              onAcceptAll: widget.onAcceptAll,
            ),
          for (int i = 0; i < displayOrders.length; i++) ...[
            OrderItemCardMobile(
              order: displayOrders[i],
              isSelected: _selectedOrderIds.contains(displayOrders[i].id),
              enableSelection: widget.enableSelection,
              status: widget.status,
              onSelectionChanged: (orderId, isSelected) {
                setState(() {
                  if (isSelected) {
                    _selectedOrderIds.add(orderId);
                  } else {
                    _selectedOrderIds.remove(orderId);
                  }
                });
              },
            ),
            if (i != displayOrders.length - 1) ...[
              SizedBox(height: 16.h),
              Divider(
                height: 0,
                thickness: 1,
                color: _contentTextColor.withValues(alpha: 0.12),
              ),
              SizedBox(height: 16.h),
            ],
          ],
        ],
      ),
    );
  }
}
