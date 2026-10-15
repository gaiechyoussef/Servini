import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/generated/l10n.dart';

class TabletWelcomeView extends StatefulWidget {
  const TabletWelcomeView({super.key});

  @override
  State<TabletWelcomeView> createState() => _TabletWelcomeViewState();
}

class _TabletWelcomeViewState extends State<TabletWelcomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      floatingActionButton: SizedBox(
        width: 250.w,
        height: 50.h,
        child: ElevatedButton(
          onPressed: () =>
              context.push(AppRouter.businessOnboardingFlowScreenPath),
          child: Text(
            Localized.of(context).continue_text,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          150.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SvgPicture.asset(
                  AppImages.appIconImagePath,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'SERVINI RESOURCE PLANING',
                        style:
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                  fontSize: 26.sp,
                                  color: AppColors.whiteColor,
                                ),
                      ),
                    ],
                  ),
                  Text(
                    Localized.of(context).app_slogan,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontSize: 15.sp,
                        ),
                  ),
                ],
              ),
            ],
          ),
          80.h.verticalSpace,
          Text(
            'Servini team congratulates you!',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 26.sp,
                  color: AppColors.whiteColor,
                ),
          ),
          200.h.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 38.0),
            child: Text(
              Localized.of(context).welcome_servini,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    height: 1.6,
                    fontSize: 18.sp,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
