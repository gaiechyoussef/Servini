import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class MobileReservationSidebar extends StatelessWidget {
  final int currentPageIndex;
  final ValueChanged<int> onPageSelected;

  const MobileReservationSidebar({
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

    return SingleChildScrollView(
      padding: AppPaddings.allOffsetSmallPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: pages.length,
            separatorBuilder: (context, index) => 12.verticalSpace,
            itemBuilder: (context, index) {
              return MobileSidebarItem(
                title: pages[index],
                isSelected: currentPageIndex == index,
                onTap: () => onPageSelected(index),
              );
            },
          ),
        ],
      ),
    );
  }
}

class MobileSidebarItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  const MobileSidebarItem({
    Key? key,
    required this.title,
    this.isSelected = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.transparentColor,
      shape: const RoundedRectangleBorder(
        borderRadius: AppBorderRadius.smallBorderRadius,
      ),
      child: ListTile(
        contentPadding: AppPaddings.allOffsetSmallPadding,
        title: Text(title, style: Theme.of(context).textTheme.displayMedium),
        trailing: Icon(Icons.arrow_forward_ios,
            size: 16.sp, color: AppColors.greyB1B1B1),
        onTap: onTap,
      ),
    );
  }
}
