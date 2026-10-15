import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_item_tile.dart';

class RefundModal extends StatefulWidget {
  final String tableNumber;
  final List<OrderItem> orderItems;
  final Function(List<OrderItem>, String) onConfirm;

  const RefundModal({
    super.key,
    required this.tableNumber,
    required this.orderItems,
    required this.onConfirm,
  });

  @override
  State<RefundModal> createState() => _RefundModalState();
}

class _RefundModalState extends State<RefundModal> {
  Map<String, bool> _selectedItems = {};
  final TextEditingController _reasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    for (final item in widget.orderItems) {
      _selectedItems[item.id] = false;
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Return Check #${widget.tableNumber}",
      height: 600.h,
      width: 600.w,
      content: _buildRefundContent(),
    );
  }

  Widget _buildRefundContent() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Select All',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                    ),
              ),
              SizedBox(width: 8.w),
              Checkbox(
                value: _selectedItems.values.every((selected) => selected),
                onChanged: (bool? value) {
                  setState(() {
                    for (final key in _selectedItems.keys) {
                      _selectedItems[key] = value ?? false;
                    }
                  });
                },
                activeColor: AppColors.blue0066FF,
                checkColor: AppColors.whiteColor,
              ),
            ],
          ),
          SizedBox(height: 16.h),

          ...widget.orderItems.map((item) {
            final isSelected = _selectedItems[item.id] ?? false;
            final isPaid = _isItemPaid(item);

            return Container(
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.grey595959,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: AppColors.grey848584,
                  width: isPaid ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: isSelected,
                    onChanged: (bool? value) {
                      setState(() {
                        _selectedItems[item.id] = value ?? false;
                      });
                    },
                    activeColor: AppColors.blue0066FF,
                    checkColor: AppColors.whiteColor,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.name,
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    isPaid ? 'Paid' : 'Not paid',
                    style: TextStyle(
                      color:
                          isPaid ? AppColors.green4CAF50 : AppColors.redB42B30,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Text(
                    '${item.totalPrice.toStringAsFixed(2)} DT',
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),

          SizedBox(height: 16.h),

          SizedBox(
            height: 128.h,
            child: TextField(
              controller: _reasonController,
              maxLines: null,
              expands: true,
              keyboardType: TextInputType.multiline,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                hintText: 'reason for return',
                hintStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.whiteF4F4F4,
                      fontWeight: FontWeight.w500,
                    ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4.r),
                  borderSide: BorderSide(
                    color: AppColors.grey848584,
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4.r),
                  borderSide: BorderSide(
                    color: AppColors.grey848584,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4.r),
                  borderSide: BorderSide(
                    color: AppColors.blue0066FF,
                    width: 1,
                  ),
                ),
                filled: true,
                fillColor: AppColors.grey595959,
                contentPadding: EdgeInsets.only(
                  top: 12.h,
                  left: 12.w,
                  right: 12.w,
                  bottom: 12.h,
                ),
              ),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.whiteF4F4F4,
                    fontWeight: FontWeight.w500,
                  ),
              onChanged: (value) {
                final words = value.trim().split(RegExp(r'\s+'));
                if (words.length > 30) {
                  final limitedText = words.take(30).join(' ');
                  _reasonController.text = limitedText;
                  _reasonController.selection = TextSelection.fromPosition(
                    TextPosition(offset: limitedText.length),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: AppColors.redB42B30,
                      content: const Text('Maximum 30 words allowed'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
            ),
          ),
          SizedBox(height: 16.h),

          if (_getSelectedItems().isNotEmpty)
            Container(
              padding: EdgeInsets.all(8.w),
              margin: EdgeInsets.only(bottom: 8.h),
              decoration: BoxDecoration(
                color: AppColors.grey4D4D4D,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Text(
                    'Selected: ${_getSelectedItems().length} items | ',
                    style:
                        TextStyle(color: AppColors.whiteColor, fontSize: 12.sp),
                  ),
                  Text(
                    'Paid selected: ${_getSelectedItems().where((i) => i.isPaid).length}',
                    style: TextStyle(
                      color: _getSelectedItems().any((i) => i.isPaid)
                          ? AppColors.green4CAF50
                          : AppColors.redB42B30,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          Row(
            children: [
              Text(
                'Return total: ${_calculateReturnTotal().toStringAsFixed(2)} DT',
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ElevatedButton(
            onPressed: _getSelectedItems().isNotEmpty ? _confirmRefund : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green4CAF50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              minimumSize: Size(double.infinity, 50.h),
            ),
            child: Text(
              'Confirm Return',
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isItemPaid(OrderItem item) {
    print(
        'DEBUG: RefundModal - Item ${item.id} (${item.name}) isPaid: ${item.isPaid}');
    return item.isPaid;
  }

  List<OrderItem> _getSelectedItems() {
    return widget.orderItems
        .where((item) => _selectedItems[item.id] == true)
        .toList();
  }

  double _calculateReturnTotal() {
    return _getSelectedItems().fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  void _confirmRefund() {
    final selectedItems = _getSelectedItems();
    final reason = _reasonController.text.trim();
    widget.onConfirm(selectedItems, reason);
  }
}
