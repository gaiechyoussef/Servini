import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_staff/hr_staff_bloc.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_staff/hr_staff_state.dart';
import 'package:srp/app/features/hr/presentation/widgets/tablet/tablet_hr_staff_review_widget.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/generated/l10n.dart';

class TabletHrStaffProfileDetailsView extends StatelessWidget {
  const TabletHrStaffProfileDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HrStaffBloc(),
      child: BlocConsumer<HrStaffBloc, HrStaffState>(
        listener: (context, state) {},
        builder: (context, state) {
          final hrStaffBloc = context.read<HrStaffBloc>();

          return Container(
            color: context.read<MainAppBloc>().state.isDarkMode
                ? AppColors.blackColor
                : AppColors.whiteColor,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: Container(
                                width: 40.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.blackE3E3E3,
                                    width: 1,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: AppColors.blackColor,
                                ),
                              ),
                            ),
                          ),
                          8.w.horizontalSpace,
                          Text(
                            Localized.of(context).staff_profiles,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          Localized.of(context).edit,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                color: AppColors.orangeFF6B3F,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 28.h,
                      horizontal: 8.w,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: AppBorderRadius.regularBorderRadius,
                      border: Border.all(
                        color: AppColors.blackE3E3E3,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Wrap(
                              children: [
                                Image.asset(
                                  AppImages.avatarImagePth,
                                  width: 100.w,
                                  height: 100.h,
                                ),
                                16.w.horizontalSpace,
                                Padding(
                                  padding: EdgeInsets.only(top: 18.h),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'omarbenahmed@gmail.com',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontSize: 14.sp,
                                              color: AppColors.blue64748B,
                                            ),
                                      ),
                                      4.h.verticalSpace,
                                      Text(
                                        'Waiter',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontSize: 14.sp,
                                              color: AppColors.blue64748B,
                                            ),
                                      ),
                                      4.h.verticalSpace,
                                      Text(
                                        '+ 216 587 458',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontSize: 14.sp,
                                              color: AppColors.blue64748B,
                                            ),
                                      ),
                                      4.h.verticalSpace,
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: 6.w,
                                            height: 6.h,
                                            decoration: const BoxDecoration(
                                              color: AppColors.green28A745,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          5.w.horizontalSpace,
                                          Text(
                                            'Online',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontSize: 14.sp,
                                                  color: AppColors.blue64748B,
                                                ),
                                          ),
                                          8.w.horizontalSpace,
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: List.generate(
                                5,
                                (index) => Padding(
                                  padding: EdgeInsets.only(right: 2.w),
                                  child: SvgPicture.asset(
                                    index < 4
                                        ? AppImages.starIconFilled
                                        : AppImages.emptystarIcon,
                                  ),
                                ),
                              ),
                            ),
                            Wrap(
                              children: [
                                Container(
                                  width: 45.w,
                                  height: 45.h,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        AppBorderRadius.normalBorderRadius,
                                    border: Border.all(
                                      color: AppColors.blackC348212E,
                                      width: 1,
                                    ),
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      AppImages.facebookIconPath,
                                      width: 22.w,
                                      height: 20.h,
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),
                                12.w.horizontalSpace,
                                Container(
                                  width: 45.w,
                                  height: 45.h,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        AppBorderRadius.normalBorderRadius,
                                    color: AppColors.whiteColor,
                                    border: Border.all(
                                      color: AppColors.blackC348212E,
                                      width: 1,
                                    ),
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      AppImages.googleIconPath,
                                      width: 22.w,
                                      height: 20.h,
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),
                                12.w.horizontalSpace,
                                Container(
                                  width: 45.w,
                                  height: 45.h,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        AppBorderRadius.normalBorderRadius,
                                    color: AppColors.whiteColor,
                                    border: Border.all(
                                      color: AppColors.blackC348212E,
                                      width: 1,
                                    ),
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      AppImages.tiktokIcon,
                                      width: 22.w,
                                      height: 20.h,
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),
                                12.w.horizontalSpace,
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  14.h.verticalSpace,
                  Text(
                    Localized.of(context).comments,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: 24.h),
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: 8.w,
                          runSpacing: 12.h,
                          children: hrStaffBloc.staffReviews
                              .map(
                                (e) => TabletHrStaffReviewWidget(
                                  currentReview: e,
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
