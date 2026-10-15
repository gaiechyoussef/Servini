import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/status_chip.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletCategoryDetailsView extends StatelessWidget {
  const TabletCategoryDetailsView({
    required this.selectedCategory,
    required this.onBack,
    required this.subcategories,
    required this.isLoadingSubcategories,
    this.errorMessage,
    super.key,
  });
  final CategoryEntity selectedCategory;
  final VoidCallback onBack;
  final List<CategoryEntity> subcategories;
  final bool isLoadingSubcategories;
  final String? errorMessage;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 24.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: onBack,
                  child: const ThemedSvg(AppImages.backIconPath),
                ),
                14.w.horizontalSpace,
                Text(
                  Localized.of(context).category_details,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
          ),
          15.h.verticalSpace,
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.blackE3E3E3,
                width: 1,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Wrap(
                        children: [
                          Image.network(
                            'https://cdn.britannica.com/08/177308-050-94D9D6BE/Food-Pizza-Basil-Tomato.jpg',
                            width: 150.w,
                            height: 110.h,
                          ),
                          16.w.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedCategory.name ?? placeHolder,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                              Text(
                                '${selectedCategory.itemsCount ?? 0} ${Localized.of(context).items}',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                      StatusChip(
                        isActive: selectedCategory.enabled ?? false,
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          14.h.verticalSpace,
          _SubcategoriesSection(
            isLoading: isLoadingSubcategories,
            subcategories: subcategories,
            errorMessage: errorMessage,
          ),
        ],
      ),
    );
  }
}

class _SubcategoriesSection extends StatelessWidget {
  const _SubcategoriesSection({
    required this.isLoading,
    required this.subcategories,
    this.errorMessage,
  });

  final bool isLoading;
  final List<CategoryEntity> subcategories;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 48.h),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: Text(
          errorMessage!,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (subcategories.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 48.h),
        child: Column(
          children: [
            Icon(
              Icons.category_outlined,
              size: 48.r,
              color:
                  Theme.of(context).colorScheme.onSurface.withValues(alpha: .5),
            ),
            12.h.verticalSpace,
            Text(
              'No subcategories yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            4.h.verticalSpace,
            Text(
              'Create your first subcategory to see it here.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return DataTableWidget(
      columnWidths: {
        0: FixedColumnWidth(63.w),
        1: FixedColumnWidth(180.w),
        2: FixedColumnWidth(120.w),
        3: const FlexColumnWidth(),
        4: const FlexColumnWidth(),
      },
      tableActions: [
        emptyString,
        Localized.of(context).sub_categroy,
        Localized.of(context).items,
        Localized.of(context).choices,
        Localized.of(context).extra,
        Localized.of(context).action,
      ],
      items: subcategories
          .map(
            (subcategory) => TableRow(
              children: [
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: AppSwitchWidget(
                      isActive: subcategory.enabled ?? false,
                      switchValueUpdated: (_) {},
                    ),
                  ),
                ),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      subcategory.name ?? placeHolder,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                  ),
                ),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      '${subcategory.itemsCount ?? 0}',
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                  ),
                ),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      '-',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      '-',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
                const TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: ThemedSvg(
                    AppImages.moreIconPath,
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}
