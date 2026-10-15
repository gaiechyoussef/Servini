import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationHeaderMobileSport extends StatelessWidget {
  final int bookingCount;
  final VoidCallback onReload;
  final VoidCallback onOpenConfigure;
  final VoidCallback onOpenFilter;

  const ReservationHeaderMobileSport({
    super.key,
    required this.bookingCount,
    required this.onReload,
    required this.onOpenConfigure,
    required this.onOpenFilter,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.allOffsetSmallPadding,
      child: Column(
        children: [
          InputTextField(
            controller: TextEditingController(),
            focusNode: FocusNode(),
            keyboardType: TextInputType.text,
            hintText: Localized.of(context).search,
            label: emptyString,
            prefixIcon: const ThemedSvg(AppImages.searchIconPath),
          ),
          20.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: onReload,
                    borderRadius: AppBorderRadius.smallBorderRadius,
                    child: Container(
                      padding: AppPaddings.allOffsetSmallPadding,
                      decoration: const BoxDecoration(
                        color: AppColors.redC71026,
                        borderRadius: AppBorderRadius.mediumBorderRadius,
                      ),
                      child: Text(
                          '($bookingCount) ${Localized.of(context).all}',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: AppColors.whiteColor,
                                  )),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: AppColors.grey676767,
                      borderRadius: AppBorderRadius.smallBorderRadius,
                    ),
                    child: IconButton(
                      icon: const ThemedSvg(
                        AppImages.configureIconPath,
                        color: AppColors.whiteColor,
                      ),
                      style: IconButton.styleFrom(
                        fixedSize: Size(80.w, 43.h),
                      ),
                      onPressed: onOpenConfigure,
                    ),
                  ),
                  8.w.horizontalSpace,
                  Container(
                    decoration: const BoxDecoration(
                      color: AppColors.grey676767,
                      borderRadius: AppBorderRadius.mediumBorderRadius,
                    ),
                    child: IconButton(
                      icon: const ThemedSvg(
                        AppImages.filterIconPath,
                        color: AppColors.whiteColor,
                      ),
                      style: IconButton.styleFrom(
                        fixedSize: Size(80.w, 43.h),
                      ),
                      onPressed: onOpenFilter,
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
