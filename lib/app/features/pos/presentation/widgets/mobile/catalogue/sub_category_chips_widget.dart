import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/domain/entities/catalogue_category_group.dart';
import 'package:srp/config/colors/app_colors.dart';

class SubCategoryChipsWidget extends StatelessWidget {
  final List<CatalogueCategoryGroup> groups;
  final TabController tabController;
  final POSCatalogue catalogue;
  final String? selectedSubCategoryId;
  final Function(String) onSubCategorySelected;

  const SubCategoryChipsWidget({
    super.key,
    required this.groups,
    required this.tabController,
    required this.catalogue,
    required this.selectedSubCategoryId,
    required this.onSubCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final group = groups.isNotEmpty ? groups[tabController.index] : null;
    if (group == null || group.subCategoryIds.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 48.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final subId = group.subCategoryIds[index];
          final category = catalogue.categories[subId];
          final isSelected = selectedSubCategoryId == subId;
          return GestureDetector(
            onTap: () => onSubCategorySelected(subId),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.secondaryColor
                    : AppColors.orangeFF9800.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: Text(
                  category?.name ?? subId,
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemCount: group.subCategoryIds.length,
      ),
    );
  }
}

