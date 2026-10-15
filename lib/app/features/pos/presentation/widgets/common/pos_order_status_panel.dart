import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/order_item_tile.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_panel_content.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class POSOrderStatusPanel extends StatelessWidget {
  final String selectedMode;
  final String? selectedTable;
  final Map<String, List<bool>> selectionStates;
  final String? expandedTile;
  final Function(String) onToggleExpansion;
  final Function(String, int) onToggleItemSelection;
  final Function(String) onToggleSelectAll;
  final Map<String, OrderItem> currentOrderItems;
  final Function(String) onRemoveOrderItem;
  final Function(OrderItem) onUpdateOrderItem;
  final Function() onConfirmOrder;
  final Function() onConfirmQuickOrder;
  final Function() onCancelOrder;

  const POSOrderStatusPanel({
    super.key,
    required this.selectedMode,
    this.selectedTable,
    required this.selectionStates,
    this.expandedTile,
    required this.onToggleExpansion,
    required this.onToggleItemSelection,
    required this.onToggleSelectAll,
    required this.currentOrderItems,
    required this.onRemoveOrderItem,
    required this.onUpdateOrderItem,
    required this.onConfirmOrder,
    required this.onConfirmQuickOrder,
    required this.onCancelOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350.w,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          12.h.verticalSpace,
          SizedBox(
            height: 28.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const ThemedSvg(AppImages.areaIconPos),
                Text(
                  'AREA: P1',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
                const ThemedSvg(AppImages.tableIconPos),
                Text(
                  'TABLE: ${selectedTable ?? '0'}',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
                const ThemedSvg(AppImages.orderNumberPos),
                Text(
                  'ORDER#20',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: POSPanelContent(
              selectedMode: selectedMode,
              selectedTable: selectedTable,
              selectionStates: selectionStates,
              expandedTile: expandedTile,
              onToggleExpansion: onToggleExpansion,
              onToggleItemSelection: onToggleItemSelection,
              onToggleSelectAll: onToggleSelectAll,
              currentOrderItems: currentOrderItems,
              onRemoveOrderItem: onRemoveOrderItem,
              onUpdateOrderItem: onUpdateOrderItem,
              onConfirmOrder: onConfirmOrder,
              onConfirmQuickOrder: onConfirmQuickOrder,
              onCancelOrder: onCancelOrder,
            ),
          ),
        ],
      ),
    );
  }
}