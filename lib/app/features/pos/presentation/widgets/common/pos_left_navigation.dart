import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class POSLeftNavigation extends StatelessWidget {
  final String selectedMode;
  final String? selectedTable;
  final String? selectedTableForPayment;
  final List<dynamic> tableOrders;
  final bool shouldShowAssistBadge;
  final Function(String) onModeChanged;
  final Function()? onNavigateToBalance;

  const POSLeftNavigation({
    super.key,
    required this.selectedMode,
    this.selectedTable,
    this.selectedTableForPayment,
    required this.tableOrders,
    required this.shouldShowAssistBadge,
    required this.onModeChanged,
    this.onNavigateToBalance,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(
        width: 143.w,
        decoration: BoxDecoration(
          color: AppColors.black212121,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          children: [
            _buildNavButton(
                'Select',
                AppImages.selectIconPos,
                AppColors.blue0066FF,
                selectedMode == 'select',
                () => onModeChanged('select'),
                context),
            _buildNavButton(
                'Order',
                AppImages.orderPos,
                selectedTable != null
                    ? AppColors.yellowE0B100
                    : AppColors.grey848584,
                selectedMode == 'order',
                selectedTable != null ? () => onModeChanged('order') : null,
                context),
            _buildNavButton(
                'Payment',
                AppImages.paymentPos,
                selectedTableForPayment != null && tableOrders.isNotEmpty
                    ? AppColors.green4CAF50
                    : AppColors.grey848584,
                selectedMode == 'payment',
                selectedTableForPayment != null && tableOrders.isNotEmpty
                    ? () => onModeChanged('payment')
                    : null,
                context),
            _buildNavButtonWithBadge(
                'Assist',
                AppImages.assistPos,
                AppColors.redB42B30,
                selectedMode == 'assist',
                shouldShowAssistBadge,
                () => onModeChanged('assist'),
                context),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(String label, String iconPach, Color color,
      bool isSelected, VoidCallback? onTap, BuildContext context) {
    final isDisabled = onTap == null;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 200.h,
            width: 117.w,
            decoration: BoxDecoration(
              color: isSelected
                  ? color
                  : (isDisabled
                      ? AppColors.grey848584.withOpacity(0.5)
                      : AppColors.grey848584),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ThemedSvg(iconPach),
                SizedBox(height: 8.h),
                Text(
                  label,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: isDisabled
                            ? AppColors.whiteColor.withOpacity(0.5)
                            : null,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavButtonWithBadge(
      String label,
      String iconPath,
      Color color,
      bool isSelected,
      bool hasBadge,
      VoidCallback onTap,
      BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 200.h,
            width: 117.w,
            decoration: BoxDecoration(
              color: isSelected ? color : AppColors.grey848584,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ThemedSvg(iconPath),
                      SizedBox(height: 8.h),
                      Text(
                        label,
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(
                                fontSize: 16.sp, fontWeight: FontWeight.w600),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                if (hasBadge)
                  Positioned(
                    top: 4.h,
                    right: 4.w,
                    child: Container(
                      width: 12.w,
                      height: 12.w,
                      decoration: const BoxDecoration(
                        color: AppColors.redB42B30,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
