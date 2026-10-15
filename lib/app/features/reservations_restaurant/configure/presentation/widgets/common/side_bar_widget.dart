import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class SidebarItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  const SidebarItem({
    Key? key,
    required this.title,
    this.isSelected = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.allOffsetMediumPadding,
        decoration: BoxDecoration(
          color: AppColors.transparentColor,
          borderRadius: AppBorderRadius.mediumBorderRadius,
          border: Border.all(
            color: isSelected ? AppColors.greyB1B1B1 : AppColors.greyDBDBDB,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReservationSidebar extends StatelessWidget {
  final int currentPageIndex;
  final ValueChanged<int> onPageSelected;

  const ReservationSidebar({
    Key? key,
    required this.currentPageIndex,
    required this.onPageSelected,
  }) : super(key: key);

  List<String> _pageTitles(BuildContext context) => [
        Localized.of(context).general_settings,
        Localized.of(context).table_capacity_management,
        Localized.of(context).time_scheduling_rules,
        Localized.of(context).cancellation_no_show_policies,
        Localized.of(context).notifications_integration,
        Localized.of(context).advanced_features,
      ];

  @override
  Widget build(BuildContext context) {
    final pages = _pageTitles(context);
    return Container(
      color: AppColors.transparentColor,
      width: 450.w,
      padding: AppPaddings.allOffsetMediumPadding,
      child: Column(
        children: List.generate(pages.length, (index) {
          return Column(
            children: [
              SidebarItem(
                title: pages[index],
                isSelected: currentPageIndex == index,
                onTap: () => onPageSelected(index),
              ),
              if (index < pages.length - 1) SizedBox(height: 12.h),
            ],
          );
        }),
      ),
    );
  }
}
