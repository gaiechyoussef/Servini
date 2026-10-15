import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/enums/sign_in_provider_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/widgets.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';
import '../../bloc/login/bloc.dart';

class TabletLoginForm extends StatefulWidget {
  final VoidCallback? onClose;
  final VoidCallback? onSignUpTap;
  final VoidCallback? onForgotPasswordTap;

  const TabletLoginForm({
    super.key,
    this.onClose,
    this.onSignUpTap,
    this.onForgotPasswordTap,
  });

  @override
  State<TabletLoginForm> createState() => _TabletLoginFormState();
}

class _TabletLoginFormState extends State<TabletLoginForm> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginBloc>(),
      child: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess || state is SocialLoginSuccess) {
            widget.onClose?.call();
            context.push(AppRouter.mainManagerScreenPath);
          }
        },
        builder: (context, state) {
          final loginBloc = context.read<LoginBloc>();
          final isLoading =
              state is LoginLoading || state is SocialLoginLoading;
          final validationState = state is LoginValidationState ? state : null;
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 50.w)
                      .copyWith(top: 38.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: widget.onClose,
                            child: const ThemedSvg(
                              AppImages.backIconPath,
                            ),
                          ),
                          46.w.horizontalSpace,
                          SvgPicture.asset(
                            AppImages.appIconWithFilledBagroundIconPath,
                          ),
                          8.w.horizontalSpace,
                          Text(
                            Localized.of(context).app_title,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge
                                ?.copyWith(
                                  fontSize: 24.sp,
                                  color: AppColors.primaryColor,
                                ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: widget.onClose,
                        child: SvgPicture.asset(AppImages.closeIconPath),
                      ),
                    ],
                  ),
                ),
                60.h.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 100.w)
                      .copyWith(bottom: 20.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      20.h.verticalSpace,
                      Text(
                        Localized.of(context).login_with_email,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      28.h.verticalSpace,
                      InputTextField(
                        controller: loginBloc.emailTextEditingController,
                        focusNode: loginBloc.emailFocusNode,
                        hintText: Localized.of(context).email_address,
                        keyboardType: TextInputType.emailAddress,
                        label: Localized.of(context).email_address,
                        onChanged: (value) => loginBloc.add(
                          EmailChanged(email: value),
                        ),
                        suffixIcon: validationState != null &&
                                validationState.hasEmailBeenEdited &&
                                validationState.isEmailValid
                            ? const ValidIconWidget()
                            : null,
                      ),
                      if (validationState != null &&
                          validationState.hasEmailBeenEdited &&
                          !validationState.isEmailValid) ...[
                        EmailValidationWidget(
                          hasAtSymbol: validationState.hasAtSymbol,
                          hasDot: validationState.hasDot,
                          isValidFormat: validationState.isValidEmailFormat,
                        ),
                        16.h.verticalSpace,
                      ],
                      12.h.verticalSpace,
                      InputTextField(
                        controller: loginBloc.passwordTextEditingController,
                        focusNode: loginBloc.passwordFocusNode,
                        hintText: Localized.of(context).password,
                        keyboardType: TextInputType.visiblePassword,
                        label: Localized.of(context).password,
                        obscureText: !(validationState?.isPasswordVisible ??
                            loginBloc.isPasswordVisible),
                        onChanged: (value) => loginBloc.add(
                          PasswordChanged(password: value),
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                (validationState?.isPasswordVisible ??
                                        loginBloc.isPasswordVisible)
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () => context.read<LoginBloc>().add(
                                    TogglePasswordVisibility(),
                                  ),
                            ),
                            if (validationState != null &&
                                validationState.hasPasswordBeenEdited &&
                                validationState.isPasswordValid)
                              const ValidIconWidget(),
                          ],
                        ),
                      ),
                      if (validationState != null &&
                          validationState.hasPasswordBeenEdited &&
                          !validationState.isPasswordValid) ...[
                        6.h.verticalSpace,
                        PasswordValidationWidget(
                          hasMinLength: validationState.hasMinLength,
                          hasUpperCase: validationState.hasUpperCase,
                          hasNumber: validationState.hasNumber,
                          hasSpecialChar: validationState.hasSpecialChar,
                          passwordsMatch: true,
                          showPasswordMatch: false,
                        ),
                      ],
                      16.h.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: InkWell(
                              onTap: () =>
                                  loginBloc.add(ToggleKeepMeSignedInCheckBox()),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 20.h,
                                    width: 20.w,
                                    child: Checkbox(
                                      value: loginBloc.isKeepSignedInChecked,
                                      onChanged: (val) => loginBloc.add(
                                        ToggleKeepMeSignedInCheckBox(),
                                      ),
                                    ),
                                  ),
                                  8.w.horizontalSpace,
                                  Text(
                                    Localized.of(context).keep_me_signed_in,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayMedium,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: widget.onForgotPasswordTap,
                            child: Text(
                              Localized.of(context).forgot_password,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium
                                  ?.copyWith(
                                    fontSize: 15.sp,
                                    color: AppColors.green0BC2AA,
                                  ),
                            ),
                          )
                        ],
                      ),
                      30.h.verticalSpace,
                      SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: ElevatedButton(
                          onPressed: (isLoading || !loginBloc.isFormValid)
                              ? null
                              : () => context.read<LoginBloc>().add(
                                    LoginSubmitted(),
                                  ),
                          child: Text(Localized.of(context).login),
                        ),
                      ),
                      28.h.verticalSpace,
                      GestureDetector(
                        onTap: widget.onSignUpTap,
                        child: Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: Localized.of(context).dont_have_account,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                                TextSpan(
                                  text: Localized.of(context).sign_up,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontSize: 16.sp,
                                        color: AppColors.redE14D5A,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.only(top: 40.h).copyWith(bottom: 20.h),
                        child: OrDivider(
                          text: Localized.of(context).or_log_in_with,
                        ),
                      ),
                    ],
                  ),
                ),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.start,
                  spacing: 12.w,
                  runSpacing: 8,
                  children: [
                    SocialButton(
                      shouldCenterIcon: false,
                      iconPath: AppImages.appleIconPath,
                      providerName: SignInProviderEnum.Apple.name,
                    ),
                    SocialButton(
                      shouldCenterIcon: false,
                      iconPath: AppImages.googleIconPath,
                      providerName: SignInProviderEnum.Google.name,
                    ),
                    SocialButton(
                      shouldCenterIcon: false,
                      iconPath: AppImages.facebookIconPath,
                      providerName: SignInProviderEnum.Facebook.name,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
