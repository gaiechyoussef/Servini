import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletCatalogAvailableExtrasView extends StatelessWidget {
  const TabletCatalogAvailableExtrasView({
    required this.onAddExtraPressed,
    this.menuId,
    this.onEditExtraPressed,
    super.key,
  });

  final VoidCallback onAddExtraPressed;
  final String? menuId;
  final Function(ExtraEntity)? onEditExtraPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        final catalogBloc = context.read<CatalogBloc>();
        final bool isLoading = state is ExtrasLoading;
        final String? errorMessage =
            state is ExtrasFailure ? state.message : null;

        // Group items by availability
        final availableItems = catalogBloc.extras
            .where((item) => (item.enabled ?? item.isActive) == true)
            .toList();
        final unavailableItems = catalogBloc.extras
            .where((item) => (item.enabled ?? item.isActive) != true)
            .toList();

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
                  'Error loading extras',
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
                  'No extras available',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              24.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Localized.of(context).extra,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(
                    width: 340.w,
                    child: ElevatedButton(
                      onPressed: onAddExtraPressed,
                      child: Text(
                        Localized.of(context).add_new_extra,
                      ),
                    ),
                  )
                ],
              ),
              20.h.verticalSpace,
              if (availableItems.isNotEmpty) ...[
                _buildItemsSection(
                  context: context,
                  items: availableItems,
                  title: 'Available',
                  catalogBloc: catalogBloc,
                ),
              ],
              if (availableItems.isNotEmpty && unavailableItems.isNotEmpty)
                20.h.verticalSpace,
              if (unavailableItems.isNotEmpty) ...[
                _buildItemsSection(
                  context: context,
                  items: unavailableItems,
                  title: 'Unavailable',
                  catalogBloc: catalogBloc,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildItemsSection({
    required BuildContext context,
    required List<ExtraEntity> items,
    required String title,
    required CatalogBloc catalogBloc,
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
            Localized.of(context).extra_name,
            Localized.of(context).description,
            Localized.of(context).price_ttc,
            Localized.of(context).tax,
            Localized.of(context).action,
          ],
          columnWidths: {
            0: FixedColumnWidth(66.w),
            1: FixedColumnWidth(260.w),
            2: FixedColumnWidth(300.w),
            5: FixedColumnWidth(85.w),
          },
          items: items
              .asMap()
              .entries
              .map((entry) => TableRow(
                    children: [
                      // Toggle Switch
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Center(
                            child: AppSwitchWidget(
                              isActive: entry.value.enabled ??
                                  entry.value.isActive ??
                                  false,
                              switchValueUpdated: (value) async {
                                final extra = entry.value;
                                final extraName = extra.name ?? '-';
                                final isEnabled =
                                    extra.enabled ?? extra.isActive ?? false;

                                // Show confirmation dialog
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: Text(
                                      isEnabled
                                          ? 'Disable Extra'
                                          : 'Enable Extra',
                                    ),
                                    content: Text(
                                      isEnabled
                                          ? 'Are you sure you want to disable "$extraName"?'
                                          : 'Are you sure you want to enable "$extraName"?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dialogContext)
                                                .pop(false),
                                        child: Text(
                                            Localized.of(dialogContext).cancel),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dialogContext)
                                                .pop(true),
                                        child: Text(Localized.of(dialogContext)
                                            .confirm),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirmed == true && extra.id != null) {
                                  // Use the stored menuCategoryId from bloc if available
                                  final categoryIdToUse =
                                      catalogBloc.menuCategoryId ??
                                          menuId ??
                                          '';

                                  catalogBloc.add(
                                    ToggleItemEnabledEvent(
                                      itemName: extraName,
                                      itemId: extra.id!,
                                      categoryId: categoryIdToUse,
                                      parentId: null,
                                      isEnabled: isEnabled,
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                      // Extra name
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Text(
                            entry.value.name ?? placeHolder,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ),

                      // Item Name
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Text(
                            entry.value.description ?? placeHolder,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ),
                      // Price TTC
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Text(
                            entry.value.priceTaxed != null
                                ? '+${entry.value.priceTaxed!.toStringAsFixed(2)} TND'
                                : placeHolder,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ),
                      // Tax (Taux)
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Text(
                            entry.value.priceTax != null
                                ? '+${entry.value.priceTax!.toStringAsFixed(2)}'
                                : placeHolder,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ),

                      // Actions
                      TableCell(
                        verticalAlignment: TableCellVerticalAlignment.middle,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: PopupMenuButton<String>(
                            icon: ThemedSvg(
                              AppImages.moreIconPath,
                              width: 20.w,
                              height: 20.h,
                            ),
                            onSelected: (value) {
                              if (value == 'edit' && onEditExtraPressed != null) {
                                onEditExtraPressed!(entry.value);
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ))
              .toList(),
        ),
      ],
    );
  }
}
