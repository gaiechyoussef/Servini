import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:country_picker/country_picker.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/enums/sign_in_provider_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/date_picker_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/or_widget.dart';
import 'package:srp/core/widgets/country_phone_input.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class MobileSignup extends StatefulWidget {
  const MobileSignup({super.key});

  @override
  State<MobileSignup> createState() => _MobileSignupState();
}

class _MobileSignupState extends State<MobileSignup> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignupBloc>(),
      child: BlocConsumer<SignupBloc, SignupState>(
        listener: (context, state) {
          if (state is SignupSuccess || state is SocialSignupSuccess) {
            context.pop();
          } else if (state is SignupFailure || state is SocialSignupFailure) {}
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

          // Override with state values if it's a validation state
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

          // Check if email is fully valid
          final isEmailValid = isValidEmailFormat && hasAtSymbol && hasDot;

          // Check if password is fully valid
          final isPasswordValid =
              hasMinLength && hasUpperCase && hasNumber && hasSpecialChar;

          return Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
              backgroundColor: AppColors.whiteColor,
              elevation: 0,
              leading: IconButton(
                onPressed: isLoading ? null : () => context.pop(),
                icon: const Icon(Icons.arrow_back, color: AppColors.blackColor),
              ),
              title: Text(
                Localized.of(context).sign_up_screen_title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.blackColor,
                    ),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  const OrDivider(text: "Sign up with"),
                  SizedBox(height: 20.h),

                  // Apple Sign In
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context
                                  .read<SignupBloc>()
                                  .add(const SignInWithApple());
                            },
                      icon: isLoading &&
                              state is SocialSignupLoading &&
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

                  // Google Sign In
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context
                                  .read<SignupBloc>()
                                  .add(const SignInWithGoogle());
                            },
                      icon: isLoading &&
                              state is SocialSignupLoading &&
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

                  // Facebook Sign In
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context
                                  .read<SignupBloc>()
                                  .add(const SignInWithFacebook());
                            },
                      icon: isLoading &&
                              state is SocialSignupLoading &&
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
                  SizedBox(height: 12.h),

                  // Email Sign In
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: isLoading
                          ? null
                          : () {
                              context
                                  .read<SignupBloc>()
                                  .add(const SignInWithEmail());
                            },
                      icon: isLoading &&
                              state is SocialSignupLoading &&
                              (state).provider == 'Email'
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : SvgPicture.asset(AppImages.gmailIconPath),
                      label: Text(
                        Localized.of(context)
                            .sign_in_with(SignInProviderEnum.email.name),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  const OrDivider(text: "Or create a new account"),
                  SizedBox(height: 20.h),

                  // First Name
                  InputTextField(
                    controller: signupBloc.firstNameController,
                    focusNode: signupBloc.firstNameFocusNode,
                    label: Localized.of(context).name,
                    hintText: Localized.of(context).name,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    suffixIcon: showValidation &&
                            signupBloc.firstNameController.text.isNotEmpty &&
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
                      signupBloc.firstNameController.text.isNotEmpty &&
                      !isFirstNameValid) ...[
                    SizedBox(height: 10.h),
                    FirstNameValidationWidget(
                      minLengthRequired: 3,
                      hasMinLength: isFirstNameValid,
                    ),
                  ],
                  SizedBox(height: 20.h),

                  // Last Name
                  InputTextField(
                    controller: signupBloc.lastNameController,
                    focusNode: signupBloc.lastNameFocusNode,
                    label: Localized.of(context).last_name,
                    hintText: Localized.of(context).last_name,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    suffixIcon: showValidation &&
                            signupBloc.lastNameController.text.isNotEmpty &&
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
                    SizedBox(height: 10.h),
                    LastNameValidationWidget(
                      minLengthRequired: 3,
                      hasMinLength: isLastNameValid,
                    ),
                  ],
                  SizedBox(height: 20.h),

                  // Email
                  InputTextField(
                    controller: signupBloc.emailController,
                    focusNode: signupBloc.emailFocusNode,
                    label: Localized.of(context).email,
                    hintText: Localized.of(context).email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    suffixIcon: showValidation &&
                            signupBloc.emailController.text.isNotEmpty &&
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
                    SizedBox(height: 10.h),
                    EmailValidationWidget(
                      hasAtSymbol: hasAtSymbol,
                      hasDot: hasDot,
                      isValidFormat: isValidEmailFormat,
                    ),
                  ],
                  SizedBox(height: 20.h),

                  // Country Selection
                  InputTextField(
                    controller: signupBloc.countryController,
                    focusNode: signupBloc.countryFocusNode,
                    label: Localized.of(context).country,
                    hintText: "Please Select",
                    keyboardType: TextInputType.text,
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
                  SizedBox(height: 20.h),

                  // Phone Number
                  CountryPhoneInput(
                    phoneController: signupBloc.phoneController,
                    label: Localized.of(context).phone_number,
                    hintText: "00000000",
                    onCountrySelected: (Country country) {
                      context.read<SignupBloc>().add(
                            CountrySelected(country: country),
                          );
                    },
                    suffixIcon: showValidation &&
                            signupBloc.phoneController.text.isNotEmpty &&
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
                    SizedBox(height: 10.h),
                    PhoneValidationWidget(
                      phoneNumber: signupBloc.phoneController.text,
                      selectedCountry: selectedCountry,
                    ),
                  ],
                  SizedBox(height: 20.h),

                  // Date of Birth
                  InputTextField(
                    controller: signupBloc.dateOfBirthController,
                    focusNode: signupBloc.dateOfBirthFocusNode,
                    label: Localized.of(context).date_of_birth,
                    hintText: "DD/MM/YY",
                    keyboardType: TextInputType.datetime,
                    textInputAction: TextInputAction.next,
                    enabled: !isLoading,
                    readOnly: true,
                    suffixIcon: const Icon(Icons.calendar_today),
                    onTap: () {
                      if (!isLoading) {
                        _showDatePicker(context, signupBloc);
                      }
                    },
                  ),
                  SizedBox(height: 20.h),

                  // Password
                  InputTextField(
                    controller: signupBloc.passwordController,
                    focusNode: signupBloc.passwordFocusNode,
                    hintText: "Password",
                    keyboardType: TextInputType.visiblePassword,
                    label: "Create your Password",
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
                                      .read<SignupBloc>()
                                      .add(const TogglePasswordVisibility());
                                },
                        ),
                        // Success icon when password is valid
                        if (showValidation &&
                            signupBloc.passwordController.text.isNotEmpty &&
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
                    SizedBox(height: 10.h),
                    PasswordValidationWidget(
                      hasMinLength: hasMinLength,
                      hasUpperCase: hasUpperCase,
                      hasNumber: hasNumber,
                      hasSpecialChar: hasSpecialChar,
                      passwordsMatch: passwordsMatch,
                      showPasswordMatch:
                          signupBloc.confirmPasswordController.text.isNotEmpty,
                    ),
                  ],
                  SizedBox(height: 20.h),

                  // Confirm Password
                  InputTextField(
                    controller: signupBloc.confirmPasswordController,
                    focusNode: signupBloc.confirmPasswordFocusNode,
                    hintText: Localized.of(context).confirm_password,
                    keyboardType: TextInputType.visiblePassword,
                    label: Localized.of(context).confirm_password,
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
                            signupBloc
                                .confirmPasswordController.text.isNotEmpty &&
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
                  // Confirm Password Validation
                  if (showValidation &&
                      signupBloc.confirmPasswordController.text.isNotEmpty) ...[
                    SizedBox(height: 10.h),
                    ConfirmPasswordValidationWidget(
                      passwordsMatch: passwordsMatch,
                      showValidation: showConfirmPasswordValidation,
                    ),
                  ],

                  SizedBox(height: 40.h),

                  // Sign Up Button
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: (isLoading || !signupBloc.isFormValid)
                          ? null
                          : () {
                              context.push(AppRouter.welcomeScreenPath);
                              context
                                  .read<SignupBloc>()
                                  .add(const SignupSubmitted());
                            },
                      child: Text(
                        Localized.of(context).sign_up,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),

                  // Login Link
                  Center(
                    child: GestureDetector(
                      onTap: isLoading
                          ? null
                          : () => context.push('/mobile-signin'),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: Localized.of(context).already_have_account,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.black080D1C,
                                    fontSize: 14,
                                  ),
                            ),
                            TextSpan(
                              text: Localized.of(context).login_here,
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
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDatePicker(BuildContext context, SignupBloc signupBloc) {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 100);
    final lastDate = DateTime(now.year - 13);

    showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Localized.of(context).signup_choose_dob,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Calendar
            Expanded(
              child: BirthDateCalendar(
                onDateSelected: (date) {
                  signupBloc.add(DateOfBirthSelected(dateOfBirth: date));
                  Navigator.pop(context);
                },
                firstDate: firstDate,
                lastDate: lastDate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
