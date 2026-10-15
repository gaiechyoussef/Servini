import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

void showSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      Future.delayed(const Duration(seconds: 2), () {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        }
      });

      return Dialog(
        backgroundColor: AppColors.greyD0D0D0,
        shape: const RoundedRectangleBorder(
          borderRadius: AppBorderRadius.mediumBorderRadius,
        ),
        child: Container(
          padding: AppPaddings.allOffsetMediumPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80.w,
                height: 80.h,
                decoration: const BoxDecoration(
                  color: AppColors.green0B8A00,
                  shape: BoxShape.circle,
                ),
                child: const ThemedSvg(
                  AppImages.acceptIconPath,
                  color: AppColors.whiteColor,
                ),
              ),
              24.h.verticalSpace,
              Text(
                Localized.of(context).your_reservation,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppColors.black080D1C,
                    ),
              ),
              16.h.verticalSpace,
              Text(
                Localized.of(context).is_made_successfully,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    },
  );
}


