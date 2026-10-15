import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletNewPasswordView extends StatefulWidget {
  const TabletNewPasswordView({
    required this.onTap,
    super.key,
  });
  final void Function()? onTap;

  @override
  State<TabletNewPasswordView> createState() => _TabletNewPasswordViewState();
}

class _TabletNewPasswordViewState extends State<TabletNewPasswordView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewPasswordBloc(),
      child: BlocConsumer<NewPasswordBloc, NewPasswordState>(
        listener: (context, state) {},
        builder: (context, state) {
          final newPasswordBloc = context.read<NewPasswordBloc>();
          bool hasMinLength = false;
          bool hasUpperCase = false;
          bool hasNumber = false;
          bool hasSpecialChar = false;
          bool passwordsMatch = false;
          bool isPasswordVisible = false;
          bool isConfirmPasswordVisible = false;
          bool showValidation = false;
          final showConfirmPasswordValidation = newPasswordBloc
              .confirmPasswordTextEditingController.text.isNotEmpty;

          if (state is NewPasswordValidationState) {
            hasMinLength = state.hasMinLength;
            hasUpperCase = state.hasUpperCase;
            hasNumber = state.hasNumber;
            hasSpecialChar = state.hasSpecialChar;
            passwordsMatch = state.passwordsMatch;
            isPasswordVisible = state.isPasswordVisible;
            isConfirmPasswordVisible = state.isConfirmPasswordVisible;
            showValidation = true;
          }

          // Check if password is fully valid
          final isPasswordValid =
              hasMinLength && hasUpperCase && hasNumber && hasSpecialChar;

          // Check if confirm password is valid (both passwords match and password is valid)
          final isConfirmPasswordValid = isPasswordValid && passwordsMatch;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                24.h.verticalSpace,
                Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.appIconWithFilledBagroundIconPath,
                    ),
                    6.w.horizontalSpace,
                    Text(
                      Localized.of(context).app_title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 20,
                            height: 0,
                            color: AppColors.primaryColor,
                          ),
                    ),
                  ],
                ),
                95.h.verticalSpace,
                Text(
                  Localized.of(context).set_new_password,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                      ),
                ),
                12.h.verticalSpace,
                Text(
                  Localized.of(context).create_new_password_instruction,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.blue64748B,
                        fontSize: 16.sp,
                        height: 1.4,
                      ),
                ),
                32.h.verticalSpace,
                InputTextField(
                  controller: newPasswordBloc.passwordTextEditingController,
                  focusNode: newPasswordBloc.passwordFocusNode,
                  hintText: Localized.of(context).new_password,
                  keyboardType: TextInputType.visiblePassword,
                  label: Localized.of(context).new_password,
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
                          color: Colors.grey,
                        ),
                        onPressed: () => context
                            .read<NewPasswordBloc>()
                            .add(TogglePasswordVisibility()),
                      ),
                      if (showValidation &&
                          newPasswordBloc
                              .passwordTextEditingController.text.isNotEmpty &&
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
                    newPasswordBloc
                        .passwordTextEditingController.text.isNotEmpty &&
                    !isPasswordValid) ...[
                  6.h.verticalSpace,
                  PasswordValidationWidget(
                    hasMinLength: hasMinLength,
                    hasUpperCase: hasUpperCase,
                    hasNumber: hasNumber,
                    hasSpecialChar: hasSpecialChar,
                    passwordsMatch: passwordsMatch,
                    showPasswordMatch: newPasswordBloc
                        .confirmPasswordTextEditingController.text.isNotEmpty,
                  ),
                ],
                20.h.verticalSpace,
                InputTextField(
                  controller:
                      newPasswordBloc.confirmPasswordTextEditingController,
                  focusNode: newPasswordBloc.confirmPasswordFocusNode,
                  hintText: Localized.of(context).confirm_password,
                  keyboardType: TextInputType.visiblePassword,
                  label: Localized.of(context).confirm_password,
                  obscureText: !isConfirmPasswordVisible,
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Password visibility toggle
                      IconButton(
                        icon: Icon(
                          isConfirmPasswordVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () => context.read<NewPasswordBloc>().add(
                              ToggleConfirmPasswordVisibility(),
                            ),
                      ),
                      if (showValidation &&
                          newPasswordBloc.confirmPasswordTextEditingController
                              .text.isNotEmpty &&
                          isConfirmPasswordValid)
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
                    newPasswordBloc
                        .confirmPasswordTextEditingController.text.isNotEmpty)
                  ConfirmPasswordValidationWidget(
                    passwordsMatch: passwordsMatch,
                    showValidation: showConfirmPasswordValidation,
                  ),
                45.h.verticalSpace,
                ElevatedButton(
                  onPressed: () => context
                      .read<NewPasswordBloc>()
                      .add(UpdatePasswordPressed()),
                  child: state is NewPasswordLoading
                      ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : Text(
                          Localized.of(context).udpate_password,
                        ),
                ),
                47.h.verticalSpace,
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AppImages.leftArrowIconPath,
                          width: 20,
                          height: 20,
                        ),
                        8.w.horizontalSpace,
                        Text(
                          Localized.of(context).back_to_login,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
