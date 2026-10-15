import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class DebiteurModal extends StatefulWidget {
  final Function(String) onDebiteurSelected;

  const DebiteurModal({
    super.key,
    required this.onDebiteurSelected,
  });

  @override
  State<DebiteurModal> createState() => _DebiteurModalState();
}

class _DebiteurModalState extends State<DebiteurModal> {
  String? _selectedDebiteur;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Select débiteur",
      width: 600.w,
      content: _buildDebiteurContent(),
    );
  }

  Widget _buildDebiteurContent() {
    final customers = [
      {'name': 'Sami Jaziri', 'id': 'customer_1'},
      {'name': 'Salma Jaziri', 'id': 'customer_2'},
      {'name': 'Ahmed Ben Ali', 'id': 'customer_3'},
      {'name': 'Fatma Khelil', 'id': 'customer_4'},
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < customers.length; i++) ...[
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedDebiteur = customers[i]['id'];
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
              decoration: BoxDecoration(
                color: _selectedDebiteur == customers[i]['id']
                    ? AppColors.blue0066FF.withOpacity(0.1)
                    : AppColors.grey848584.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: _selectedDebiteur == customers[i]['id']
                      ? AppColors.blue0066FF
                      : AppColors.grey848584,
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    backgroundColor: AppColors.blue0066FF,
                    child: Icon(
                      Icons.person,
                      color: AppColors.whiteColor,
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      customers[i]['name']!,
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (i != customers.length - 1) SizedBox(height: 12.h),
        ],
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
                onPressed: _selectedDebiteur != null
                    ? () {
                        widget.onDebiteurSelected(_selectedDebiteur!);
                        Navigator.pop(context);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedDebiteur != null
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
    );
  }
}
