import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/config/colors/app_colors.dart';

class OrderStatusExpansionTile extends StatefulWidget {
  final String title;
  final int count;
  final Color color;
  final IconData icon;
  final List<Widget> children;
  final UIOrderStatus? status;
  final bool? isExpanded;
  final VoidCallback? onToggle;

  const OrderStatusExpansionTile({
    super.key,
    required this.title,
    required this.count,
    required this.color,
    required this.icon,
    this.children = const [],
    this.status,
    this.isExpanded,
    this.onToggle,
  });

  @override
  State<OrderStatusExpansionTile> createState() =>
      _OrderStatusExpansionTileState();
}

class _OrderStatusExpansionTileState extends State<OrderStatusExpansionTile> {
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpanded ?? false;
  }

  @override
  void didUpdateWidget(OrderStatusExpansionTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != null) {
      _isExpanded = widget.isExpanded!;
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
    if (widget.status == null) return widget.color.withOpacity(0.3);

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

  Color get _countTextColor {
    if (widget.status == UIOrderStatus.accepted) {
      return AppColors.black0E0E0E;
    }
    return AppColors.whiteColor;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: _headerColor,
        borderRadius: BorderRadius.circular(8.r),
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
              padding: EdgeInsets.all(12.w),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    color: _headerIconColor,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _headerTextColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                          ),
                    ),
                  ),
                  Text(
                    '(${widget.count})',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: _countTextColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: _headerIconColor,
                    size: 20.sp,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded && widget.children.isNotEmpty)
            Container(
              decoration: BoxDecoration(
                color: _contentBackgroundColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8.r),
                  bottomRight: Radius.circular(8.r),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: DefaultTextStyle(
                style: TextStyle(
                  color: widget.status == UIOrderStatus.accepted
                      ? AppColors.black0E0E0E
                      : AppColors.whiteColor,
                ),
                child: Column(
                  children: widget.children,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
