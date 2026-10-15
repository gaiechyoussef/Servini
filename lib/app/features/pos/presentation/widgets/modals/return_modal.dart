import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';

class ReturnModal extends StatefulWidget {
  final String tableId;
  final List<OrderItem> orders;
  final Function(List<OrderItem> returnedItems, String reason) onConfirm;

  const ReturnModal({
    super.key,
    required this.tableId,
    required this.orders,
    required this.onConfirm,
  });

  @override
  State<ReturnModal> createState() => _ReturnModalState();
}

class _ReturnModalState extends State<ReturnModal> {
  final List<OrderItem> selectedItems = [];
  final TextEditingController reasonController = TextEditingController();
  final List<String> predefinedReasons = [
    'Wrong order',
    'Customer complaint',
    'Food quality issue',
    'Order cancelled',
    'Kitchen error',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    selectedItems.addAll(widget.orders);
  }

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 700.h,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.grey595959,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: Row(
              children: [
                ThemedSvg(
                  AppImages.retrunPos,
                  width: 24.w,
                  height: 24.h,
                  color: AppColors.whiteColor,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Return Orders - ${widget.tableId}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColors.grey848584.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close,
                      color: AppColors.whiteColor,
                      size: 20.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              if (selectedItems.length ==
                                  widget.orders.length) {
                                selectedItems.clear();
                              } else {
                                selectedItems.clear();
                                selectedItems.addAll(widget.orders);
                              }
                            });
                          },
                          icon: Icon(
                            selectedItems.length == widget.orders.length
                                ? Icons.check_box
                                : Icons.check_box_outline_blank,
                            color: AppColors.blue0066FF,
                            size: 20.sp,
                          ),
                          label: Text(
                            selectedItems.length == widget.orders.length
                                ? 'Deselect All'
                                : 'Select All',
                            style: TextStyle(
                              color: AppColors.blue0066FF,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.transparentColor,
                            side: BorderSide(
                              color: AppColors.blue0066FF,
                              width: 1.5.w,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    'Select Items to Return:',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: 12.h),

                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.orders.length,
                      itemBuilder: (context, index) {
                        final order = widget.orders[index];
                        final isSelected = selectedItems.contains(order);

                        return Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.blue0066FF.withOpacity(0.1)
                                : AppColors.grey595959,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.blue0066FF
                                  : AppColors.grey848584,
                              width: 1.5,
                            ),
                          ),
                          child: CheckboxListTile(
                            value: isSelected,
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selectedItems.add(order);
                                } else {
                                  selectedItems.remove(order);
                                }
                              });
                            },
                            activeColor: AppColors.blue0066FF,
                            checkColor: AppColors.whiteColor,
                            title: Text(
                              order.name,
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (order.extras.isNotEmpty) ...[
                                  Text(
                                    'Extras: ${order.extras.join(', ')}',
                                    style: TextStyle(
                                      color: AppColors.grey848584,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                                Text(
                                  'Qty: ${order.quantity} × ${order.price.toStringAsFixed(2)} DT',
                                  style: TextStyle(
                                    color: AppColors.grey848584,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                            secondary: Text(
                              '${order.totalPrice.toStringAsFixed(2)} DT',
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    'Return Reason:',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: 8.h),

                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: predefinedReasons.map((reason) {
                      final isSelected = reasonController.text == reason;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            reasonController.text = reason;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.blue0066FF
                                : AppColors.grey595959,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.blue0066FF
                                  : AppColors.grey848584,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            reason,
                            style: TextStyle(
                              color: isSelected
                                  ? AppColors.whiteColor
                                  : AppColors.grey848584,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 12.h),

                  TextField(
                    controller: reasonController,
                    style: TextStyle(color: AppColors.whiteColor),
                    decoration: InputDecoration(
                      hintText: 'Enter custom reason...',
                      hintStyle: TextStyle(color: AppColors.grey848584),
                      filled: true,
                      fillColor: AppColors.grey595959,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.grey848584),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.grey848584),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.blue0066FF),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 12.h,
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.transparentColor,
                            side: BorderSide(
                              color: AppColors.grey848584,
                              width: 1.5.w,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: AppColors.grey848584,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: selectedItems.isNotEmpty &&
                                  reasonController.text.isNotEmpty
                              ? () {
                                  widget.onConfirm(
                                    selectedItems,
                                    reasonController.text,
                                  );
                                  Navigator.pop(context);
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedItems.isNotEmpty &&
                                    reasonController.text.isNotEmpty
                                ? AppColors.redE14D5A
                                : AppColors.grey848584,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          child: Text(
                            'Return Items',
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
