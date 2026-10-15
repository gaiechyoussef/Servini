import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/responsive.dart';

class BusinessCompletionScreen extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const BusinessCompletionScreen({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  Widget _buildContent(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Thank You',
          style: TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.bold,
            fontSize: Responsive.isMobile(context) ? 32.sp : 20.sp,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20.h),
        Text(
          'For Your Inscription At Servini ERP',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: Responsive.isMobile(context) ? 18.sp : 24.sp,
            color: AppColors.whiteColor,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 40.h),
        Column(
          children: [
            Text(
              'We will back to you as soon as possible',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: AppColors.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'Keep on eye in your email',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: AppColors.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              'dalibenahmd@gmail.com',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: AppColors.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'or your phone +216 95653698 for a call.',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: AppColors.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            Text(
              'Thanks for your waiting.',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16.sp,
                color: AppColors.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        SizedBox(height: 40.h),
        Container(
          width: Responsive.isMobile(context) ? 327.w : 800,
          height: Responsive.isMobile(context) ? 200.h : 329,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            image: const DecorationImage(
              image: AssetImage(AppImages.completionImage),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: _buildContent(context),
        ),
      ),
    );
  }
}
