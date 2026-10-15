
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_item_tile.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';


class OrderItemCard extends StatefulWidget {
  final OrderItem item;
  final VoidCallback onRemove;
  final Function(OrderItem) onUpdate;

  const OrderItemCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onUpdate,
  });

  @override
  State<OrderItemCard> createState() => _OrderItemCardState();
}

class _OrderItemCardState extends State<OrderItemCard> {
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(text: widget.item.notes);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _updateQuantity(int newQuantity) {
    if (newQuantity <= 0) {
      widget.onRemove();
    } else {
      widget.onUpdate(widget.item.copyWith(quantity: newQuantity));
    }
  }

  void _updateNotes(String notes) {
    widget.onUpdate(widget.item.copyWith(notes: notes));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.black292929,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: widget.onRemove,
                child: SvgPicture.asset(AppImages.removeOrder),
              ),
              SizedBox(width: 8.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.item.quantity} x ${widget.item.name}',
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),

                    if (widget.item.extras.isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      ...widget.item.extras.map((extra) => Padding(
                            padding: EdgeInsets.only(left: 8.w),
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
                                SizedBox(width: 4.w),
                                Text(
                                  extra,
                                  style: TextStyle(
                                    color: AppColors.whiteColor,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${widget.item.price.toStringAsFixed(1)} DT',
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  if (widget.item.extras.isNotEmpty)
                    Text(
                      '+${widget.item.extras.length} DT',
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 12.sp,
                      ),
                    ),
                  Text(
                    '${widget.item.totalPrice.toStringAsFixed(1)} DT',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 12.h),

          Row(
            children: [
              Expanded(
                child: Container(
                  width: 213.859.w,
                  height: 28.388.h,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(5.68.r),
                  ),
                  child: TextField(
                    controller: _notesController,
                    onChanged: _updateNotes,
                    decoration: InputDecoration(
                      hintText: 'insert note here...',
                      fillColor: AppColors.whiteColor,
                      hintStyle: TextStyle(
                        color: AppColors.grey848584,
                        fontSize: 12.sp,
                      ),
                      prefixIcon: SvgPicture.asset(
                        AppImages.addNotesPos,
                        width: 16.w,
                        height: 16.h,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 6.h,
                      ),
                    ),
                    style: TextStyle(
                      color: AppColors.black212121,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              ),

              SizedBox(width: 8.w),

              Row(
                children: [
                  GestureDetector(
                    onTap: () => _updateQuantity(widget.item.quantity - 1),
                    child: Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Icon(
                        Icons.remove,
                        color: AppColors.grey848584,
                        size: 16.sp,
                      ),
                    ),
                  ),

                  SizedBox(width: 8.w),

                  Container(
                    width: 24.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        '${widget.item.quantity}',
                        style: TextStyle(
                          color: Colors.pink,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 8.w),

                  GestureDetector(
                    onTap: () => _updateQuantity(widget.item.quantity + 1),
                    child: Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Icon(
                        Icons.add,
                        color: AppColors.grey848584,
                        size: 16.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
