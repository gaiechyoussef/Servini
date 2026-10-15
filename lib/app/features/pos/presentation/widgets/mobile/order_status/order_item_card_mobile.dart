import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status/order_item_row_mobile.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status/order_timeline_row_mobile.dart';
import 'package:srp/config/colors/app_colors.dart';

class OrderItemCardMobile extends StatelessWidget {
  final Order order;
  final bool isSelected;
  final bool enableSelection;
  final UIOrderStatus? status;
  final Function(String, bool) onSelectionChanged;

  const OrderItemCardMobile({
    super.key,
    required this.order,
    required this.isSelected,
    required this.enableSelection,
    this.status,
    required this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final name = _deriveCustomerName(order.id);
    final avatarUrl = _deriveAvatarUrl(name, order.id);
    const cardTextColor = AppColors.whiteColor;
    final secondaryTextColor = cardTextColor.withValues(alpha: 0.7);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (enableSelection)
              Padding(
                padding: EdgeInsets.only(top: 4.h, right: 8.w),
                child: SizedBox(
                  height: 20.h,
                  width: 20.h,
                  child: Checkbox(
                    value: isSelected,
                    onChanged: (value) => onSelectionChanged(order.id, value ?? false),
                    activeColor: AppColors.primaryColor,
                    side: BorderSide(
                      color: _getContentTextColor().withValues(alpha: 0.6),
                      width: 1.4,
                    ),
                  ),
                ),
              ),
            CircleAvatar(
              radius: 22.r,
              backgroundImage: NetworkImage(avatarUrl),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: cardTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 14.sp,
                    ),
              ),
            ),
            Text(
              '${order.total.toStringAsFixed(1)} DT',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: cardTextColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        ...order.items.map(
          (item) => OrderItemRowMobile(
            order: order,
            item: item,
            primaryTextColor: cardTextColor,
            secondaryTextColor: secondaryTextColor,
          ),
        ),
        if (order.notes != null && order.notes!.trim().isNotEmpty) ...[
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: cardTextColor.withValues(
                alpha: status == UIOrderStatus.accepted ? 0.08 : 0.12,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              order.notes!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: cardTextColor,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ),
        ],
        SizedBox(height: 12.h),
        OrderTimelineRowMobile(
          order: order,
          status: status,
          cardTextColor: cardTextColor,
        ),
      ],
    );
  }

  Color _getContentTextColor() {
    if (status == UIOrderStatus.accepted) {
      return AppColors.black0E0E0E;
    }
    return AppColors.whiteColor;
  }

  String _deriveCustomerName(String orderId) {
    final match = RegExp(r'cust-([a-zA-Z0-9_-]+)').firstMatch(orderId);
    if (match != null) {
      final raw = match.group(1)!;
      return raw
          .split('-')
          .map((word) =>
              word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1))
          .join(' ')
          .trim();
    }

    const fallbackNames = [
      'Ahmad',
      'Salma',
      'Ameni',
      'Youssef',
      'Heba',
      'Adam',
      'Lina',
      'Karim',
    ];
    return fallbackNames[orderId.hashCode.abs() % fallbackNames.length];
  }

  String _deriveAvatarUrl(String name, String orderId) {
    const namedAvatarMap = {
      'Ahmad': 'https://i.pravatar.cc/150?img=1',
      'Salma': 'https://i.pravatar.cc/150?img=5',
      'Ameni': 'https://i.pravatar.cc/150?img=12',
      'Youssef': 'https://i.pravatar.cc/150?img=21',
    };
    final mapped = namedAvatarMap[name];
    if (mapped != null) {
      return mapped;
    }
    final avatarValues = namedAvatarMap.values.toList();
    return avatarValues[orderId.hashCode.abs() % avatarValues.length];
  }
}

