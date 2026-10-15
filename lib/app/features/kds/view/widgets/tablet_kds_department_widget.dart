import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/kds/domain/kds_department_entity.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/generated/l10n.dart';

class TabletKdsDepartmentWidget extends StatelessWidget {
  const TabletKdsDepartmentWidget({
    required this.department,
    required this.onOpenPressed,
    required this.onEditPressed,
    super.key,
  });

  final KdsDepartmentEntity department;
  final Function(KdsDepartmentEntity) onOpenPressed;
  final Function(KdsDepartmentEntity) onEditPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w).copyWith(top: 22.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.grey4A4A4A,
        ),
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                department.departmentName ?? placeHolder,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 16.sp),
              ),
            ],
          ),
          8.h.verticalSpace,
          Text(
            department.description ?? placeHolder,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          4.h.verticalSpace,
          Text(
            department.chiefName ?? placeHolder,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          8.h.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Row(
              spacing: 4.w,
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => onEditPressed(department),
                    child: Text(
                      Localized.of(context).edit,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
