import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileForgotPasswordView extends StatefulWidget {
  const MobileForgotPasswordView({super.key});

  @override
  State<MobileForgotPasswordView> createState() =>
      _MobileForgotPasswordViewState();
}

class _MobileForgotPasswordViewState extends State<MobileForgotPasswordView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordBloc(),
      child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        listener: (context, state) {},
        builder: (context, state) {
          final resetPasswordBloc = context.read<ResetPasswordBloc>();

          // Email validation state variables - same as tablet version
          bool hasAtSymbol = false;
          bool hasDot = false;
          bool isValidEmailFormat = false;
          bool showValidation = false;

          if (state is ResetPasswordValidationState) {
            hasAtSymbol = state.hasAtSymbol;
            hasDot = state.hasDot;
            isValidEmailFormat = state.isValidEmailFormat;
            showValidation = true;
          }

          // Check if email is fully valid
          final isEmailValid = isValidEmailFormat && hasAtSymbol && hasDot;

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
                  Text(
                    Localized.of(context).app_title,
                  ),
                ],
              ),
            ),
            body: Padding(
              padding: AppPaddings.horizontalMediumPadding,
              child: Column(
                children: [
                  36.h.verticalSpace,
                  Row(
                    children: [
                      Image.asset(
                        AppImages.leftArrowIconPath,
                        width: 16.w,
                        height: 14.h,
                      ),
                      12.w.horizontalSpace,
                      Text(
                        Localized.of(context).forgot_password,
                      ),
                    ],
                  ),
                  12.h.verticalSpace,
                  Text(
                    Localized.of(context).enter_email_to_reset_password,
                  ),
                  34.h.verticalSpace,
                  InputTextField(
                    controller:
                        resetPasswordBloc.emailAddressTextEditingController,
                    focusNode: resetPasswordBloc.emailAddressFocusNode,
                    hintText: Localized.of(context).email_address,
                    label: Localized.of(context).email_address,
                    keyboardType: TextInputType.emailAddress,
                    suffixIcon: showValidation &&
                            resetPasswordBloc.emailAddressTextEditingController
                                .text.isNotEmpty &&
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
                      resetPasswordBloc
                          .emailAddressTextEditingController.text.isNotEmpty &&
                      !isEmailValid) ...[
                    EmailValidationWidget(
                      hasAtSymbol: hasAtSymbol,
                      hasDot: hasDot,
                      isValidFormat: isValidEmailFormat,
                    ),
                    16.h.verticalSpace,
                  ],
                  34.h.verticalSpace,
                  ElevatedButton(
                    onPressed: !isEmailValid
                        ? null
                        : () => context.push(
                              AppRouter.verifyRegistrationOtpScreenPath,
                              extra: resetPasswordBloc
                                  .emailAddressTextEditingController.text,
                            ),
                    child: Text(Localized.of(context).send_email),
                  ),
                  224.h.verticalSpace,
                  Text(
                    Localized.of(context).back_to_login,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
