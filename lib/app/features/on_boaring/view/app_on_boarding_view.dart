import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/config/utils/device_extensions.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';
import 'package:srp/generated/l10n.dart';

class AppOnBoardingView extends StatefulWidget {
  const AppOnBoardingView({super.key});

  @override
  State<AppOnBoardingView> createState() => _AppOnBoardingViewState();
}

class _AppOnBoardingViewState extends State<AppOnBoardingView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          image: DecorationImage(
            image: AssetImage(
              context.isTablet
                  ? AppImages.tabletBgImagePlaceHolder
                  : AppImages.bgPlaceHolderImage,
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(
            top: context.isTablet ? 220.h : 58.h,
            bottom: 220.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              53.h.verticalSpace,
              context.isTablet
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppImages.appIconImagePath,
                          width: 145.w,
                          height: 127.h,
                        ),
                        2.w.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Localized.of(context).app_title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontSize: 67.sp,
                                  ),
                            ),
                            Text(
                              Localized.of(context).streamline_your_operation,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 27.sp,
                                    letterSpacing: 1.6,
                                  ),
                            ),
                          ],
                        )
                      ],
                    )
                  : Column(
                      children: [
                        Center(
                          child: SvgPicture.asset(
                            AppImages.appIconImagePath,
                          ),
                        ),
                        20.h.verticalSpace,
                        Text(
                          Localized.of(context).app_description,
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontSize: 20.sp,
                                  ),
                        ),
                        Text(
                          Localized.of(context).app_slogan,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                fontSize: 12.sp,
                              ),
                        ),
                      ],
                    ),
              context.isTablet ? 114.h.verticalSpace : 180.h.verticalSpace,
              Text(
                Localized.of(context).app_marketing_slogan,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: context.isTablet ? 20.sp : 12.sp,
                      height: 2.1,
                      fontWeight: FontWeight.w500,
                    ),
                textAlign: TextAlign.center,
              ),
              context.isTablet ? 114.h.verticalSpace : 180.h.verticalSpace,
              Padding(
                padding: AppPaddings.horizontalMediumPadding,
                child: SizedBox(
                  width: context.isTablet ? 250.w : null,
                  child: ElevatedButton.icon(
                    iconAlignment: IconAlignment.end,
                    icon: SvgPicture.asset(AppImages.arrowRightIconPath),
                    onPressed: () {
                      if (AppState.isLoggedIn) {
                        context.push(AppRouter.mainManagerScreenPath);
                      } else {
                        context.push(AppRouter.authViewScreenPath);
                      }
                      SharedPreferencesManager.addBoolean(isFirstTime, true);
                    },
                    label: Text(
                      Localized.of(context).continue_text,
                    ),
                  ),
                ),
              ),
              20.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
