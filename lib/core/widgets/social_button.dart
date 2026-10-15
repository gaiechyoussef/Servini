import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/generated/l10n.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({
    required this.iconPath,
    required this.providerName,
    this.width,
    this.shouldCenterIcon = true,
    super.key,
  });
  final bool shouldCenterIcon;
  final String iconPath;
  final double? width;
  final String providerName;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      stepWidth: width,
      child: Container(
        height: 62.h,
        decoration: BoxDecoration(
          border: Border.all(
            width: 2,
            color: AppColors.black1C1C1C.withValues(alpha: .1),
          ),
        ),
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w)
                .copyWith(left: shouldCenterIcon ? (width ?? 2) / 3 : 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: SvgPicture.asset(
                    iconPath,
                    colorFilter: iconPath == AppImages.appleIconPath
                        ? context.read<MainAppBloc>().state.isDarkMode
                            ? const ColorFilter.mode(
                                AppColors.whiteColor,
                                BlendMode.srcIn,
                              )
                            : null
                        : null,
                    fit: BoxFit.contain,
                  ),
                ),
                12.w.horizontalSpace,
                Text(
                  Localized.of(context).sign_in_with(providerName),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
