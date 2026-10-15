import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/refund/mobile_refund_method_option.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class MobileRefundMethodSelection extends StatelessWidget {
  final List<OrderItem> selectedItems;
  final String? selectedRefundMethod;
  final Function(String) onRefundMethodChanged;
  final VoidCallback onBack;
  final VoidCallback onRefund;

  const MobileRefundMethodSelection({
    super.key,
    required this.selectedItems,
    required this.selectedRefundMethod,
    required this.onRefundMethodChanged,
    required this.onBack,
    required this.onRefund,
  });

  @override
  Widget build(BuildContext context) {
    final refundTotal = selectedItems
        .where((item) => item.isPaid)
        .fold(0.0, (sum, item) => sum + item.totalPrice);

    return Column(
      children: [
        // Header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back, color: AppColors.whiteColor),
              ),
              Expanded(
                child: Text(
                  'Refund Method',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            'Total: ${refundTotal.toStringAsFixed(2)} DT',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor.withOpacity(0.7),
                ),
          ),
        ),
        SizedBox(height: 24.h),

        // Refund Method Options
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                MobileRefundMethodOption(
                  title: 'Cash',
                  iconPath: AppImages.cashIcon,
                  isSelected: selectedRefundMethod == 'Cash',
                  onTap: () => onRefundMethodChanged('Cash'),
                ),
                SizedBox(height: 12.h),
                MobileRefundMethodOption(
                  title: "Bon d'achat",
                  iconPath: null,
                  isSelected: selectedRefundMethod == "Bon d'achat",
                  onTap: () => onRefundMethodChanged("Bon d'achat"),
                ),
                SizedBox(height: 12.h),
                MobileRefundMethodOption(
                  title: 'Points fidélité',
                  iconPath: null,
                  isSelected: selectedRefundMethod == 'Points fidélité',
                  onTap: () => onRefundMethodChanged('Points fidélité'),
                ),
              ],
            ),
          ),
        ),

        // Refund Button
        Padding(
          padding: EdgeInsets.all(16.w),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: selectedRefundMethod != null ? onRefund : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.green4CAF50,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'Refund',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ),
        ),
        SizedBox(height: 24.h),
      ],
    );
  }
}

