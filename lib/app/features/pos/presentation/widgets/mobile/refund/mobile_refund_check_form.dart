import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/config/colors/app_colors.dart';

class MobileRefundCheckForm extends StatefulWidget {
  final String tableNumber;
  final List<OrderItem> orderItems;
  final List<OrderItem> selectedItems;
  final String reason;
  final Function(List<OrderItem>) onItemsChanged;
  final Function(String) onReasonChanged;
  final VoidCallback onConfirm;

  const MobileRefundCheckForm({
    super.key,
    required this.tableNumber,
    required this.orderItems,
    required this.selectedItems,
    required this.reason,
    required this.onItemsChanged,
    required this.onReasonChanged,
    required this.onConfirm,
  });

  @override
  State<MobileRefundCheckForm> createState() => _MobileRefundCheckFormState();
}

class _MobileRefundCheckFormState extends State<MobileRefundCheckForm> {
  late Map<String, bool> _selectedItemsMap;
  late TextEditingController _reasonController;

  @override
  void initState() {
    super.initState();
    _selectedItemsMap = {};
    for (final item in widget.orderItems) {
      _selectedItemsMap[item.id] = widget.selectedItems.contains(item);
    }
    _reasonController = TextEditingController(text: widget.reason);
    _reasonController.addListener(() {
      widget.onReasonChanged(_reasonController.text);
    });
  }

  @override
  void didUpdateWidget(MobileRefundCheckForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedItems != widget.selectedItems) {
      _selectedItemsMap = {};
      for (final item in widget.orderItems) {
        _selectedItemsMap[item.id] = widget.selectedItems.contains(item);
      }
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timestamp = DateTime.now();
    final selectedItemsList = _getSelectedItems();
    final returnTotal = _calculateReturnTotal();

    return Column(
      children: [
        // Header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Return Check #${widget.tableNumber}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: AppColors.whiteColor),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            DateFormat('dd/MM/yyyy hh:mm a').format(timestamp),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.whiteColor.withOpacity(0.7),
                ),
          ),
        ),
        SizedBox(height: 16.h),
        Divider(
          color: AppColors.whiteColor.withOpacity(0.1),
          height: 1,
        ),
        SizedBox(height: 16.h),

        // Select All and Amount Header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(
                    value: _selectedItemsMap.values
                            .every((selected) => selected) &&
                        _selectedItemsMap.isNotEmpty,
                    onChanged: (bool? value) {
                      setState(() {
                        for (final key in _selectedItemsMap.keys) {
                          _selectedItemsMap[key] = value ?? false;
                        }
                        _updateSelectedItems();
                      });
                    },
                    activeColor: AppColors.blue0066FF,
                    checkColor: AppColors.whiteColor,
                  ),
                  Text(
                    'Select All',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.whiteColor,
                        ),
                  ),
                ],
              ),
              Text(
                'Amount (Price +Tax)',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor.withOpacity(0.7),
                    ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),

        // Items List
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: widget.orderItems.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final item = widget.orderItems[index];
              final isSelected = _selectedItemsMap[item.id] ?? false;
              final isPaid = item.isPaid;

              return Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.black1B1B1B,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.blue0066FF
                        : AppColors.grey848584.withOpacity(0.3),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: isSelected,
                      onChanged: (bool? value) {
                        setState(() {
                          _selectedItemsMap[item.id] = value ?? false;
                          _updateSelectedItems();
                        });
                      },
                      activeColor: AppColors.blue0066FF,
                      checkColor: AppColors.whiteColor,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            isPaid ? 'Paid' : 'Not paid',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: isPaid
                                          ? AppColors.green4CAF50
                                          : AppColors.redB42B30,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${item.totalPrice.toStringAsFixed(1)}dt',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Reason Input
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reason of return',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              SizedBox(height: 8.h),
              Container(
                height: 120.h,
                child: TextField(
                  controller: _reasonController,
                  maxLines: null,
                  expands: true,
                  maxLength: 300,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: InputDecoration(
                    hintText: 'Enter reason...',
                    hintStyle: TextStyle(
                      color: AppColors.whiteColor.withOpacity(0.5),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(12.w),
                    counterStyle: TextStyle(
                      color: AppColors.whiteColor.withOpacity(0.5),
                    ),
                  ),
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        // Return Total and Confirm Button
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  'Return total : ${returnTotal.toStringAsFixed(1)} dt',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Spacer(),
              Expanded(
                child: ElevatedButton(
                  onPressed:
                      selectedItemsList.isNotEmpty ? widget.onConfirm : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green4CAF50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'Confirm',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 24.h),
      ],
    );
  }

  List<OrderItem> _getSelectedItems() {
    return widget.orderItems
        .where((item) => _selectedItemsMap[item.id] == true)
        .toList();
  }

  double _calculateReturnTotal() {
    return _getSelectedItems().fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  void _updateSelectedItems() {
    widget.onItemsChanged(_getSelectedItems());
  }
}
