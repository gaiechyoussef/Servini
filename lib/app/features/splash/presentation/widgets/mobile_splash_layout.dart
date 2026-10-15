import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/theme/light_theme/app_light_text_theme.dart';
import 'package:srp/generated/l10n.dart';
import 'spinning_wheel_animation.dart';

class SplashMobileLayout extends StatefulWidget {
  const SplashMobileLayout({super.key});

  @override
  State<SplashMobileLayout> createState() => _SplashMobileLayoutState();
}

class _SplashMobileLayoutState extends State<SplashMobileLayout> {
  final List<String> businessTypes = [
    'RESTAURANT',
    'SHOP',
    'FAST FOOD',
    'TEA LOUNGE',
    'BAKERY',
    'COFFEE SHOP',
    'BAR',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.primaryColor,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                '${AppImages.iconsFolder}/srp.svg',
                width: 150.w,
                height: 150.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.whiteColor,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(height: 80.h),
              Column(
                children: [
                  Text(
                    Localized.of(context).splash_before,
                    style: AppTextTheme.textThemeLight.displayMedium!.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.0,
                      height: 1.3,
                      fontSize: 22.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 50.h),
                  Container(
                    height: 140.h,
                    width: double.infinity,
                    alignment: Alignment.center,
                    child: SpinningWheelAnimation(
                      options: businessTypes
                          .map(
                            (type) => Container(
                              alignment: Alignment.center,
                              child: Text(
                                type,
                                style: AppTextTheme.textThemeLight.displayLarge!
                                    .copyWith(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 32.sp,
                                  letterSpacing: 2.5,
                                  height: 1.0,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                          .toList(),
                      duration: const Duration(seconds: 6),
                      itemExtent: 40.h,
                    ),
                  ),
                  SizedBox(height: 50.h),
                  Text(
                    Localized.of(context).splash_after,
                    style: AppTextTheme.textThemeLight.displayMedium!.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.0,
                      height: 1.3,
                      fontSize: 22.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
