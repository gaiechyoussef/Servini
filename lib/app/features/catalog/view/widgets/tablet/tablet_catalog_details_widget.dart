import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletCatalogDetailsWidget extends StatelessWidget {
  const TabletCatalogDetailsWidget({
    required this.catalog,
    required this.onCatalogStatusUpdate,
    required this.onOpenPressed,
    required this.onDuplicatePressed,
    super.key,
  });

  final CatalogEntity catalog;
  final Function(bool) onCatalogStatusUpdate;
  final Function(CatalogEntity) onOpenPressed;
  final Function(CatalogEntity) onDuplicatePressed;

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
              Expanded(
                child: Text(
                  catalog.catalogName ?? placeHolder,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: 16.sp),
                ),
              ),
              AppSwitchWidget(
                isActive: catalog.isActive ?? false,
                switchValueUpdated: onCatalogStatusUpdate,
              ),
            ],
          ),
          8.h.verticalSpace,
          Text(
            '${catalog.itemsCount} ${Localized.of(context).items}',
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
                    onPressed: () => onDuplicatePressed(catalog),
                    child: const Text('Duplicate'),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () => onOpenPressed(catalog),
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
