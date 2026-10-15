import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class DiscountAmountModal extends StatefulWidget {
  final double currentAmount;
  final Function(double) onAmountSelected;

  const DiscountAmountModal({
    super.key,
    required this.currentAmount,
    required this.onAmountSelected,
  });

  @override
  State<DiscountAmountModal> createState() => _DiscountAmountModalState();
}

class _DiscountAmountModalState extends State<DiscountAmountModal> {
  double _selectedAmount = 0.0;

  @override
  void initState() {
    super.initState();
    _selectedAmount = widget.currentAmount;
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Discount Amount",
      height: 500.h,
      width: 500.w,
      content: _buildContent(),
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "${_selectedAmount.toStringAsFixed(2)} dt",
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20.h),

        SizedBox(
          height: 255.h,
          width: 414.w, 
          child: GridView.count(
            crossAxisCount: 3,
            childAspectRatio: 3.5,
            children: [
              "1",
              "2",
              "3",
              "4",
              "5",
              "6",
              "7",
              "8",
              "9",
              ".",
              "0",
              "<",
            ].map((item) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (item == "<") {
                      String currentValue = _selectedAmount.toString();
                      if (currentValue.length > 1) {
                        currentValue =
                            currentValue.substring(0, currentValue.length - 1);
                        _selectedAmount = double.tryParse(currentValue) ?? 0.0;
                      } else {
                        _selectedAmount = 0.0;
                      }
                    } else if (item == ".") {
                      if (!_selectedAmount.toString().contains(".")) {
                        _selectedAmount =
                            double.tryParse("${_selectedAmount.toString()}.") ??
                                _selectedAmount;
                      }
                    } else {
                      if (_selectedAmount == 0.0 && item != "0") {
                        _selectedAmount = double.tryParse(item) ?? 0.0;
                      } else {
                        String newValue = "${_selectedAmount.toString()}$item";
                        double? parsedValue = double.tryParse(newValue);
                        if (parsedValue != null && parsedValue <= 10000.00) {
                          _selectedAmount = parsedValue;
                        }
                      }
                    }
                  });
                },
                child: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.grey848584,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        item == "<" ? "⌫" : item,
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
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
                  widget.onAmountSelected(_selectedAmount);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green4CAF50,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  "Add",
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
