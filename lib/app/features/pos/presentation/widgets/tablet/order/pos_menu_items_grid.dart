import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/order/pos_menu_item_card.dart';
import 'package:srp/config/colors/app_colors.dart';

class POSMenuItemsGrid extends StatelessWidget {
  final List<dynamic> currentMenuItems;
  final Function(String) onMenuItemSelected;
  final String? selectedMenuItem;

  const POSMenuItemsGrid({
    super.key,
    required this.currentMenuItems,
    required this.onMenuItemSelected,
    this.selectedMenuItem,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: 'Search items...',
            hintStyle: TextStyle(color: AppColors.whiteColor.withOpacity(0.5)),
            border: InputBorder.none,
            prefixIcon: const Icon(Icons.search, color: AppColors.whiteColor),
          ),
          style: const TextStyle(color: AppColors.whiteColor),
        ),

        Expanded(
          child: currentMenuItems.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: AppColors.whiteColor.withOpacity(0.5),
                        size: 48.sp,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'No items available',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.whiteColor.withOpacity(0.7),
                            ),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: EdgeInsets.all(8.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: currentMenuItems.length,
                  itemBuilder: (context, index) {
                    if (index >= currentMenuItems.length) {
                      return const SizedBox.shrink();
                    }
                    final item = currentMenuItems[index];
                    return POSMenuItemCard(
                      item: item,
                      isSelected: selectedMenuItem == item.id,
                      onTap: () => onMenuItemSelected(item.id),
                    );
                  },
                ),
        ),
      ],
    );
  }
}