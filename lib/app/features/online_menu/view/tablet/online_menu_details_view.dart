import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/online_menu/view/tablet/online_menu_new_category_view.dart';
import 'package:srp/app/features/online_menu/view/tablet/online_menu_item_details_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class OnlineMenuDetailsView extends StatelessWidget {
  final VoidCallback? onAddNewCategory;
  final VoidCallback? onBack;

  const OnlineMenuDetailsView({
    super.key,
    this.onAddNewCategory,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25.r),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: GestureDetector(
                    onTap: onBack ?? () => Navigator.of(context).pop(),
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.blackE3E3E3,
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ),
                12.w.horizontalSpace,
                Text(
                  'Main Menu',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 18.sp,
                      ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 260.w,
                  child: ElevatedButton.icon(
                    icon: const ThemedSvg(AppImages.addIconPath),
                    onPressed: () {
                      if (onAddNewCategory != null) {
                        onAddNewCategory!();
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnlineMenuNewCategoryView(),
                          ),
                        );
                      }
                    },
                    label: Text(
                      Localized.of(context).add_new_category,
                    ),
                  ),
                ),
              ],
            ),
            12.h.verticalSpace,
            DataTableWidget(
              tableActions: [
                Localized.of(context).active,
                Localized.of(context).image,
                Localized.of(context).category,
                Localized.of(context).sub_categroy,
                Localized.of(context).orders,
                Localized.of(context).total_items,
                Localized.of(context).action,
              ],
              columnWidths: {
                0: FixedColumnWidth(62.w),
              },
              items: [
                TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Center(
                          child: AppSwitchWidget(
                            isActive: true,
                            switchValueUpdated: (value) {},
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: const Icon(Icons.image)),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Plats',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Pates, Salades',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '1',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '24',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    const OnlineMenuItemDetailsView(),
                              ),
                            );
                          },
                          child: const ThemedSvg(AppImages.moreIconPath),
                        ),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Center(
                          child: AppSwitchWidget(
                            isActive: true,
                            switchValueUpdated: (value) {},
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: const Icon(Icons.image)),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Plats',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Pates, Salades',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '1',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '24',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: const ThemedSvg(AppImages.moreIconPath),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Center(
                          child: AppSwitchWidget(
                            isActive: true,
                            switchValueUpdated: (value) {},
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: const Icon(Icons.image)),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Plats',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Pates, Salades',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '1',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '24',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: const ThemedSvg(AppImages.moreIconPath),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Center(
                          child: AppSwitchWidget(
                            isActive: true,
                            switchValueUpdated: (value) {},
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: const Icon(Icons.image)),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Plats',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Pates, Salades',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '1',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '24',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: const ThemedSvg(AppImages.moreIconPath),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Center(
                          child: AppSwitchWidget(
                            isActive: true,
                            switchValueUpdated: (value) {},
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: const Icon(Icons.image)),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Plats',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Pates, Salades',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '1',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '24',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: const ThemedSvg(AppImages.moreIconPath),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Center(
                          child: AppSwitchWidget(
                            isActive: false,
                            switchValueUpdated: (value) {},
                          ),
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: const Icon(Icons.image)),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Plats',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          'Pates, Salades',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '1',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Text(
                          '24',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: const ThemedSvg(AppImages.moreIconPath),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
