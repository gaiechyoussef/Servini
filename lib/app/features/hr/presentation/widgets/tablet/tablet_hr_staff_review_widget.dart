import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/hr/domain/staff_review_entity.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';

class TabletHrStaffReviewWidget extends StatelessWidget {
  const TabletHrStaffReviewWidget({
    required this.currentReview,
    super.key,
  });
  final StaffReviewEntity currentReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 363.w,
      height: 156.h,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.read<MainAppBloc>().state.isDarkMode
              ? AppColors.whiteColor
              : AppColors.transparentColor,
        ),
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.avatarImagePth,
                width: 50.w,
                height: 50.h,
              ),
              12.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          currentReview.name ?? placeHolder,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackColor,
                              ),
                        ),
                        Text(
                          currentReview.reviewDate ?? placeHolder,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blue64748B,
                              ),
                        ),
                      ],
                    ),
                    6.h.verticalSpace,
                    Text(
                      currentReview.reviewComment ?? placeHolder,
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blue64748B,
                                height: 1.6,
                              ),
                    ),
                    6.h.verticalSpace,
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        5,
                        (index) => Padding(
                          padding: EdgeInsets.only(right: 2.w),
                          child: SvgPicture.asset(
                            (index < (currentReview.ratingNumber ?? 0))
                                ? AppImages.starIconFilled
                                : AppImages.emptystarIcon,
                          ),
                        ),
                      ),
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
