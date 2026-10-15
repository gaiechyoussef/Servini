import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class POSCategorySelector extends StatelessWidget {
  final dynamic catalogue;
  final String? selectedCategory;
  final Function(String) onCategoryChanged;

  const POSCategorySelector({
    super.key,
    this.catalogue,
    this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (catalogue == null) return const SizedBox.shrink();

    return Container(
      width: 130.w,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: catalogue.categories.length,
              itemBuilder: (context, index) {
                final categoryId = catalogue.categories.keys.elementAt(index);
                final category = catalogue.categories[categoryId]!;
                final isSelected = selectedCategory == categoryId;

                return GestureDetector(
                  onTap: () => onCategoryChanged(categoryId),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      width: 134.w,
                      height: 100.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.whiteF4F4F4,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryColor
                              : AppColors.black080D1C,
                          width: 3.w,
                        ),
                      ),
                      child: Column(
                        children: [
                          if (category.imageUrl != null &&
                              category.imageUrl!.isNotEmpty)
                            Image.network(
                              width: double.infinity,
                              height: 70,
                              category.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.restaurant,
                                  color: AppColors.whiteColor,
                                  size: 20.sp,
                                );
                              },
                            ),
                          const Spacer(),
                          Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                                color: AppColors.whiteF4F4F4,
                                borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(12),
                                    bottomLeft: Radius.circular(12))),
                            child: Text(
                              category.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.black080D1C,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 10.sp,
                                  ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}