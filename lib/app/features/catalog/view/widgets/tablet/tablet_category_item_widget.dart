import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletCategoryDetailsWidget extends StatelessWidget {
  const TabletCategoryDetailsWidget({
    required this.category,
    required this.onCategoryStatusUpdate,
    required this.onOpenPressed,
    super.key,
  });

  final CategoryEntity? category;
  final Function(bool) onCategoryStatusUpdate;
  final Function(CategoryEntity) onOpenPressed;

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
                category?.name ?? placeHolder,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 16.sp),
              ),
              AppSwitchWidget(
                isActive: category?.enabled ?? false,
                switchValueUpdated: onCategoryStatusUpdate,
              ),
            ],
          ),
          8.h.verticalSpace,
          Text(
            '${category?.itemsCount} ${Localized.of(context).items}',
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
                    onPressed: () {},
                    child: Text(
                      Localized.of(context).edit,
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () => onOpenPressed(category!),
                    child: Text(
                      Localized.of(context).open,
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
