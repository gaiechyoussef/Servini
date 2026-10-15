import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class CustomBottomSheet extends StatelessWidget {
  final String title;
  final Widget content;
  final double? height;
  final double? width;

  const CustomBottomSheet({
    super.key,
    required this.title,
    required this.content,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          constraints: BoxConstraints(
            maxHeight: height ?? MediaQuery.of(context).size.height * 0.65,
          ),
          width: width ?? MediaQuery.of(context).size.width * 0.9,
          decoration: BoxDecoration(
            color: AppColors.black212121.withOpacity(0.92),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(top: 12.h),
                width: 120.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey848584,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  children: [
                    Text(
                      title,
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.w400,
                              ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: content,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
