import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/auth/presentation/view/sign_up_view.dart';
import 'package:srp/app/features/auth/presentation/widgets/tablet/widgets.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/enums/sign_in_provider_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/or_widget.dart';
import 'package:srp/core/widgets/social_button.dart';
import 'package:srp/generated/l10n.dart';

class AuthTabletLayout extends StatefulWidget {
  const AuthTabletLayout({super.key});

  @override
  State<AuthTabletLayout> createState() => _AuthTabletLayoutState();
}

class _AuthTabletLayoutState extends State<AuthTabletLayout> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  AuthDrawerType? _activeDrawer;

  void _showLoginDrawer() {
    setState(() {
      _activeDrawer = AuthDrawerType.login;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scaffoldKey.currentState?.openEndDrawer();
    });
  }

  void _closeDrawer() {
    _scaffoldKey.currentState?.closeEndDrawer();
    setState(() {
      _activeDrawer = null;
    });
  }

  void _switchToSignup() {
    _scaffoldKey.currentState?.closeEndDrawer();

    Future.delayed(const Duration(milliseconds: 250), () {
      setState(() {
        _activeDrawer = AuthDrawerType.signup;
      });
      _scaffoldKey.currentState?.openEndDrawer();
    });
  }

  void _switchToForgotPassword() {
    _scaffoldKey.currentState?.closeEndDrawer();

    Future.delayed(const Duration(milliseconds: 250), () {
      setState(() {
        _activeDrawer = AuthDrawerType.resetPassword;
      });
      _scaffoldKey.currentState?.openEndDrawer();
    });
  }

  void _switchToTabletForgotPasswordOtp() {
    _scaffoldKey.currentState?.closeEndDrawer();

    Future.delayed(const Duration(milliseconds: 250), () {
      setState(() {
        _activeDrawer = AuthDrawerType.tabletForgotPasswordOtp;
      });
      _scaffoldKey.currentState?.openEndDrawer();
    });
  }

  void _switchToTabletNewPassword() {
    _scaffoldKey.currentState?.closeEndDrawer();

    Future.delayed(const Duration(milliseconds: 250), () {
      setState(() {
        _activeDrawer = AuthDrawerType.newPassword;
      });
      _scaffoldKey.currentState?.openEndDrawer();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.read<MainAppBloc>().state.isDarkMode
          ? AppColors.blackColor
          : AppColors.whiteColor,
      key: _scaffoldKey,
      endDrawer: _activeDrawer != null
          ? AuthDrawer(
              type: _activeDrawer!,
              isVisible: true,
              onClose: _closeDrawer,
              child: _activeDrawer == AuthDrawerType.login
                  ? TabletLoginForm(
                      onClose: _closeDrawer,
                      onSignUpTap: _switchToSignup,
                      onForgotPasswordTap: _switchToForgotPassword,
                    )
                  : _activeDrawer == AuthDrawerType.signup
                      ? SignUpView(
                          onClose: _closeDrawer,
                        )
                      : _activeDrawer == AuthDrawerType.resetPassword
                          ? TabletForgotPasswordSideBar(
                              onTap: _switchToTabletForgotPasswordOtp,
                            )
                          : _activeDrawer ==
                                  AuthDrawerType.tabletForgotPasswordOtp
                              ? TabletForgotPasswordOtpSideBar(
                                  onTap: _switchToTabletNewPassword,
                                )
                              : _activeDrawer == AuthDrawerType.newPassword
                                  ? TabletNewPasswordView(
                                      onTap: () {},
                                    )
                                  : const SizedBox.shrink(),
            )
          : null,
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  40.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppImages.redAppLogoIconPath,
                        width: 60.w,
                        height: 60.h,
                      ),
                      2.w.horizontalSpace,
                      Column(
                        spacing: 0,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            Localized.of(context).app_title.toUpperCase(),
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontSize: 20,
                                  height: 0,
                                  color: AppColors.primaryColor,
                                ),
                          ),
                          Text(
                            Localized.of(context).streamline_your_operation,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  height: 0,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.primaryColor,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  36.h.verticalSpace,
                  Text(
                    Localized.of(context).login_screen_title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  4.h.verticalSpace,
                  Text(
                    Localized.of(context).login_enter_credential,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  36.h.verticalSpace,
                  SocialButton(
                    width: 489.w,
                    iconPath: AppImages.appleIconPath,
                    providerName: SignInProviderEnum.Apple.name,
                  ),
                  16.h.verticalSpace,
                  SocialButton(
                    width: 489.w,
                    iconPath: AppImages.googleIconPath,
                    providerName: SignInProviderEnum.Google.name,
                  ),
                  16.h.verticalSpace,
                  SocialButton(
                    width: 489.w,
                    iconPath: AppImages.facebookIconPath,
                    providerName: SignInProviderEnum.Facebook.name,
                  ),
                  52.h.verticalSpace,
                  Container(
                    height: 64.h,
                    width: 489.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      boxShadow: [
                        BoxShadow(
                          color:
                              AppColors.blackC348212E.withValues(alpha: 0.18),
                          offset: const Offset(0, 4),
                          blurRadius: 6,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _showLoginDrawer,
                      child: Text(
                        Localized.of(context).or_login_with_email,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 36.h),
                    child: const OrDivider(),
                  ),
                  GestureDetector(
                    onTap: _switchToSignup,
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: Localized.of(context).dont_have_account,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                  ),
                            ),
                            TextSpan(
                              text: Localized.of(context).create_account,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: AppColors.redE14D5A,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  32.h.verticalSpace,
                  Text(
                    Localized.of(context).accept_privacy_terms,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  20.h.verticalSpace,
                ],
              ),
            ),
          ),
          const Expanded(
            flex: 1,
            child: TabletSideBarBgImagePlaceholder(),
          ),
        ],
      ),
    );
  }
}
