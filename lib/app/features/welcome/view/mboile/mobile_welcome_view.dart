import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/generated/l10n.dart';

class MobileWelcomeView extends StatefulWidget {
  const MobileWelcomeView({super.key});

  @override
  State<MobileWelcomeView> createState() => _MobileWelcomeViewState();
}

class _MobileWelcomeViewState extends State<MobileWelcomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          200.h.verticalSpace,
          Center(
            child: SvgPicture.asset(
              AppImages.appIconImagePath,
            ),
          ),
          15.h.verticalSpace,
          Text(
            Localized.of(context).app_description,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 20.sp,
                ),
          ),
          Text(
            Localized.of(context).app_slogan,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 10.sp,
                ),
          ),
          104.h.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 38.0),
            child: Text(
              Localized.of(context).welcome_servini,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    height: 1.6,
                    fontSize: 14.sp,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          45.h.verticalSpace,
          Padding(
            padding: AppPaddings.horizontalMediumPadding,
            child: ElevatedButton(
              onPressed: () =>
                  context.push(AppRouter.businessOnboardingFlowScreenPath),
              child: Text(
                Localized.of(context).continue_text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
