import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/otp_input_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileVerifyOtpView extends StatefulWidget {
  const MobileVerifyOtpView({
    required this.emailAddress,
    super.key,
  });
  final String emailAddress;
  @override
  State<MobileVerifyOtpView> createState() => _MobileVerifyOtpViewState();
}

class _MobileVerifyOtpViewState extends State<MobileVerifyOtpView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResetPasswordBloc(),
      child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        listener: (context, state) {},
        builder: (context, state) {
          final resetPasswordBloc = context.read<ResetPasswordBloc>();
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
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                        ),
                  ),
                ],
              ),
            ),
            body: Padding(
              padding: AppPaddings.horizontalMediumPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  36.h.verticalSpace,
                  Text(
                    Localized.of(context).check_ur_email,
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                        ),
                  ),
                  12.h.verticalSpace,
                  RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: AppColors.blue64748B,
                          ),
                      children: [
                        TextSpan(
                          text:
                              getTextBeforeEmail(context, widget.emailAddress),
                        ),
                        TextSpan(
                          text: widget.emailAddress,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: getTextAfterEmail(
                            context,
                            widget.emailAddress,
                          ),
                        ),
                      ],
                    ),
                  ),
                  34.h.verticalSpace,
                  OtpInputWidget(onCompleted: (otp) {}),
                  34.h.verticalSpace,
                  ElevatedButton(
                    onPressed: () =>
                        context.push(AppRouter.mobileNewPasswordViewScreenPath),
                    child: Text(
                      Localized.of(context).verify_code,
                    ),
                  ),
                  207.h.verticalSpace,
                  GestureDetector(
                    onTap: () => resetPasswordBloc.add(
                      ResetPassworResendOtp(),
                    ),
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: Localized.of(context).email_not_received,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(
                                    color: AppColors.black080D1C,
                                    fontSize: 16,
                                  ),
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
            ),
          );
        },
      ),
    );
  }
}
