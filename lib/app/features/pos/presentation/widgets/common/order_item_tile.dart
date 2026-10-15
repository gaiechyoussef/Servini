import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class OrderItemTile extends StatefulWidget {
  final String customerName;
  final List<OrderItem> items;
  final double total;
  final String? note;
  final String? avatarUrl;
  final bool isSelected;
  final VoidCallback? onSelect;
  final VoidCallback? onAccept;
  final VoidCallback? onDone;

  const OrderItemTile({
    super.key,
    required this.customerName,
    required this.items,
    required this.total,
    this.note,
    this.avatarUrl,
    this.isSelected = false,
    this.onSelect,
    this.onAccept,
    this.onDone,
  });

  @override
  State<OrderItemTile> createState() => _OrderItemTileState();
}

class _OrderItemTileState extends State<OrderItemTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                width: 33.r,
                height: 33.r,
                child: widget.avatarUrl != null
                    ? Image.network(
                        widget.avatarUrl!,
                        fit: BoxFit.cover,
                      )
                    : Center(
                        child: Text(
                          widget.customerName[0].toUpperCase(),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              widget.customerName,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                widget.onSelect?.call();
                setState(() {});
              },
              child: Icon(
                widget.isSelected
                    ? Icons.check_box
                    : Icons.check_box_outline_blank,
                color: AppColors.green4CAF50,
                size: 20.sp,
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(left: 8.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ThemedSvg(AppImages.cornerArrow),
              SizedBox(width: 4.w),
              Expanded(
                child: Column(
                  children: [
                    ...widget.items.map((item) => _buildOrderItem(item)),

                    SizedBox(height: 8.h),
                    //todo add total
                    if (widget.note != null)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor.withAlpha(30),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Text(
                          widget.note!,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: AppColors.whiteColor.withOpacity(0.8),
                                fontStyle: FontStyle.italic,
                              ),
                        ),
                      ),
                    if (widget.onDone != null) ...[
                      SizedBox(height: 8.h),
                      ElevatedButton(
                        onPressed: widget.onDone,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.green4CAF50,
                          padding: EdgeInsets.symmetric(
                              vertical: 12.h, horizontal: 24.w),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: AppColors.whiteColor,
                              size: 18.sp,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Done',
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderItem(OrderItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main item
        Row(
          children: [
            Expanded(
              child: Text(
                '${item.quantity} x ${item.name}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Text(
              '${item.quantity} x ${item.price.toStringAsFixed(0)} DT',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.whiteColor.withOpacity(0.7),
                  ),
            ),
          ],
        ),

        if (item.extras.isNotEmpty) ...[
          SizedBox(height: 4.h),
          ...item.extras.map((extra) => Padding(
                padding: EdgeInsets.only(
                  left: 8.w,
                  top: 8.h,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 16.w,
                      height: 16.w,
                      decoration: BoxDecoration(
                        color: AppColors.transparentColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.green0B8A00,
                          width: 1.5.w,
                        ),
                      ),
                      child: Icon(
                        Icons.add,
                        color: AppColors.green0B8A00,
                        size: 10.sp,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        extra,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.whiteColor.withOpacity(0.8),
                              fontSize: 11.sp,
                            ),
                      ),
                    ),
                    Spacer(),
                    Text(
                      '1DT',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.whiteColor.withOpacity(0.7),
                          ),
                    ),
                  ],
                ),
              )),
        ],
      ],
    );
  }
}
