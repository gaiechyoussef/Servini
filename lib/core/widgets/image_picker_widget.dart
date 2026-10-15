import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class ImagePickerWidget extends StatelessWidget {
  const ImagePickerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.greyEBEEF1, width: 1.5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Localized.of(context).image_upload_instruction,
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.black1C1C1C,
              height: 1.5,
              fontWeight: FontWeight.w400,
            ),
          ),
          24.h.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  color: AppColors.greyF0F0F0,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: AppColors.greyD0D0D0, width: 1),
                ),
                child: Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 48.sp,
                    color: AppColors.greyD0D0D0,
                  ),
                ),
              ),
              SizedBox(width: 24.w),

              // Button and file status
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.greyD0D0D0, width: 1),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {},
                              borderRadius: BorderRadius.circular(6.r),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 12.h),
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Text(
                                  Localized.of(context).choose_file,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.black1C1C1C,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Text(
                          Localized.of(context).no_file_chosen,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.greyD0D0D0,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
