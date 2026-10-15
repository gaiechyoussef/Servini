import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_item_tile.dart';

class DiscountOnItemModal extends StatefulWidget {
  final Map<String, OrderItem> orderItems;
  final Map<String, double> currentDiscounts;
  final Function(Map<String, double>) onDiscountsUpdated;

  const DiscountOnItemModal({
    super.key,
    required this.orderItems,
    required this.currentDiscounts,
    required this.onDiscountsUpdated,
  });

  @override
  State<DiscountOnItemModal> createState() => _DiscountOnItemModalState();
}

class _DiscountOnItemModalState extends State<DiscountOnItemModal> {
  Map<String, double> _itemDiscounts = {};
  Map<String, bool> _selectedItems = {};
  final TextEditingController _percentageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _itemDiscounts = Map.from(widget.currentDiscounts);
  }

  @override
  void dispose() {
    _percentageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Select item",
      height: 600.h,
      width: 800.w,
      content: _buildContent(),
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 300.h,
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 6,
              crossAxisSpacing: 8.w,
              mainAxisSpacing: 8.h,
            ),
            itemCount: widget.orderItems.length,
            itemBuilder: (context, index) {
              final item = widget.orderItems.values.elementAt(index);
              final isSelected = _selectedItems[item.id] ?? false;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedItems[item.id] = !isSelected;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.blue0066FF.withOpacity(0.1)
                        : AppColors.grey848584.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.blue0066FF
                          : AppColors.grey848584,
                      width: 2,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(8.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.name,
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${item.price.toStringAsFixed(2)} DT',
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(height: 20.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  final currentPercentage =
                      double.tryParse(_percentageController.text) ?? 0.0;
                  if (currentPercentage > 0) {
                    _percentageController.text =
                        (currentPercentage - 1).toString();
                  }
                });
              },
              child: Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.grey848584,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.blue0066FF,
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.remove,
                  color: AppColors.whiteColor,
                  size: 20.sp,
                ),
              ),
            ),

            SizedBox(width: 16.w),

            SizedBox(
              width: 120.w,
              child: TextField(
                controller: _percentageController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color: AppColors.blue0066FF,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color: AppColors.blue0066FF,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color: AppColors.blue0066FF,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.grey848584.withOpacity(0.1),
                  suffix: Text(
                    '%',
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                ),
              ),
            ),

            SizedBox(width: 16.w),

            GestureDetector(
              onTap: () {
                setState(() {
                  final currentPercentage =
                      double.tryParse(_percentageController.text) ?? 0.0;
                  if (currentPercentage < 100) {
                    _percentageController.text =
                        (currentPercentage + 1).toString();
                  }
                });
              },
              child: Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.grey848584,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.blue0066FF,
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.add,
                  color: AppColors.whiteColor,
                  size: 20.sp,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20.h),

        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.redB42B30,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  final percentage =
                      double.tryParse(_percentageController.text) ?? 0.0;
                  if (percentage > 0 &&
                      _selectedItems.values.any((selected) => selected)) {
                    Map<String, double> newDiscounts = {};
                    _selectedItems.forEach((itemId, isSelected) {
                      if (isSelected) {
                        final item = widget.orderItems.values
                            .firstWhere((item) => item.id == itemId);
                        newDiscounts[itemId] = item.price * (percentage / 100);
                      }
                    });
                    widget.onDiscountsUpdated(newDiscounts);
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green4CAF50,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  "Apply",
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
