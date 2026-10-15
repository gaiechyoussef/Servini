import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class AddPaymentMethodFooterWidget extends StatelessWidget {
  const AddPaymentMethodFooterWidget({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border.all(
          color: AppColors.greyDCDCDC,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              height: 35.h,
              width: 35.w,
              decoration: const BoxDecoration(
                color: AppColors.black0A0A0A,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add,
                color: AppColors.whiteColor,
                size: 16.sp,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            Localized.of(context).add,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.black0A0A0A,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
