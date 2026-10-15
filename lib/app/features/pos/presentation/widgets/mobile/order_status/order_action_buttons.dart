import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status_expansion_tile_mobile.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class OrderActionButtons extends StatelessWidget {
  final List<OrderStatusActionButton> actionButtons;
  final UIOrderStatus? status;

  const OrderActionButtons({
    super.key,
    required this.actionButtons,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    if (actionButtons.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: actionButtons
            .map(
              (button) => _ActionButtonWidget(
                button: button,
                status: status,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _ActionButtonWidget extends StatelessWidget {
  final OrderStatusActionButton button;
  final UIOrderStatus? status;

  const _ActionButtonWidget({
    required this.button,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final chipBackground = status == UIOrderStatus.accepted
        ? button.backgroundColor.withValues(alpha: 0.15)
        : button.backgroundColor.withValues(alpha: 0.25);

    return GestureDetector(
      onTap: button.onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: chipBackground,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: button.backgroundColor,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (button.icon != null) ...[
              Icon(
                button.icon,
                color: button.textColor,
                size: 16.sp,
              ),
              SizedBox(width: 6.w),
            ],
            Text(
              button.label,
              style: TextStyle(
                color: button.textColor,
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

