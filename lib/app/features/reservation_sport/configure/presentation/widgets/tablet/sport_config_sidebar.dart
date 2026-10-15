import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class SportConfigSidebar extends StatelessWidget {
  const SportConfigSidebar({
    super.key,
    required this.currentIndex,
    required this.onPageSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onPageSelected;

  List<String> _items(BuildContext context) => [
        Localized.of(context).sport_sidebar_rules_slots,
        Localized.of(context).sport_sidebar_delay_policy,
        Localized.of(context).sport_sidebar_notifications_reminders,
      ];

  @override
  Widget build(BuildContext context) {
    final items = _items(context);
    return Container(
      color: AppColors.transparentColor,
      width: 420.w,
      padding: AppPaddings.allOffsetMediumPadding,
      child: Column(
        children: List.generate(items.length, (index) {
          return Column(
            children: [
              _SidebarItem(
                title: items[index],
                isSelected: currentIndex == index,
                onTap: () => onPageSelected(index),
              ),
              if (index < items.length - 1) SizedBox(height: 12.h),
            ],
          );
        }),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;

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
