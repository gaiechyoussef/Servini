import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class OrderTypeModal extends StatefulWidget {
  final Function(String) onOrderTypeSelected;

  const OrderTypeModal({
    super.key,
    required this.onOrderTypeSelected,
  });

  @override
  State<OrderTypeModal> createState() => _OrderTypeModalState();
}

class _OrderTypeModalState extends State<OrderTypeModal> {
  String? _selectedOrderType;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      height: 500.h,
      width: 500.w,
      title: "Choose Order Type",
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildOrderTypeOption("Dine In"),
          _buildOrderTypeOption("Takeaway"),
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
                  onPressed: _selectedOrderType != null
                      ? () => widget.onOrderTypeSelected(_selectedOrderType!)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedOrderType != null
                        ? AppColors.green4CAF50
                        : AppColors.grey848584,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    "Confirm",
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
      ),
    );
  }

  Widget _buildOrderTypeOption(String type) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedOrderType = type;
        });
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: _selectedOrderType == type
              ? AppColors.blue0066FF.withOpacity(0.2)
              : AppColors.grey595959,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: _selectedOrderType == type
                ? AppColors.blue0066FF
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: _selectedOrderType == type,
              onChanged: (bool? value) {
                setState(() {
                  _selectedOrderType = value == true ? type : null;
                });
              },
              activeColor: AppColors.blue0066FF,
              checkColor: AppColors.whiteColor,
            ),
            SizedBox(width: 12.w),
            Text(
              type,
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
