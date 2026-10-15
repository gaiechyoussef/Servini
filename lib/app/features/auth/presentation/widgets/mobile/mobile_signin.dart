import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/login/login_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/login/login_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/enums/sign_in_provider_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/or_widget.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class MobileSignin extends StatefulWidget {
  const MobileSignin({super.key});

  @override
  State<MobileSignin> createState() => _MobileSigninState();
}

class _MobileSigninState extends State<MobileSignin> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginBloc>(),
      child: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess || state is SocialLoginSuccess) {
            context.push(AppRouter.mainLayoutScreenPath);
          } else if (state is LoginFailure || state is SocialLoginFailure) {}
        },
        builder: (context, state) {
          final loginBloc = context.read<LoginBloc>();
          final isLoading =
              state is LoginLoading || state is SocialLoginLoading;

          bool hasAtSymbol = false;
          bool hasDot = false;
          bool isValidEmailFormat = false;
          bool hasMinLength = false;
          bool hasUpperCase = false;
          bool hasNumber = false;
          bool hasSpecialChar = false;
          bool isPasswordVisible = loginBloc.isPasswordVisible;
          bool showValidation = false;

          if (state is LoginValidationState) {
            hasAtSymbol = state.hasAtSymbol;
            hasDot = state.hasDot;
            isValidEmailFormat = state.isValidEmailFormat;
            hasMinLength = state.hasMinLength;
            hasUpperCase = state.hasUpperCase;
            hasNumber = state.hasNumber;
            hasSpecialChar = state.hasSpecialChar;
            isPasswordVisible = state.isPasswordVisible;
            showValidation = true;
          }

          // Check if email is fully valid
          final isEmailValid = isValidEmailFormat && hasAtSymbol && hasDot;

          // Check if password is fully valid
          final isPasswordValid =
              hasMinLength && hasUpperCase && hasNumber && hasSpecialChar;

          return Scaffold(
            appBar: AppBar(
              elevation: 0,
              leading: IconButton(
                onPressed: isLoading ? null : () => context.pop(),
                icon: const Icon(Icons.arrow_back),
              ),
              title: Text(
                Localized.of(context).login_with_email,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              centerTitle: false,
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  34.h.verticalSpace,
                  InputTextField(
                    controller: loginBloc.emailTextEditingController,
                    focusNode: loginBloc.emailFocusNode,
                    label: Localized.of(context).email_address,
                    hintText: Localized.of(context).email_address,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    suffixIcon: showValidation &&
                            loginBloc
                                .emailTextEditingController.text.isNotEmpty &&
                            isEmailValid
                        ? Container(
                            padding: EdgeInsets.all(4.r),
                            width: 20.w,
                            height: 20.h,
                            margin: EdgeInsets.only(right: 12.w),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.green2ECC71,
                            ),
                            child: Image.asset(
                              AppImages.validIconPath,
                              width: 6.w,
                              height: 6.h,
                            ),
                          )
                        : null,
                  ),
                  if (showValidation &&
                      loginBloc.emailTextEditingController.text.isNotEmpty &&
                      !isEmailValid) ...[
                    EmailValidationWidget(
                      hasAtSymbol: hasAtSymbol,
                      hasDot: hasDot,
                      isValidFormat: isValidEmailFormat,
                    ),
                    16.h.verticalSpace,
                  ],
                  14.h.verticalSpace,
                  InputTextField(
                    controller: loginBloc.passwordTextEditingController,
                    focusNode: loginBloc.passwordFocusNode,
                    hintText: Localized.of(context).password,
                    keyboardType: TextInputType.visiblePassword,
                    label: Localized.of(context).password,
                    enabled: !isLoading,
                    obscureText: !isPasswordVisible,
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Password visibility toggle
                        IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: isLoading
                              ? null
                              : () {
                                  context
                                      .read<LoginBloc>()
                                      .add(TogglePasswordVisibility());
                                },
                        ),
                        if (showValidation &&
                            loginBloc.passwordTextEditingController.text
                                .isNotEmpty &&
                            isPasswordValid)
                          Container(
                            padding: EdgeInsets.all(4.r),
                            width: 20.w,
                            height: 20.h,
                            margin: EdgeInsets.only(right: 8.w),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.green2ECC71,
                            ),
                            child: Image.asset(
                              AppImages.validIconPath,
                              width: 6.w,
                              height: 6.h,
                            ),
                          ),
                      ],
                    ),
                  ),

                  if (showValidation &&
                      loginBloc.passwordTextEditingController.text.isNotEmpty &&
                      !isPasswordValid) ...[
                    6.h.verticalSpace,
                    PasswordValidationWidget(
                      hasMinLength: hasMinLength,
                      hasUpperCase: hasUpperCase,
                      hasNumber: hasNumber,
                      hasSpecialChar: hasSpecialChar,
                      passwordsMatch: true,
                      showPasswordMatch: false,
                    ),
                  ],
                  8.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: InkWell(
                          onTap: isLoading
                              ? null
                              : () {
                                  loginBloc.add(ToggleKeepMeSignedInCheckBox());
                                },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: 20,
                                width: 20,
                                child: Checkbox(
                                  value: loginBloc.isKeepSignedInChecked,
                                  onChanged: isLoading
                                      ? null
                                      : (val) {
                                          loginBloc.add(
                                              ToggleKeepMeSignedInCheckBox());
                                        },
                                  activeColor: AppColors.primaryColor,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    side: BorderSide.none,
                                  ),
                                  fillColor: WidgetStateProperty.resolveWith(
                                    (Set<WidgetState> states) {
                                      if (states
                                          .contains(WidgetState.selected)) {
                                        return AppColors.primaryColor;
                                      }
                                      return AppColors.greyF0F0F0;
                                    },
                                  ),
                                ),
                              ),
                              8.w.horizontalSpace,
                              Text(
                                Localized.of(context).keep_me_signed_in,
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: isLoading
                            ? null
                            : () => context
                                .push(AppRouter.mobileForgotPasswordScreenPath),
                        child: Text(
                          Localized.of(context).forgot_password,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.green0B8A00,
                                    fontSize: 14,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  40.h.verticalSpace,
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: (isLoading || !loginBloc.isFormValid)
                          ? null
                          : () {
                              loginBloc.passwordTextEditingController.text
                                  .trim();
                              context.read<LoginBloc>().add(
                                    LoginSubmitted(),
                                  );
                            },
                      child: isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              Localized.of(context).login,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  40.h.verticalSpace,
                  // Sign up link
                  Center(
                    child: GestureDetector(
                      onTap: isLoading
                          ? null
                          : () =>
                              context.push(AppRouter.mobileSignupScreenPath),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: Localized.of(context).dont_have_account,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                  ),
                            ),
                            TextSpan(
                              text: Localized.of(context).create_account,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.redE14D5A,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  const OrDivider(text: "Or log in with"),

                  SizedBox(height: 20.h),

                  // Social login buttons
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<LoginBloc>().add(SignInWithGoogle());
                            },
                      icon: isLoading &&
                              state is SocialLoginLoading &&
                              (state).provider == 'Google'
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : SvgPicture.asset(AppImages.googleIconPath),
                      label: Text(
                        Localized.of(context)
                            .sign_in_with(SignInProviderEnum.Google.name),
                      ),
                    ),
                  ),

                  SizedBox(height: 12.h),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<LoginBloc>().add(SignInWithApple());
                            },
                      icon: isLoading &&
                              state is SocialLoginLoading &&
                              (state).provider == 'Apple'
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : SvgPicture.asset(AppImages.appleIconPath),
                      label: Text(
                        Localized.of(context)
                            .sign_in_with(SignInProviderEnum.Apple.name),
                      ),
                    ),
                  ),

                  SizedBox(height: 12.h),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context
                                  .read<LoginBloc>()
                                  .add(SignInWithFacebook());
                            },
                      icon: isLoading &&
                              state is SocialLoginLoading &&
                              (state).provider == 'Facebook'
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : SvgPicture.asset(AppImages.facebookIconPath),
                      label: Text(
                        Localized.of(context)
                            .sign_in_with(SignInProviderEnum.Facebook.name),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
