import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/settings/view/widgets/common/profile_data_items_widget.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/singletons/store_manager.dart';
import 'package:srp/generated/l10n.dart';

class TabletStoreProfileDataWidget extends StatelessWidget {
  const TabletStoreProfileDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.normalBorderRadius,
        color: context.read<MainAppBloc>().state.isDarkMode
            ? AppColors.blackColor
            : AppColors.whiteColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          21.h.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 80.w),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 125.w,
                  height: 120.h,
                  decoration: const BoxDecoration(
                    shape: BoxShape.rectangle,
                    image: DecorationImage(
                      image: AssetImage(
                        AppImages.bgPlaceHolderImage,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  right: -20.w,
                  top: 15.h,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: const BoxDecoration(
                            color: AppColors.black2D303E,
                            shape: BoxShape.rectangle,
                            borderRadius: AppBorderRadius.normalBorderRadius,
                          ),
                          child: Center(
                            child: SizedBox(
                              width: 12.w,
                              height: 12.h,
                              child: SvgPicture.asset(
                                AppImages.galleryIconPath,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),
                      40.h.verticalSpace,
                      Container(
                        width: 17.w,
                        height: 17.h,
                        decoration: BoxDecoration(
                          color: AppColors.green5ADE4A,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  AppColors.blackColor.withValues(alpha: 0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Container(
                          width: 17.w,
                          height: 17.h,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.green5ADE4A,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          40.h.verticalSpace,
          Text(
            StoreManager.instance.storeName,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 16.sp,
                ),
          ),
          8.h.verticalSpace,
          Text(
            'Restaurent / Coffee',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
          ),
          20.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                  borderRadius: AppBorderRadius.normalBorderRadius,
                  color: AppColors.whiteColor,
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
                  borderRadius: AppBorderRadius.normalBorderRadius,
                  color: AppColors.whiteColor,
                  border: Border.all(
                    color: AppColors.blackC348212E,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppImages.instagramIconPath,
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
                  borderRadius: AppBorderRadius.normalBorderRadius,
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
            ],
          ),
          20.h.verticalSpace,
          Container(
            width: 265.w,
            height: 43.h,
            decoration: const BoxDecoration(
              color: AppColors.whiteE7E7E7,
              borderRadius: AppBorderRadius.regularBorderRadius,
            ),
            child: Center(
              child: Text(
                Localized.of(context).profile_details,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ),
          22.h.verticalSpace,
          ProfileDataItemsWidget(
            iconPath: AppImages.mailIconPath,
            text: StoreManager.instance.storeEmailAddress,
          ),
          SizedBox(height: 8.h),
          ProfileDataItemsWidget(
            iconPath: AppImages.locationIconPath,
            text: StoreManager.instance.storeAddress,
          ),
          SizedBox(height: 8.h),
          ProfileDataItemsWidget(
            iconPath: AppImages.faxIconPath,
            text: StoreManager.instance.phoneNumber,
          ),
          SizedBox(height: 8.h),
          ProfileDataItemsWidget(
            iconPath: AppImages.phoneIconPath,
            text: StoreManager.instance.phoneNumber,
          ),
          20.h.verticalSpace,
          Text(
            'Account signed since 2024',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                ),
          ),
          20.h.verticalSpace,
        ],
      ),
    );
  }
}
