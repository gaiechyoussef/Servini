import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class DiscountPercentageModal extends StatefulWidget {
  final double currentPercentage;
  final Function(double) onPercentageSelected;

  const DiscountPercentageModal({
    super.key,
    required this.currentPercentage,
    required this.onPercentageSelected,
  });

  @override
  State<DiscountPercentageModal> createState() =>
      _DiscountPercentageModalState();
}

class _DiscountPercentageModalState extends State<DiscountPercentageModal> {
  double? _selectedPercentage;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Select discount",
      height: 320.h,
      width: 500.w,
      content: _buildContent(),
    );
  }

  Widget _buildContent() {
    final percentages = [10.0, 20.0, 30.0];

    return Column(
      mainAxisSize: MainAxisSize.min, 
      children: [
        SizedBox(
          height: 120.h, 
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 2,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.h,
            ),
            itemCount: percentages.length,
            itemBuilder: (context, index) {
              final percentage = percentages[index];
              final isSelected = _selectedPercentage == percentage;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedPercentage = percentage;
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
                  child: Center(
                    child: Text(
                      '${percentage.toInt()}%',
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            },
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
                onPressed: _selectedPercentage != null
                    ? () {
                        widget.onPercentageSelected(_selectedPercentage!);
                        Navigator.pop(context);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedPercentage != null
                      ? AppColors.green4CAF50
                      : AppColors.grey848584,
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
