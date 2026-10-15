import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/enums/sign_in_provider_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/or_widget.dart';
import 'package:srp/generated/l10n.dart';

class AuthMobileLayout extends StatelessWidget {
  const AuthMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          56.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppImages.appIconWithFilledBagroundIconPath,
              ),
              6.w.horizontalSpace,
              Text(
                Localized.of(context).app_title,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 24.sp,
                      color: AppColors.primaryColor,
                    ),
              )
            ],
          ),
          72.h.verticalSpace,
          Text(
            Localized.of(context).login_screen_title,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            Localized.of(context).login_enter_credential,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          72.h.verticalSpace,
          OutlinedButton.icon(
            onPressed: () {},
            icon: SvgPicture.asset(
              AppImages.appleIconPath,
            ),
            label: Text(
              Localized.of(context).sign_in_with(
                SignInProviderEnum.Apple.name,
              ),
            ),
          ),
          12.h.verticalSpace,
          OutlinedButton.icon(
            icon: SvgPicture.asset(AppImages.googleIconPath),
            onPressed: () {},
            label: Text(
              Localized.of(context).sign_in_with(
                SignInProviderEnum.Google.name,
              ),
            ),
          ),
          12.h.verticalSpace,
          OutlinedButton.icon(
            icon: SvgPicture.asset(
              AppImages.facebookIconPath,
            ),
            onPressed: () {},
            label: Text(
              Localized.of(context).sign_in_with(
                SignInProviderEnum.Facebook.name,
              ),
            ),
          ),
          12.h.verticalSpace,
          44.h.verticalSpace,
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blackC348212E.withValues(alpha: 0.18),
                  offset: const Offset(0, 4),
                  blurRadius: 6,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () => context.push(AppRouter.mobileSigninScreenPath),
              child: Text(
                Localized.of(context).or_login_with_email,
              ),
            ),
          ),
          54.h.verticalSpace,
          const OrDivider(),
          57.h.verticalSpace,
          GestureDetector(
            onTap: () => context.push(AppRouter.mobileSignupScreenPath),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: Localized.of(context).dont_have_account,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(),
                  ),
                  WidgetSpan(
                    child: 2.w.horizontalSpace,
                  ),
                  TextSpan(
                    text: Localized.of(context).create_account,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: AppColors.redE14D5A,
                        ),
                  ),
                ],
              ),
            ),
          ),
          42.h.verticalSpace,
          Text(
            Localized.of(context).accept_privacy_terms,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 12.sp,
                ),
            textAlign: TextAlign.center,
          ),
          24.h.verticalSpace,
        ],
      ),
    );
  }
}
