import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/generated/l10n.dart';

class BottomStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final String? previousText;
  final String? nextText;
  final bool isNextEnabled;
  final bool isPreviousEnabled;

  const BottomStepper({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.onPrevious,
    this.onNext,
    this.previousText,
    this.nextText,
    this.isNextEnabled = true,
    this.isPreviousEnabled = true,
  });

  Widget _buildMobileLayout() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isPreviousEnabled
                      ? AppColors.secondaryColor
                      : AppColors.greyD0D0D0,
                ),
                child: IconButton(
                  onPressed: isPreviousEnabled ? onPrevious : null,
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColors.whiteColor,
                    size: 24,
                  ),
                ),
              ),

              // Next button (circular)
              Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isNextEnabled
                      ? AppColors.secondaryColor
                      : AppColors.greyD0D0D0,
                ),
                child: IconButton(
                  onPressed: isNextEnabled ? onNext : null,
                  icon: const Icon(
                    Icons.arrow_forward,
                    color: AppColors.whiteColor,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          /// Stepper indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalSteps, (index) {
              final isActive = index < currentStep;
              final isCurrent = index == currentStep - 1;

              return Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: 40.28,
                height: 7.32,
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.secondaryColor
                      : AppColors.greyD0D0D0,
                  borderRadius: BorderRadius.circular(4.r),
                  border: isCurrent
                      ? Border.all(color: AppColors.primaryColor, width: 1.5)
                      : null,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletDesktopLayout() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: isPreviousEnabled ? onPrevious : null,
                  icon: const Icon(Icons.arrow_back, size: 20),
                  label: Text(previousText ?? 'Prev'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.secondaryColor),
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: isNextEnabled ? onNext : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryColor,
                    foregroundColor: AppColors.whiteColor,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(nextText ?? Localized.current.next),
                      SizedBox(width: 8.w),
                      const Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          /// Stepper indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalSteps, (index) {
              final isActive = index < currentStep;
              final isCurrent = index == currentStep - 1;

              return Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: 40.28,
                height: 7.32,
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.secondaryColor
                      : AppColors.greyD0D0D0,
                  borderRadius: BorderRadius.circular(4.r),
                  border: isCurrent
                      ? Border.all(color: AppColors.primaryColor, width: 1.5)
                      : null,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Responsive.isMobile(context)
        ? _buildMobileLayout()
        : _buildTabletDesktopLayout();
  }
}
