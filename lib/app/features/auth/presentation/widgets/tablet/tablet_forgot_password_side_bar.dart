import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletForgotPasswordSideBar extends StatefulWidget {
  const TabletForgotPasswordSideBar({
    required this.onTap,
    super.key,
  });
  final void Function()? onTap;

  @override
  State<TabletForgotPasswordSideBar> createState() =>
      _TabletForgotPasswordSideBarState();
}

class _TabletForgotPasswordSideBarState
    extends State<TabletForgotPasswordSideBar> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordBloc(),
      child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        listener: (context, state) {},
        builder: (context, state) {
          final resetPasswordBloc = context.read<ResetPasswordBloc>();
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

          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50)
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
                              onTap: widget.onTap,
                              child: const ThemedSvg(
                                AppImages.backIconPath,
                              ),
                            ),
                            const SizedBox(width: 46),
                            SvgPicture.asset(
                              AppImages.appIconWithFilledBagroundIconPath,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              Localized.of(context).app_title,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge
                                  ?.copyWith(
                                    fontSize: 24,
                                    color: AppColors.primaryColor,
                                  ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: widget.onTap,
                          child: SvgPicture.asset(AppImages.closeIconPath),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100)
                        .copyWith(bottom: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        Text(
                          Localized.of(context).forgot_password,
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                              ),
                        ),
                        16.h.verticalSpace,
                        Text(
                          Localized.of(context).enter_email_to_reset_password,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(
                                color: AppColors.blue64748B,
                              ),
                        ),
                        SizedBox(height: 28.h),
                        InputTextField(
                          controller: resetPasswordBloc
                              .emailAddressTextEditingController,
                          focusNode: resetPasswordBloc.emailAddressFocusNode,
                          hintText: Localized.of(context).email_address,
                          keyboardType: TextInputType.emailAddress,
                          label: Localized.of(context).email_address,
                          suffixIcon: showValidation &&
                                  resetPasswordBloc
                                      .emailAddressTextEditingController
                                      .text
                                      .isNotEmpty &&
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
                            resetPasswordBloc.emailAddressTextEditingController
                                .text.isNotEmpty &&
                            !isEmailValid) ...[
                          EmailValidationWidget(
                            hasAtSymbol: hasAtSymbol,
                            hasDot: hasDot,
                            isValidFormat: isValidEmailFormat,
                          ),
                          16.h.verticalSpace,
                        ],
                        47.h.verticalSpace,
                        ElevatedButton(
                          onPressed: !isEmailValid ? null : widget.onTap,
                          child: Text(
                            Localized.of(context).send_email,
                          ),
                        ),
                        28.h.verticalSpace,
                        GestureDetector(
                          onTap: widget.onTap,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  AppImages.leftArrowIconPath,
                                  width: 20.w,
                                  height: 20.h,
                                ),
                                32.w.horizontalSpace,
                                Text(
                                  Localized.of(context).back_to_login,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                        fontSize: 15.sp,
                                        color: AppColors.green0BC2AA,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
