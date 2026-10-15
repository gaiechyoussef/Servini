import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class SportMobileSidebar extends StatelessWidget {
  const SportMobileSidebar({
    super.key,
    required this.currentPageIndex,
    required this.onPageSelected,
  });

  final int currentPageIndex;
  final ValueChanged<int> onPageSelected;

  List<String> _pageTitles(BuildContext context) {
 
    return [
      Localized.of(context).sport_rules_slots_title,
      Localized.of(context).sport_delay_policy_title,
      Localized.of(context).sport_notifications_reminders_title,
    ];
  }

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
              return _MobileSidebarItem(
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

class _MobileSidebarItem extends StatelessWidget {
  const _MobileSidebarItem({
    required this.title,
    this.isSelected = false,
    this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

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
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16.sp,
          color: AppColors.greyB1B1B1,
        ),
        selected: isSelected,
        onTap: onTap,
      ),
    );
  }
}


