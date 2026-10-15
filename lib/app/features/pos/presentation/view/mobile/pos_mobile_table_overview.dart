import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/pos_actions_helper.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_item_card.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/pos_mobile_filter_bottom_sheet.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/mobile_catalogue_sheet.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/refund/mobile_refund_modal.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class PosMobileTableOverview extends StatelessWidget {
  final POSCatalogue? catalogue;
  final String? selectedCategory;
  final List<MenuItem> currentMenuItems;
  final String? selectedMenuItem;
  final VoidCallback? onNavigateToBalance;
  final Function(String) onMenuItemSelected;

  const PosMobileTableOverview({
    super.key,
    this.catalogue,
    this.selectedCategory,
    required this.currentMenuItems,
    this.selectedMenuItem,
    this.onNavigateToBalance,
    required this.onMenuItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        if (tableState is! TableActive) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
          children: [
            Column(
              children: [
                _buildFilterBar(context),
                Expanded(
                  child: _buildTableGrid(
                    context,
                    tableState.tables,
                    tableState.selectedTable,
                  ),
                ),
              ],
            ),

            // Floating bottom bar overlay
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: IgnorePointer(
                ignoring: false,
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom + 8.h,
                  ),
                  child: _buildBottomActionBar(context),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFilterBar(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        final hasActiveFilters = tableState is TableActive &&
            (tableState.selectedZones.isNotEmpty ||
                tableState.selectedStatuses.isNotEmpty);

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                    ),
              ),
              GestureDetector(
                onTap: () {
                  if (tableState is TableActive) {
                    final availableZones = tableState.tables.values
                        .map((t) => t.zone)
                        .whereType<String>()
                        .toSet()
                        .toList();

                    final tableBloc = context.read<TableBloc>();

                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      builder: (modalContext) => BlocProvider.value(
                        value: tableBloc,
                        child: PosMobileFilterBottomSheet(
                          availableZones: availableZones,
                          selectedZones: tableState.selectedZones,
                          selectedStatuses: tableState.selectedStatuses,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: AppColors.black3A3A3A,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.filterIcon,
                        width: 16.w,
                        height: 16.h,
                        colorFilter: ColorFilter.mode(
                          AppColors.whiteColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        hasActiveFilters ? 'Filtered' : 'All',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.whiteColor,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTableGrid(
    BuildContext context,
    Map<String, PosTable> tables,
    String? selectedTable,
  ) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        return BlocBuilder<POSManagerBloc, POSManagerState>(
          builder: (context, managerState) {
            final tablesToShow =
                tableState is TableActive ? tableState.filteredTables : tables;

            final tableList = tablesToShow.values.toList()
              ..sort((a, b) => a.number.compareTo(b.number));

            final selectedQuickAction = managerState is POSManagerActive
                ? managerState.selectedQuickAction
                : null;

            return Container(
              padding: EdgeInsets.all(12.w),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4.w,
                  mainAxisSpacing: 4.h,
                  childAspectRatio: 1,
                ),
                itemCount: tableList.length,
                itemBuilder: (context, index) {
                  final table = tableList[index];
                  final isSelected = selectedTable == table.number;
                  final status = _convertTableStatusToPOSStatus(table.status);
                  final data = _getDataForTable(table);

                  return POSItemCardFactory.createTableCard(
                    tableNumber: table.number,
                    isSelected: isSelected,
                    onTap: () =>
                        _onTableTap(context, table.number, selectedQuickAction),
                    status: status,
                    data: data,
                    showAssistNotification: table.hasAssistRequest,
                    onAssistTap: () {
                      POSActionsHelper.handleAssistRequest(
                        context,
                        table.number,
                      );
                    },
                    borderRadius: 4.r,
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomActionBar(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = 12.w * 2;
    final buttonSpacing = 12.w * 2.5;
    final buttonWidth = (screenWidth - horizontalPadding - buttonSpacing) / 3;

    return BlocBuilder<POSManagerBloc, POSManagerState>(
      builder: (context, managerState) {
        final selectedQuickAction = managerState is POSManagerActive
            ? managerState.selectedQuickAction
            : null;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: buttonWidth,
                    child: _buildActionButton(
                      context,
                      label: 'Order',
                      color: AppColors.primaryColor,
                      iconPath: AppImages.addQuickOrderPos,
                      isSelected: selectedQuickAction == 'order',
                      onTap: () => _onQuickActionTap(
                        context,
                        'order',
                        selectedQuickAction,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: buttonWidth,
                    child: _buildActionButton(
                      context,
                      label: 'Reinit',
                      color: AppColors.blue0066FF,
                      iconPath: AppImages.refreshPos,
                      isSelected: selectedQuickAction == 'reinit',
                      onTap: () => _onQuickActionTap(
                        context,
                        'reinit',
                        selectedQuickAction,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: buttonWidth,
                    child: _buildActionButton(
                      context,
                      label: 'Transfer',
                      color: const Color.fromARGB(255, 65, 27, 136),
                      iconPath: AppImages.transferPos,
                      isSelected: selectedQuickAction == 'transfer',
                      onTap: () => _onQuickActionTap(
                        context,
                        'transfer',
                        selectedQuickAction,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: buttonWidth,
                    child: _buildActionButton(
                      context,
                      label: 'Retour',
                      color: AppColors.green0BC2AA,
                      iconPath: AppImages.retrunPos,
                      isSelected: selectedQuickAction == 'return',
                      onTap: () => _onQuickActionTap(
                        context,
                        'return',
                        selectedQuickAction,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  SizedBox(
                    width: buttonWidth,
                    child: _buildActionButton(
                      context,
                      label: 'Qr Code',
                      color: const Color(0xFF4B0082),
                      iconPath: AppImages.qrCodePlaceholder,
                      isSelected: selectedQuickAction == 'qr_code',
                      onTap: () => _onQuickActionTap(
                        context,
                        'qr_code',
                        selectedQuickAction,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required Color color,
    required String iconPath,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final isSvg = iconPath.endsWith('.svg');

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.r),
          border: isSelected
              ? Border.all(color: AppColors.primaryColor, width: 2.w)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            isSvg
                ? SvgPicture.asset(
                    iconPath,
                    width: 14.w,
                    height: 14.h,
                    colorFilter: ColorFilter.mode(
                      AppColors.whiteColor,
                      BlendMode.srcIn,
                    ),
                  )
                : Image.asset(
                    iconPath,
                    width: 14.w,
                    height: 14.h,
                  ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  POSItemStatus _convertTableStatusToPOSStatus(TableStatus status) {
    switch (status) {
      case TableStatus.empty:
        return POSItemStatus.empty;
      case TableStatus.reserved:
        return POSItemStatus.reserved;
      case TableStatus.ready:
        return POSItemStatus.ready;
      case TableStatus.newOrder:
        return POSItemStatus.newOrder;
      case TableStatus.paid:
        return POSItemStatus.paid;
      case TableStatus.served:
        return POSItemStatus.served;
      case TableStatus.occupied:
        return POSItemStatus.newOrder;
      case TableStatus.needsAttention:
        return POSItemStatus.newOrder;
    }
  }

  POSItemData? _getDataForTable(PosTable table) {
    if (table.status == TableStatus.empty ||
        table.status == TableStatus.reserved) {
      return null;
    }

    return POSItemData(
      guestCount: table.guestCount ?? 2,
      duration: table.duration != null
          ? '${(table.duration! ~/ 60).toString().padLeft(2, '0')}:${(table.duration! % 60).toInt().toString().padLeft(2, '0')}'
          : '00:00',
      orderCount: table.orderCount ?? 1,
      total: table.total ?? 0.0,
    );
  }

  void _onTableTap(
    BuildContext context,
    String tableNumber,
    String? quickAction,
  ) {
    final posManagerBloc = context.read<POSManagerBloc>();
    posManagerBloc.add(SelectTableForOrder(tableNumber));

    if (quickAction != null) {
      // Apply quick action and stay in table overview
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _executeQuickAction(context, quickAction, tableNumber);
        posManagerBloc.add(const ClearQuickAction());
      });
    } else {
      // Only navigate to selected table screen when clicking table directly
      posManagerBloc.add(const NavigateToSelectedTableScreen());
    }
  }

  void _onQuickActionTap(
    BuildContext context,
    String actionKey,
    String? currentSelection,
  ) {
    final posManagerBloc = context.read<POSManagerBloc>();
    if (currentSelection == actionKey) {
      posManagerBloc.add(const ClearQuickAction());
    } else {
      posManagerBloc.add(SelectQuickAction(actionKey));
    }
  }

  void _executeQuickAction(
    BuildContext context,
    String quickAction,
    String tableNumber,
  ) {
    switch (quickAction) {
      case 'order':
        _showCatalogueSheet(context, tableNumber);
        break;
      case 'reinit':
        POSActionsHelper.handleRefresh(context);
        break;
      case 'transfer':
        POSActionsHelper.handleTransfer(context);
        break;
      case 'return':
        _showMobileRefundModal(context, tableNumber);
        break;
      case 'qr_code':
        // TODO: Implement QR code action when available.
        break;
    }
  }

  void _showCatalogueSheet(BuildContext context, String tableNumber) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => MobileCatalogueSheet(
        tableNumber: tableNumber,
      ),
    );
  }

  void _showMobileRefundModal(BuildContext context, String tableNumber) {
    final tableOrders = POSActionsHelper.getTableOrders(context, tableNumber);
    if (tableOrders.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selected table has no orders'),
          backgroundColor: AppColors.redB42B30,
        ),
      );
      return;
    }

    final posManagerBloc = context.read<POSManagerBloc>();
    final tableBloc = context.read<TableBloc>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: posManagerBloc),
          BlocProvider.value(value: tableBloc),
        ],
        child: MobileRefundModal(
          tableNumber: tableNumber,
          orderItems: tableOrders,
          rootContext: context,
        ),
      ),
    );
  }
}
