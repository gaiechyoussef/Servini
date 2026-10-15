import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class TipsModal extends StatefulWidget {
  final double currentTipAmount;
  final Function(double) onTipAdded;

  const TipsModal({
    super.key,
    required this.currentTipAmount,
    required this.onTipAdded,
  });

  @override
  State<TipsModal> createState() => _TipsModalState();
}

class _TipsModalState extends State<TipsModal> {
  final TextEditingController _tipController = TextEditingController();
  double _selectedTipAmount = 0.0;

  @override
  void initState() {
    super.initState();
    _selectedTipAmount = widget.currentTipAmount;
    _tipController.text = _formatTipAmount(widget.currentTipAmount);
  }

  @override
  void dispose() {
    _tipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Add tips",
      height: 450.h,
      width: 889.w,
      content: _buildTipsContent(),
    );
  }

  Widget _buildTipsContent() {
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setModalState) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "${_selectedTipAmount.toStringAsFixed(3)} dt",
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(
              height: 255.h,
              width: 414.w,
              child: GridView.count(
                physics: NeverScrollableScrollPhysics(),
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
                      setModalState(() {
                        if (item == "<") {
                          String currentValue = _selectedTipAmount.toString();
                          if (currentValue.length > 1) {
                            currentValue = currentValue.substring(
                                0, currentValue.length - 1);
                            _selectedTipAmount =
                                double.tryParse(currentValue) ?? 0.0;
                          } else {
                            _selectedTipAmount = 0.0;
                          }
                        } else if (item == ".") {
                          if (!_selectedTipAmount.toString().contains(".")) {
                            _selectedTipAmount = double.tryParse(
                                    "${_selectedTipAmount.toString()}.") ??
                                _selectedTipAmount;
                          }
                        } else {
                          String currentValue = _selectedTipAmount.toString();

                          if (_selectedTipAmount == 0.0 && item != "0") {
                            _selectedTipAmount = double.tryParse(item) ?? 0.0;
                          } else {
                            String newValue = currentValue + item;
                            double? parsedValue = double.tryParse(newValue);

                            if (parsedValue != null &&
                                _hasValidDecimalPlaces(parsedValue) &&
                                parsedValue <= 10000.00) {
                              _selectedTipAmount = parsedValue;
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
                    onPressed: () {
                      widget.onTipAdded(0.0);
                      Navigator.pop(context);
                    },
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
                SizedBox(width: 20.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onTipAdded(_selectedTipAmount);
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
      },
    );
  }

   String _formatTipAmount(double amount) {
    return amount.toStringAsFixed(2);
  }

  bool _hasValidDecimalPlaces(double value) {
    String valueStr = value.toString();
    if (valueStr.contains('.')) {
      List<String> parts = valueStr.split('.');
      return parts[1].length <= 2;
    }
    return true;
  }
}
