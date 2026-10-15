import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/otp_input_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletForgotPasswordOtpSideBar extends StatefulWidget {
  const TabletForgotPasswordOtpSideBar({
    required this.onTap,
    super.key,
  });
  final void Function()? onTap;

  @override
  State<TabletForgotPasswordOtpSideBar> createState() =>
      _TabletForgotPasswordOtpSideBarState();
}

class _TabletForgotPasswordOtpSideBarState
    extends State<TabletForgotPasswordOtpSideBar> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordBloc(),
      child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        listener: (context, state) {},
        builder: (context, state) {
          final resetPasswordBloc = context.read<ResetPasswordBloc>();
          return Container(
            width: MediaQuery.of(context).size.width * 0.5,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.blackColor.withValues(alpha: .3),
                  blurRadius: 10,
                  offset: const Offset(-5, 0),
                ),
              ],
            ),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50)
                      .copyWith(top: 38.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {},
                                child: SvgPicture.asset(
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
                            onTap: () {},
                            child: SvgPicture.asset(AppImages.closeIconPath),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 60,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20.h),
                          Text(
                            Localized.of(context).check_ur_email,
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
                          OtpInputWidget(
                            onCompleted: (String otp) {
                              resetPasswordBloc
                                  .add(ResetPassworOtpFilled(otp: otp));
                            },
                          ),
                          79.h.verticalSpace,
                          ElevatedButton(
                            onPressed: widget.onTap,
                            child: Text(
                              Localized.of(context).verify_code,
                            ),
                          ),
                          SizedBox(height: 28.h),
                          GestureDetector(
                            onTap: () => resetPasswordBloc.add(
                              ResetPassworResendOtp(),
                            ),
                            child: Center(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: Localized.of(context)
                                          .email_not_received,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                    WidgetSpan(
                                      child: 4.w.horizontalSpace,
                                    ),
                                    TextSpan(
                                      text: Localized.of(context).resend_email,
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
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
