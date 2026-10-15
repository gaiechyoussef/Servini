import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class PaymentMethodNameCellWidget extends StatelessWidget {
  const PaymentMethodNameCellWidget({
    super.key,
    this.paymentMethod,
    required this.isEditing,
    this.controller,
    this.hintText,
  });

  final dynamic paymentMethod;
  final bool isEditing;
  final TextEditingController? controller;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: isEditing
            ? TextField(
                controller: controller,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.blue64748B,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                decoration: InputDecoration(
                  hintText: hintText,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: const BorderSide(color: AppColors.greyD0D0D0),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 8.h,
                  ),
                ),
              )
            : Text(
                paymentMethod?.name ?? '',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.blue64748B,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
              ),
      ),
    );
  }
}
