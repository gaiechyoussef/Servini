import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class POSQuickActions extends StatelessWidget {
  final VoidCallback onQuickOrder;
  final Function()? onTakeaway;
  final Function()? onFirstFloor;
  final Function()? onSecondFloor;

  const POSQuickActions({
    super.key,
    required this.onQuickOrder,
    this.onTakeaway,
    this.onFirstFloor,
    this.onSecondFloor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130.w,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          _buildQuickActionButton('Quick order', AppColors.orangeFF9A00,
              AppImages.addQuickOrderPos, onQuickOrder, context),
          SizedBox(height: 12.h),
          _buildQuickActionButton('Takeaway \n&\n Delivery',
              AppColors.orangeFF6B3F, null, onTakeaway, context),
          SizedBox(height: 12.h),
          _buildQuickActionButton('First floor\n (01-20)', AppColors.blue0066FF,
              null, onFirstFloor, context),
          SizedBox(height: 12.h),
          _buildQuickActionButton(
              'Second floor\n (20-40)',
              const Color.fromARGB(255, 160, 16, 243),
              null,
              onSecondFloor,
              context),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(String label, Color color, String? iconPath,
      VoidCallback? onTap, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 118.h,
          width: 114.w,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              iconPath != null ? ThemedSvg(iconPath) : const SizedBox(),
              SizedBox(width: 8.w),
              Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
