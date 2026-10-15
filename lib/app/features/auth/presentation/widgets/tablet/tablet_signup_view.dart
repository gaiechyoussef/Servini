import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:country_picker/country_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/enums/sign_in_provider_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/date_picker_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/or_widget.dart';
import 'package:srp/core/widgets/country_phone_input.dart';
import 'package:srp/core/widgets/social_button.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class TabletSignupView extends StatefulWidget {
  final VoidCallback? onClose;
  final VoidCallback? onLoginTap;

  const TabletSignupView({
    super.key,
    this.onClose,
    this.onLoginTap,
  });

  @override
  State<TabletSignupView> createState() => _TabletSignupViewState();
}

class _TabletSignupViewState extends State<TabletSignupView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignupBloc>(),
      child: BlocConsumer<SignupBloc, SignupState>(
        listener: (context, state) {
          if (state is SignupSuccess || state is SocialSignupSuccess) {
            widget.onClose?.call();
          } else if (state is SignupFailure || state is SocialSignupFailure) {
            // Handle error states if needed
          }
        },
        builder: (context, state) {
          final signupBloc = context.read<SignupBloc>();
          final isLoading =
              state is SignupLoading || state is SocialSignupLoading;

          // Get validation values from BLoC getters as defaults
          bool isFirstNameValid = signupBloc.isFirstNameValid;
          bool isLastNameValid = signupBloc.isLastNameValid;
          bool hasAtSymbol = signupBloc.hasAtSymbol;
          bool hasDot = signupBloc.hasDot;
          bool isValidEmailFormat = signupBloc.isValidEmailFormat;
          bool isPhoneNumberValid = signupBloc.isPhoneNumberValid;
          bool hasMinLength = signupBloc.hasMinLength;
          bool hasUpperCase = signupBloc.hasUpperCase;
          bool hasNumber = signupBloc.hasNumber;
          bool hasSpecialChar = signupBloc.hasSpecialChar;
          bool passwordsMatch = signupBloc.passwordsMatch;
          bool isPasswordVisible = signupBloc.isPasswordVisible;
          bool isConfirmPasswordVisible = signupBloc.isConfirmPasswordVisible;
          Country? selectedCountry = signupBloc.selectedCountry;
          bool showValidation = false;
          final showConfirmPasswordValidation =
              signupBloc.confirmPasswordController.text.isNotEmpty;

          // Override with state values if it's a validation state (like login screen)
          if (state is SignupValidationState) {
            isFirstNameValid = state.isFirstNameValid;
            isLastNameValid = state.isLastNameValid;
            hasAtSymbol = state.hasAtSymbol;
            hasDot = state.hasDot;
            isValidEmailFormat = state.isValidEmailFormat;
            isPhoneNumberValid = state.isPhoneNumberValid;
            hasMinLength = state.hasMinLength;
            hasUpperCase = state.hasUpperCase;
            hasNumber = state.hasNumber;
            hasSpecialChar = state.hasSpecialChar;
            passwordsMatch = state.passwordsMatch;
            isPasswordVisible = state.isPasswordVisible;
            isConfirmPasswordVisible = state.isConfirmPasswordVisible;
            selectedCountry = state.selectedCountry;
            showValidation = true;
          }

          // Check if email is fully valid (like login screen)
          final isEmailValid = isValidEmailFormat && hasAtSymbol && hasDot;

          // Check if password is fully valid (like login screen)
          final isPasswordValid =
              hasMinLength && hasUpperCase && hasNumber && hasSpecialChar;

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 158.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.h.verticalSpace,
                  Text(
                    Localized.of(context).signup_enter_personal_info,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                  ),
                  20.h.verticalSpace,
                  OrDivider(
                    text: Localized.of(context).sign_in_with_text,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Apple Sign In
                      SocialButton(
                        width: 370.w,
                        iconPath: AppImages.appleIconPath,
                        providerName: SignInProviderEnum.Apple.name,
                      ),

                      8.w.horizontalSpace,
                      // Google Sign In
                      SocialButton(
                        width: 370.w,
                        iconPath: AppImages.googleIconPath,
                        providerName: SignInProviderEnum.Google.name,
                      ),

                      8.w.horizontalSpace,
                      // Facebook Sign In
                      SocialButton(
                        width: 370.w,
                        iconPath: AppImages.facebookIconPath,
                        providerName: SignInProviderEnum.Facebook.name,
                      ),
                    ],
                  ),
                  10.h.verticalSpace,
                  OrDivider(
                    text: Localized.of(context).or_create_new_account,
                  ),
                  10.h.verticalSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column
                      Expanded(
                        child: Column(
                          spacing: 10.h,
                          children: [
                            // First Name
                            InputTextField(
                              keyboardType: TextInputType.text,
                              controller: signupBloc.firstNameController,
                              focusNode: signupBloc.firstNameFocusNode,
                              hintText: Localized.of(context).name,
                              label: Localized.of(context).name,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              suffixIcon: showValidation &&
                                      signupBloc.firstNameController.text
                                          .isNotEmpty &&
                                      isFirstNameValid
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
                            // First Name Validation - only show when invalid and not empty
                            if (showValidation &&
                                signupBloc
                                    .firstNameController.text.isNotEmpty &&
                                !isFirstNameValid) ...[
                              FirstNameValidationWidget(
                                minLengthRequired: 3,
                                hasMinLength: isFirstNameValid,
                              ),
                              6.h.verticalSpace,
                            ],

                            // Last Name
                            InputTextField(
                              keyboardType: TextInputType.text,
                              controller: signupBloc.lastNameController,
                              focusNode: signupBloc.lastNameFocusNode,
                              hintText: Localized.of(context).last_name,
                              label: Localized.of(context).last_name,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              suffixIcon: showValidation &&
                                      signupBloc
                                          .lastNameController.text.isNotEmpty &&
                                      isLastNameValid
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
                            // Last Name Validation - only show when invalid and not empty
                            if (showValidation &&
                                signupBloc.lastNameController.text.isNotEmpty &&
                                !isLastNameValid) ...[
                              LastNameValidationWidget(
                                minLengthRequired: 3,
                                hasMinLength: isLastNameValid,
                              ),
                              6.h.verticalSpace,
                            ],

                            // Email
                            InputTextField(
                              controller: signupBloc.emailController,
                              focusNode: signupBloc.emailFocusNode,
                              hintText: Localized.of(context).email,
                              keyboardType: TextInputType.emailAddress,
                              label: Localized.of(context).email,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              suffixIcon: showValidation &&
                                      signupBloc
                                          .emailController.text.isNotEmpty &&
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
                            // Email Validation - only show when invalid and not empty
                            if (showValidation &&
                                signupBloc.emailController.text.isNotEmpty &&
                                !isEmailValid) ...[
                              EmailValidationWidget(
                                hasAtSymbol: hasAtSymbol,
                                hasDot: hasDot,
                                isValidFormat: isValidEmailFormat,
                              ),
                              6.h.verticalSpace,
                            ],

                            // Password
                            InputTextField(
                              controller: signupBloc.passwordController,
                              focusNode: signupBloc.passwordFocusNode,
                              hintText: Localized.of(context).password,
                              keyboardType: TextInputType.visiblePassword,
                              label: Localized.of(context).password,
                              textInputAction: TextInputAction.next,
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
                                            context.read<SignupBloc>().add(
                                                const TogglePasswordVisibility());
                                          },
                                  ),
                                  // Success icon when password is valid
                                  if (showValidation &&
                                      signupBloc
                                          .passwordController.text.isNotEmpty &&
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
                            // Password Validation - only show when invalid and not empty
                            if (showValidation &&
                                signupBloc.passwordController.text.isNotEmpty &&
                                !isPasswordValid) ...[
                              6.h.verticalSpace,
                              PasswordValidationWidget(
                                hasMinLength: hasMinLength,
                                hasUpperCase: hasUpperCase,
                                hasNumber: hasNumber,
                                hasSpecialChar: hasSpecialChar,
                                passwordsMatch: passwordsMatch,
                                showPasswordMatch: signupBloc
                                    .confirmPasswordController.text.isNotEmpty,
                              ),
                            ],
                          ],
                        ),
                      ),
                      20.w.horizontalSpace,
                      // Right Column
                      Expanded(
                        child: Column(
                          spacing: 10.h,
                          children: [
                            // Country Selection
                            InputTextField(
                              keyboardType: TextInputType.text,
                              controller: signupBloc.countryController,
                              focusNode: signupBloc.countryFocusNode,
                              hintText: Localized.of(context).country,
                              label: Localized.of(context).country,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              readOnly: true,
                              suffixIcon: const Icon(Icons.arrow_drop_down),
                              onTap: () {
                                if (!isLoading) {
                                  showCountryPicker(
                                    context: context,
                                    onSelect: (Country country) {
                                      context.read<SignupBloc>().add(
                                            CountrySelected(country: country),
                                          );
                                    },
                                  );
                                }
                              },
                            ),

                            // Phone Number
                            CountryPhoneInput(
                              label: Localized.of(context).phone_number,
                              phoneController: signupBloc.phoneController,
                              hintText: Localized.of(context).phone_number,
                              onCountrySelected: (Country country) {
                                context.read<SignupBloc>().add(
                                      CountrySelected(country: country),
                                    );
                              },
                              suffixIcon: showValidation &&
                                      signupBloc
                                          .phoneController.text.isNotEmpty &&
                                      isPhoneNumberValid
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
                            // Phone Validation - only show when invalid and not empty
                            if (showValidation &&
                                signupBloc.phoneController.text.isNotEmpty &&
                                selectedCountry != null &&
                                !isPhoneNumberValid) ...[
                              PhoneValidationWidget(
                                phoneNumber: signupBloc.phoneController.text,
                                selectedCountry: selectedCountry,
                              ),
                              6.h.verticalSpace,
                            ],

                            // Date of Birth
                            InputTextField(
                              keyboardType: TextInputType.datetime,
                              controller: signupBloc.dateOfBirthController,
                              focusNode: signupBloc.dateOfBirthFocusNode,
                              hintText: "DD/MM/YY",
                              label: Localized.of(context).date_of_birth,
                              textInputAction: TextInputAction.next,
                              enabled: !isLoading,
                              readOnly: true,
                              suffixIcon: const Icon(Icons.calendar_today),
                              onTap: () {
                                if (!isLoading) {
                                  showCustomDatePicker(
                                    context: context,
                                    onDateSelected: (date) {
                                      signupBloc.add(
                                        DateOfBirthSelected(dateOfBirth: date),
                                      );
                                      Navigator.pop(context);
                                    },
                                  );
                                }
                              },
                            ),

                            // Confirm Password
                            InputTextField(
                              controller: signupBloc.confirmPasswordController,
                              focusNode: signupBloc.confirmPasswordFocusNode,
                              hintText:
                                  Localized.of(context).confirm_your_password,
                              keyboardType: TextInputType.visiblePassword,
                              label:
                                  Localized.of(context).confirm_your_password,
                              textInputAction: TextInputAction.done,
                              enabled: !isLoading,
                              obscureText: !isConfirmPasswordVisible,
                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Confirm password visibility toggle
                                  IconButton(
                                    icon: Icon(
                                      isConfirmPasswordVisible
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                    ),
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            context.read<SignupBloc>().add(
                                                  const ToggleConfirmPasswordVisibility(),
                                                );
                                          },
                                  ),
                                  // Success icon when passwords match
                                  if (showValidation &&
                                      signupBloc.confirmPasswordController.text
                                          .isNotEmpty &&
                                      passwordsMatch &&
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
                                signupBloc
                                    .confirmPasswordController.text.isNotEmpty)
                              ConfirmPasswordValidationWidget(
                                passwordsMatch: passwordsMatch,
                                showValidation: showConfirmPasswordValidation,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  20.h.verticalSpace,
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: (isLoading || !signupBloc.isFormValid)
                          ? null
                          : () {
                              context.push(AppRouter.welcomeScreenPath);
                              context.read<SignupBloc>().add(
                                    const SignupSubmitted(),
                                  );
                            },
                      child: Text(Localized.of(context).sign_up),
                    ),
                  ),
                  28.h.verticalSpace,

                  // Login Link
                  GestureDetector(
                    onTap: isLoading ? null : widget.onLoginTap,
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: Localized.of(context).already_have_account,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            WidgetSpan(
                              child: 4.w.horizontalSpace,
                            ),
                            TextSpan(
                              text: Localized.of(context).sign_in_here,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    fontSize: 16,
                                    color: AppColors.redE14D5A,
                                  ),
                            ),
                          ],
                        ),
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
