import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class OffreModal extends StatefulWidget {
  final Function(String) onOffreSelected;

  const OffreModal({
    super.key,
    required this.onOffreSelected,
  });

  @override
  State<OffreModal> createState() => _OffreModalState();
}

class _OffreModalState extends State<OffreModal> {
  String? _selectedOffre;

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: "Select offre",
      width: 500.w,
      content: _buildOffreContent(),
    );
  }

  Widget _buildOffreContent() {
    final offres = ['Offre X', 'Offre Y', 'Offre Z'];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < offres.length; i++) ...[
          GestureDetector(
            onTap: () {
              setState(() {
                _selectedOffre = offres[i];
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              decoration: BoxDecoration(
                color: _selectedOffre == offres[i]
                    ? AppColors.blue0066FF.withOpacity(0.1)
                    : AppColors.grey848584.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: _selectedOffre == offres[i]
                      ? AppColors.blue0066FF
                      : AppColors.grey848584,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  offres[i],
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          if (i != offres.length - 1) SizedBox(height: 12.h),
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
                onPressed: _selectedOffre != null
                    ? () {
                        widget.onOffreSelected(_selectedOffre!);
                        Navigator.pop(context);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedOffre != null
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
