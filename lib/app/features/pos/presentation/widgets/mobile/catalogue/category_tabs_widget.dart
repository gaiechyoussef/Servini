import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/catalogue_category_group.dart';

class CategoryTabsWidget extends StatelessWidget {
  final TabController tabController;
  final List<CatalogueCategoryGroup> groups;

  const CategoryTabsWidget({
    super.key,
    required this.tabController,
    required this.groups,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
      child: TabBar(
        controller: tabController,
        isScrollable: true,
        tabs: groups
            .map(
              (group) => Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(group.label),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      size: 16,
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
