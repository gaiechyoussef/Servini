import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/hr/domain/staff_profile_entity.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class StaffProfileWidget extends StatelessWidget {
  const StaffProfileWidget({
    required this.staff,
    super.key,
  });

  final StaffProfileEntity staff;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 270.w,
      height: 220.h,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.normalBorderRadius,
        border: Border.all(
          color: AppColors.blackE3E3E3,
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            12.h.verticalSpace,
            const Align(
              alignment: Alignment.centerRight,
              child: ThemedSvg(
                AppImages.editIconPath,
              ),
            ),
            12.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  AppImages.avatarImagePth,
                  width: 50.w,
                  height: 50.h,
                ),
                12.w.horizontalSpace,
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        staff.staffName ?? placeHolder,
                        overflow: TextOverflow.ellipsis,
                      ),
                      14.h.verticalSpace,
                      Row(
                        children: [
                          Text(
                            Localized.of(context).status,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          12.w.horizontalSpace,
                          Flexible(
                            child: Text(
                              staff.role ?? placeHolder,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: AppColors.grey8E8E8E,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      8.h.verticalSpace,
                      Row(
                        children: [
                          Text(
                            Localized.of(context).note,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          12.w.horizontalSpace,
                          Flexible(
                            child: Row(
                              children: List.generate(
                                5,
                                (index) => Padding(
                                  padding: EdgeInsets.only(right: 2.w),
                                  child: Icon(
                                    index < (staff.note ?? 0)
                                        ? Icons.star
                                        : Icons.star_border,
                                    color: index < (staff.note ?? 0)
                                        ? AppColors.yellowFBBC05
                                        : AppColors.greyDBDEE1,
                                    size: 14.sp,
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      12.h.verticalSpace,
                      Row(
                        children: [
                          Text(
                            Localized.of(context).email,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          12.w.horizontalSpace,
                          Flexible(
                            child: Text(
                              staff.emailAddress ?? placeHolder,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: AppColors.grey8E8E8E,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      12.h.verticalSpace,
                      Row(
                        children: [
                          Text(
                            Localized.of(context).address,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          12.w.horizontalSpace,
                          Flexible(
                            child: Text(
                              staff.address ?? placeHolder,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: AppColors.grey8E8E8E,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      12.h.verticalSpace,
                      Row(
                        children: [
                          Text(
                            Localized.of(context).phone_number,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          12.w.horizontalSpace,
                          Flexible(
                            child: Text(
                              staff.phoneNumber ?? placeHolder,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: AppColors.grey8E8E8E,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
