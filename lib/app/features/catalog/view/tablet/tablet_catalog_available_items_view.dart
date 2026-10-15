import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/catalog_entry_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TabletCatalogAvailableItemsView extends StatelessWidget {
  const TabletCatalogAvailableItemsView({
    super.key,
    this.categoryId,
    this.menuId,
  });

  final String? categoryId;
  final String? menuId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        final catalogBloc = context.read<CatalogBloc>();
        final bool isLoading = state is CatalogItemsLoading;
        final String? errorMessage =
            state is CatalogItemsFailure ? state.message : null;
        final availableItems = catalogBloc.categoryItemsEntities
            .where((item) => item.enabled == true)
            .toList();
        final unavailableItems = catalogBloc.categoryItemsEntities
            .where((item) => item.enabled != true)
            .toList();

        // Main content with header always visible
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header - Always visible
            Padding(
              padding: EdgeInsets.only(top: 24.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Localized.of(context).items,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(
                    width: 226.w,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const ThemedSvg(
                        AppImages.addIconPath,
                      ),
                      label: Text(
                        Localized.of(context).add_item,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            20.h.verticalSpace,
            Expanded(
              child: Builder(
                builder: (context) {
                  // Handle loading state
                  if (isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Handle error state
                  if (errorMessage != null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64.r,
                            color: Theme.of(context).colorScheme.error,
                          ),
                          16.h.verticalSpace,
                          Text(
                            'Error loading items',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          8.h.verticalSpace,
                          Text(
                            errorMessage,
                            style: Theme.of(context).textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  // Handle empty state
                  if (availableItems.isEmpty && unavailableItems.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: 64.r,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: .5),
                          ),
                          16.h.verticalSpace,
                          Text(
                            Localized.of(context).pos_no_items_available,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          8.h.verticalSpace,
                          Text(
                            Localized.of(context).items_will_appear_here,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    );
                  }

                  // Display items
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (availableItems.isNotEmpty) ...[
                          _buildItemsSection(
                            context: context,
                            items: availableItems,
                            title: 'Available',
                            catalogBloc: catalogBloc,
                            categoryId: categoryId,
                            menuId: menuId,
                          ),
                        ],
                        if (unavailableItems.isNotEmpty) ...[
                          if (availableItems.isNotEmpty) 20.h.verticalSpace,
                          _buildItemsSection(
                            context: context,
                            items: unavailableItems,
                            title: 'Unavailable',
                            catalogBloc: catalogBloc,
                            categoryId: categoryId,
                            menuId: menuId,
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildItemsSection({
    required BuildContext context,
    required List<CategoryItemEntity> items,
    required String title,
    required CatalogBloc catalogBloc,
    String? categoryId,
    String? menuId,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
          width: MediaQuery.of(context).size.width,
          color: AppColors.greyDCDCDC,
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        DataTableWidget(
          tableActions: [
            emptyString,
            Localized.of(context).image,
            Localized.of(context).item_name,
            Localized.of(context).type_choice,
            Localized.of(context).choices,
            Localized.of(context).extra,
            Localized.of(context).price,
            Localized.of(context).action,
          ],
          columnWidths: {
            0: FixedColumnWidth(80.w), // Toggle switch
            1: FixedColumnWidth(100.w), // Image
            2: FixedColumnWidth(100.w), // Image
            3: FixedColumnWidth(180.w), // Item name
            4: FixedColumnWidth(150.w), // Type choice
            5: FixedColumnWidth(200.w), // Choices
            6: FixedColumnWidth(200.w), // Extras
            7: FixedColumnWidth(100.w), // Price
            8: FixedColumnWidth(80.w), // Actions
          },
          items: items.asMap().entries.map((entry) {
            final item = entry.value;
            // Build type choice text using CatalogEntryEnum
            final typeChoiceText = item.type != null ? item.type!.name : '-';
            // Build choices text from children with type CHOICE
            final choicesText =
                item.children != null && item.children!.isNotEmpty
                    ? item.children!
                        .where((child) => child.type == CatalogEntryEnum.CHOICE)
                        .map((child) => child.name ?? '')
                        .where((name) => name.isNotEmpty)
                        .join(', ')
                    : '-';
            // Build extras text from children with type EXTRA
            final extrasText =
                item.children != null && item.children!.isNotEmpty
                    ? item.children!
                        .where((child) => child.type == CatalogEntryEnum.EXTRA)
                        .map((child) => child.name ?? '')
                        .where((name) => name.isNotEmpty)
                        .join(', ')
                    : '-';

            return TableRow(
              children: [
                // Toggle Switch
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Center(
                      child: AppSwitchWidget(
                        isActive: item.enabled ?? false,
                        switchValueUpdated: (value) async {
                          // Show confirmation dialog
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: Text(
                                value ? 'Enable Item' : 'Disable Item',
                              ),
                              content: Text(
                                value
                                    ? 'Are you sure you want to enable "${item.name ?? '-'}"?'
                                    : 'Are you sure you want to disable "${item.name ?? '-'}"?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(dialogContext).pop(false),
                                  child: Text(Localized.of(context).cancel),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(dialogContext).pop(true),
                                  child: Text(Localized.of(context).confirm),
                                ),
                              ],
                            ),
                          );

                          if (confirmed == true && item.id != null) {
                            // Use the stored menuCategoryId from bloc if available
                            final categoryIdToUse = categoryId ??
                                catalogBloc.menuCategoryId ??
                                menuId ??
                                '';
                            catalogBloc.add(
                              ToggleItemEnabledEvent(
                                itemName: item.name ?? '-',
                                itemId: item.id!,
                                categoryId: categoryIdToUse,
                                parentId: null,
                                isEnabled: item.enabled ?? false,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ),

                // Image
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(8.r),
                    child: item.image != null && item.image!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: CachedNetworkImage(
                              imageUrl: item.image!,
                              width: 60.w,
                              height: 60.h,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                width: 60.w,
                                height: 60.h,
                                color: Colors.grey[300],
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                width: 60.w,
                                height: 60.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: Colors.grey[300],
                                ),
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 24.sp,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ),
                          )
                        : Container(
                            width: 60.w,
                            height: 60.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: Colors.grey[300],
                            ),
                            child: Icon(
                              Icons.image_not_supported,
                              size: 24.sp,
                              color: Colors.grey[600],
                            ),
                          ),
                  ),
                ),
                // Item Name
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      item.name?.isNotEmpty == true ? item.name! : '-',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                // Type Choice
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      typeChoiceText,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                // Choices
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      choicesText,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                // Extras
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      extrasText,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                // Price
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      item.priceTaxed != null
                          ? item.priceTaxed!.toStringAsFixed(3)
                          : '-',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                // Actions
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: ThemedSvg(
                      AppImages.moreIconPath,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
