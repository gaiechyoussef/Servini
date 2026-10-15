import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class MobileTransactionBottomActions extends StatelessWidget {
  final VoidCallback onPrint;
  final VoidCallback onGenerateInvoice;
  final VoidCallback onCancelTicket;

  const MobileTransactionBottomActions({
    super.key,
    required this.onPrint,
    required this.onGenerateInvoice,
    required this.onCancelTicket,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = 24.w * 2;
    final buttonSpacing = 12.w * 2;
    final buttonWidth = (screenWidth - horizontalPadding - buttonSpacing) / 3;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.black212121,
        border: Border(
          top: BorderSide(
            color: AppColors.grey848584,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: buttonWidth,
            child: _buildActionButton(
              context,
              label: 'Print',
              color: AppColors.blackColor,
              icon: Icons.print,
              onTap: onPrint,
            ),
          ),
          SizedBox(
            width: buttonWidth,
            child: _buildActionButton(
              context,
              label: 'Generate invoice',
              color: AppColors.blue0066FF,
              icon: Icons.description,
              onTap: onGenerateInvoice,
            ),
          ),
          SizedBox(
            width: buttonWidth,
            child: _buildActionButton(
              context,
              label: 'Cancel ticket',
              color: AppColors.redB42B30,
              icon: Icons.cancel,
              onTap: onCancelTicket,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: AppColors.whiteColor,
              size: 20.w,
            ),
            SizedBox(height: 4.h),
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 10.sp,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

