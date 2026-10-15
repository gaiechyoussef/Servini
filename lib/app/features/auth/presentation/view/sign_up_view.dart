import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/auth/presentation/widgets/tablet/mobile_signup.dart';
import 'package:srp/app/features/auth/presentation/widgets/tablet/tablet_signup_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({
    required this.onClose,
    super.key,
  });
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        leading: const SizedBox.shrink(),
        title: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: onClose,
                child: const ThemedSvg(AppImages.backIconPath),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppImages.appIconWithFilledBagroundIconPath,
                ),
                7.w.horizontalSpace,
                Text(
                  Localized.of(context).app_title,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: 24,
                        color: AppColors.primaryColor,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: Responsive(
        mobile: const MobileSignup(),
        tablet: TabletSignupView(
          onLoginTap: () {},
        ),
        desktop: const TabletSignupView(),
      ),
    );
  }
}
