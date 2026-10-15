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

class TabletCatalogAvailableChoicesView extends StatelessWidget {
  const TabletCatalogAvailableChoicesView({
    this.menuId,
    super.key,
  });

  final String? menuId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        final catalogBloc = context.read<CatalogBloc>();
        final bool isLoading = state is ChoicesLoading;
        final String? errorMessage =
            state is ChoicesFailure ? state.message : null;

        // Group items by availability
        final availableItems = catalogBloc.choices
            .where((item) => (item.enabled ?? item.isActive) == true)
            .toList();
        final unavailableItems = catalogBloc.choices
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
                  'Error loading choices',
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
                  'No choices available',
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
              Text(
                'Choices',
                style: Theme.of(context).textTheme.titleLarge,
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
            'Choice name',
            Localized.of(context).description,
            Localized.of(context).action,
          ],
          columnWidths: {
            0: FixedColumnWidth(66.w),
            3: FixedColumnWidth(85.w),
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
                                final choice = entry.value;
                                final choiceName = choice.name ?? '-';
                                final isEnabled =
                                    choice.enabled ?? choice.isActive ?? false;

                                // Show confirmation dialog
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: Text(
                                      isEnabled
                                          ? 'Disable Choice'
                                          : 'Enable Choice',
                                    ),
                                    content: Text(
                                      isEnabled
                                          ? 'Are you sure you want to disable "$choiceName"?'
                                          : 'Are you sure you want to enable "$choiceName"?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dialogContext)
                                                .pop(false),
                                        child:
                                            Text(Localized.of(context).cancel),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dialogContext)
                                                .pop(true),
                                        child:
                                            Text(Localized.of(context).confirm),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirmed == true && choice.id != null) {
                                  // Use the stored menuCategoryId from bloc if available
                                  final categoryIdToUse =
                                      catalogBloc.menuCategoryId ??
                                          menuId ??
                                          '';

                                  catalogBloc.add(
                                    ToggleItemEnabledEvent(
                                      itemName: choiceName,
                                      itemId: choice.id!,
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
                      // Choice name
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

                      // Description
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
                  ))
              .toList(),
        ),
      ],
    );
  }
}
