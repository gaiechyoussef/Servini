import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/splash/bloc/splash_bloc.dart';
import 'package:srp/app/features/splash/bloc/splash_event.dart';
import 'package:srp/app/features/splash/bloc/splash_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/theme/light_theme/app_light_text_theme.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';
import 'spinning_wheel_animation.dart';

class SplashTabletteLayout extends StatelessWidget {
  const SplashTabletteLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SplashBloc>()..add(FetchStoreList()),
      child: const _SplashTabletteLayoutContent(),
    );
  }
}

class _SplashTabletteLayoutContent extends StatefulWidget {
  const _SplashTabletteLayoutContent();

  @override
  State<_SplashTabletteLayoutContent> createState() =>
      _SplashTabletteLayoutContentState();
}

class _SplashTabletteLayoutContentState
    extends State<_SplashTabletteLayoutContent> {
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
    return BlocConsumer<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashLoaded) {
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              // Navigator.pushReplacementNamed(context, '/home');
            }
          });
        } else if (state is SplashError) {
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              // Navigator.pushReplacementNamed(context, '/error');
            }
          });
        }
      },
      builder: (context, state) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.primaryColor,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppImages.appIconWithTitleIconPath,
                    width: 200.w,
                    height: 200.h,
                    colorFilter: const ColorFilter.mode(
                      AppColors.whiteColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(height: 100.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        Localized.of(context).splash_before,
                        style:
                            AppTextTheme.textThemeLight.displayLarge!.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 22.sp,
                          letterSpacing: 2.0,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 120.h,
                        width: 300.w,
                        child: SpinningWheelAnimation(
                          options: businessTypes
                              .map(
                                (type) => Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    type,
                                    style: AppTextTheme
                                        .textThemeLight.displayLarge!
                                        .copyWith(
                                      color: AppColors.whiteColor,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 32.sp,
                                      letterSpacing: 3.0,
                                      height: 1.2,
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
                      Text(
                        Localized.of(context).splash_after,
                        style:
                            AppTextTheme.textThemeLight.displayLarge!.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 22.sp,
                          letterSpacing: 2.0,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  if (state is SplashLoading)
                    Padding(
                      padding: EdgeInsets.only(top: 40.h),
                      child: const CircularProgressIndicator(
                        color: AppColors.whiteColor,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
