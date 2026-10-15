import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

enum POSItemType {
  table,
  takeaway,
  delivery,
  order,
}

enum POSItemStatus { empty, reserved, ready, newOrder, paid, served }

class POSItemData {
  final int? guestCount;
  final String? duration;
  final int? orderCount;
  final double? total;
  final String? customerName;
  final int? itemCount;
  final String? orderId;

  const POSItemData({
    this.guestCount,
    this.duration,
    this.orderCount,
    this.total,
    this.customerName,
    this.itemCount,
    this.orderId,
  });
}

class POSItemCard extends StatefulWidget {
  final String title;
  final String? subtitle;
  final bool isSelected;
  final VoidCallback? onTap;
  final POSItemType type;
  final POSItemStatus status;
  final POSItemData? data;
  final String? cornerIndicator;
  final Color? cornerIndicatorColor;
  final bool showAssistNotification;
  final VoidCallback? onAssistTap;
  final double? borderRadius;

  const POSItemCard({
    super.key,
    required this.title,
    this.subtitle,
    this.isSelected = false,
    this.onTap,
    this.type = POSItemType.table,
    this.status = POSItemStatus.empty,
    this.data,
    this.cornerIndicator,
    this.cornerIndicatorColor,
    this.showAssistNotification = false,
    this.onAssistTap,
    this.borderRadius,
  });

  @override
  State<POSItemCard> createState() => _POSItemCardState();
}

class _POSItemCardState extends State<POSItemCard>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  late AnimationController _assistBlinkController;
  late Animation<double> _assistBlinkAnimation;
  late AnimationController _bellShakeController;
  late Animation<double> _bellShakeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _assistBlinkController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _assistBlinkAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _assistBlinkController,
      curve: Curves.easeInOut,
    ));

    _bellShakeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _bellShakeAnimation = Tween<double>(
      begin: -0.1,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _bellShakeController,
      curve: Curves.elasticOut,
    ));

    // Start flashing animation for ready, newOrder, OR assist notification
    if (widget.status == POSItemStatus.ready ||
        widget.status == POSItemStatus.newOrder ||
        widget.showAssistNotification) {
      _animationController.repeat(reverse: true);
    }

    // Start assist blink animation if notification is shown
    if (widget.showAssistNotification) {
      _assistBlinkController.repeat(reverse: true);
      _bellShakeController.repeat();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _assistBlinkController.dispose();
    _bellShakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              color: _getBackgroundColor(),
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 18.r),
              border: Border.all(
                color: widget.isSelected
                    ? AppColors.primaryColor
                    : Colors.transparent,
                width: 3.w,
              ),
              boxShadow: widget.isSelected
                  ? [
                      const BoxShadow(
                        color: Color(0xFFFF0000),
                        offset: Offset(0, 4),
                        blurRadius: 22,
                        spreadRadius: 0,
                      ),
                    ]
                  : [],
            ),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildHeader(),
                      SizedBox(height: 4.h),
                      _buildContent(),
                    ],
                  ),
                ),
                if (widget.cornerIndicator != null)
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      width: 20.w,
                      height: 20.w,
                      decoration: BoxDecoration(
                        color: widget.cornerIndicatorColor ??
                            AppColors.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          widget.cornerIndicator!,
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                _buildAssistNotification(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.status != POSItemStatus.reserved)
          Text(
            widget.title,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        if (widget.subtitle != null) ...[
          SizedBox(height: 2.h),
          Text(
            widget.subtitle!,
            style: TextStyle(
              color: AppColors.whiteColor.withOpacity(0.7),
              fontSize: 10.sp,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildContent() {
    switch (widget.status) {
      case POSItemStatus.empty:
        return _buildEmptyState();
      case POSItemStatus.reserved:
        return _buildReservedState();
      case POSItemStatus.ready:
        return _buildActiveTableState();
      case POSItemStatus.newOrder:
        return _buildActiveTableState();
      case POSItemStatus.paid:
        return _buildActiveTableState();
      case POSItemStatus.served:
        return _buildActiveTableState();
    }
  }

  Widget _buildEmptyState() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildInfoRow(
            AppImages.tablePosItem,
            '0',
            '0%',
            null,
          ),
          _buildInfoRow(
            AppImages.tablePosTimeIcon,
            '00:00',
            null,
            '0',
          ),
          Text(
            '0 DT',
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ],
      ),
    );
  }

  Widget _buildReservedState() {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppImages.tableReserved,
              width: 32.w,
              height: 32.h,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              widget.title,
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveTableState() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildInfoRow(
            AppImages.tablePosItem,
            '3',
            '50%',
            null,
          ),

          _buildInfoRow(
            AppImages.tablePosTimeIcon,
            '20:00',
            null,
            '80',
          ),

          // Total
          Text(
            '80 DT',
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      String icon, String text, String? percentage, String? discount) {
    return Row(
      children: [
        SvgPicture.asset(icon),
        SizedBox(width: 4.w),
        Text(
          text,
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        Spacer(),
        percentage != null
            ? Text(
                percentage,
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              )
            : Text(
                discount!,
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ],
    );
  }

  Widget _buildAssistNotification() {
    if (!widget.showAssistNotification) return const SizedBox.shrink();

    return Positioned(
      bottom: 8.h,
      right: 8.w,
      child: GestureDetector(
        onTap: widget.onAssistTap,
        child: AnimatedBuilder(
          animation: _bellShakeAnimation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _bellShakeAnimation.value,
              child: SvgPicture.asset(
                AppImages.notificationsIconPath,
                width: 20.w,
                height: 20.w,
                colorFilter: ColorFilter.mode(
                  AppColors.redB42B30,
                  BlendMode.srcIn,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    // If table has assist request, show yellow and flash
    if (widget.showAssistNotification) {
      final yellowColor = AppColors.yellowE0B100;
      final flashColor = yellowColor.withOpacity(0.3);
      return Color.lerp(yellowColor, flashColor, _animation.value) ??
          yellowColor;
    }

    // Apply flashing effect for ready and newOrder statuses only
    if (widget.status == POSItemStatus.ready ||
        widget.status == POSItemStatus.newOrder) {
      final baseColor = _getStatusBackgroundColor();
      final flashColor = baseColor.withOpacity(0.3);
      return Color.lerp(baseColor, flashColor, _animation.value) ?? baseColor;
    }

    return _getStatusBackgroundColor();
  }

  Color _getStatusBackgroundColor() {
    switch (widget.status) {
      case POSItemStatus.empty:
        return AppColors.black3A3A3A;
      case POSItemStatus.reserved:
        return AppColors.redB42B30;
      case POSItemStatus.ready:
        return AppColors.orangeFF4500;
      case POSItemStatus.newOrder:
        return AppColors.blue0066FF;
      case POSItemStatus.paid:
        return AppColors.green9DB30D;
      case POSItemStatus.served:
        return AppColors.green00360E;
    }
  }
}

// Factory methods for common use cases
class POSItemCardFactory {
  static POSItemCard createTableCard({
    required String tableNumber,
    bool isSelected = false,
    VoidCallback? onTap,
    POSItemStatus status = POSItemStatus.empty,
    POSItemData? data,
    bool showAssistNotification = false,
    VoidCallback? onAssistTap,
    double? borderRadius,
  }) {
    return POSItemCard(
      title: tableNumber,
      isSelected: isSelected,
      onTap: onTap,
      type: POSItemType.table,
      status: status,
      data: data,
      showAssistNotification: showAssistNotification,
      onAssistTap: onAssistTap,
      borderRadius: borderRadius,
    );
  }

  static POSItemCard createTakeawayCard({
    required String orderId,
    required String customerName,
    required double total,
    int itemCount = 1,
    bool isSelected = false,
    VoidCallback? onTap,
    POSItemStatus status = POSItemStatus.newOrder,
  }) {
    return POSItemCard(
      title: 'Cmd-$orderId',
      subtitle: customerName,
      isSelected: isSelected,
      onTap: onTap,
      type: POSItemType.takeaway,
      status: status,
      cornerIndicator: 'T',
      cornerIndicatorColor: AppColors.orangeFF9A00,
      data: POSItemData(
        customerName: customerName,
        total: total,
        itemCount: itemCount,
        orderId: orderId,
      ),
    );
  }

  static POSItemCard createDeliveryCard({
    required String orderId,
    required String customerName,
    required double total,
    int itemCount = 1,
    bool isSelected = false,
    VoidCallback? onTap,
    POSItemStatus status = POSItemStatus.newOrder,
  }) {
    return POSItemCard(
      title: 'Cmd-$orderId',
      subtitle: customerName,
      isSelected: isSelected,
      onTap: onTap,
      type: POSItemType.delivery,
      status: status,
      cornerIndicator: 'D',
      cornerIndicatorColor: AppColors.redE14D5A,
      data: POSItemData(
        customerName: customerName,
        total: total,
        itemCount: itemCount,
        orderId: orderId,
      ),
    );
  }

  static POSItemCard createOrderCard({
    required String orderId,
    required String customerName,
    required double total,
    int itemCount = 1,
    bool isSelected = false,
    VoidCallback? onTap,
    POSItemStatus status = POSItemStatus.newOrder,
  }) {
    return POSItemCard(
      title: 'ORDER - Cmd-$orderId',
      subtitle: 'Client: $customerName',
      isSelected: isSelected,
      onTap: onTap,
      type: POSItemType.order,
      status: status,
      data: POSItemData(
        customerName: customerName,
        total: total,
        itemCount: itemCount,
        orderId: orderId,
      ),
    );
  }
}
