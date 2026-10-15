import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileNewPasswordView extends StatefulWidget {
  const MobileNewPasswordView({super.key});

  @override
  State<MobileNewPasswordView> createState() => _MobileNewPasswordViewState();
}

class _MobileNewPasswordViewState extends State<MobileNewPasswordView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewPasswordBloc(),
      child: BlocConsumer<NewPasswordBloc, NewPasswordState>(
        listener: (context, state) {},
        builder: (context, state) {
          final newPasswordBloc = context.read<NewPasswordBloc>();

          // Default validation states
          bool hasMinLength = false;
          bool hasUpperCase = false;
          bool hasNumber = false;
          bool hasSpecialChar = false;
          bool passwordsMatch = false;
          bool isPasswordVisible = false;
          bool isConfirmPasswordVisible = false;
          bool showValidation = false;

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

          // Check if confirm password is valid
          final isConfirmPasswordValid = isPasswordValid &&
              (newPasswordBloc.confirmPasswordTextEditingController.text ==
                  newPasswordBloc.passwordTextEditingController.text);

          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.whiteColor,
              elevation: 0,
              leading: const SizedBox.shrink(),
              leadingWidth: 0,
              title: Row(
                children: [
                  SvgPicture.asset(
                    AppImages.appIconWithFilledBagroundIconPath,
                  ),
                  Text(Localized.of(context).app_title),
                ],
              ),
            ),
            body: SingleChildScrollView(
              padding: AppPaddings.horizontalMediumPadding,
              child: Column(
                children: [
                  36.h.verticalSpace,
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset(
                          AppImages.arrowBackIconPath,
                          width: 16.w,
                          height: 14.h,
                        ),
                      ),
                      12.w.horizontalSpace,
                      Text(
                        Localized.of(context).set_new_password,
                        style:
                            Theme.of(context).textTheme.displayMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.sp,
                                ),
                      ),
                    ],
                  ),
                  12.h.verticalSpace,
                  Text(
                    Localized.of(context).create_new_password_instruction,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: AppColors.blue64748B),
                  ),
                  34.h.verticalSpace,
                  // Password Field
                  InputTextField(
                    controller: newPasswordBloc.passwordTextEditingController,
                    focusNode: newPasswordBloc.passwordFocusNode,
                    hintText: Localized.of(context).new_password,
                    keyboardType: TextInputType.visiblePassword,
                    label: Localized.of(context).new_password,
                    obscureText: !isPasswordVisible,
                    suffixIcon: IconButton(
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
                  ),
                  16.h.verticalSpace,
                  if (showValidation &&
                      newPasswordBloc
                          .passwordTextEditingController.text.isNotEmpty) ...[
                    PasswordValidationWidget(
                      hasMinLength: hasMinLength,
                      hasUpperCase: hasUpperCase,
                      hasNumber: hasNumber,
                      hasSpecialChar: hasSpecialChar,
                      passwordsMatch: passwordsMatch,
                      showPasswordMatch: newPasswordBloc
                          .confirmPasswordTextEditingController.text.isNotEmpty,
                    ),
                    16.h.verticalSpace,
                  ],
                  InputTextField(
                    controller:
                        newPasswordBloc.confirmPasswordTextEditingController,
                    focusNode: newPasswordBloc.confirmPasswordFocusNode,
                    hintText: Localized.of(context).confirm_password,
                    keyboardType: TextInputType.visiblePassword,
                    label: Localized.of(context).confirm_password,
                    obscureText: !isConfirmPasswordVisible,
                    suffixIcon: IconButton(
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
                  ),
                  8.h.verticalSpace,
                  ConfirmPasswordValidationWidget(
                    passwordsMatch: isConfirmPasswordValid,
                    showValidation: newPasswordBloc
                        .confirmPasswordTextEditingController.text.isNotEmpty,
                  ),
                  34.h.verticalSpace,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: newPasswordBloc.isFormValid
                          ? () => context
                              .read<NewPasswordBloc>()
                              .add(UpdatePasswordPressed())
                          : null,
                      child: state is NewPasswordLoading
                          ? SizedBox(
                              height: 20.h,
                              width: 20.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(
                              Localized.of(context).udpate_password,
                            ),
                    ),
                  ),
                  30.h.verticalSpace,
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
                          Text(Localized.of(context).back_to_login),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
