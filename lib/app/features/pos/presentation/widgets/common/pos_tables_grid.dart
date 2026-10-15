import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_item_card.dart';

class POSTablesGrid extends StatelessWidget {
  final Map<String, PosTable> tables;
  final String? selectedTable;
  final Function(String) onTableSelected;
  final Function(String) onAssistRequest;
  final Function() onRefresh;
  final Function() onTransfer;
  final Function() onReturn;
  final Function() onBalance;

  const POSTablesGrid({
    super.key,
    required this.tables,
    this.selectedTable,
    required this.onTableSelected,
    required this.onAssistRequest,
    required this.onRefresh,
    required this.onTransfer,
    required this.onReturn,
    required this.onBalance,
  });

  @override
  Widget build(BuildContext context) {
    final tableList = tables.values.toList()
      ..sort((a, b) => a.number.compareTo(b.number));

    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.2,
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
                onTap: () => onTableSelected(table.number),
                status: status,
                data: data,
                showAssistNotification: table.hasAssistRequest,
                onAssistTap: () => onAssistRequest(table.number),
              );
            },
          ),
        ),
        _buildBottomActions(context),
      ],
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

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      height: 190.h,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            offset: Offset(0, -11),
            blurRadius: 10.7,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildActionButton('Refresh', AppColors.blue0066FF,
              AppImages.refreshPos, onRefresh, context),
          SizedBox(width: 12.w),
          _buildActionButton('Transfer', const Color.fromARGB(255, 65, 27, 136),
              AppImages.transferPos, onTransfer, context),
          SizedBox(width: 12.w),
          _buildActionButton('Retour', AppColors.blue0066FF,
              AppImages.retrunPos, onReturn, context),
          SizedBox(width: 12.w),
          _buildActionButton('Balance', const Color.fromARGB(255, 65, 27, 136),
              AppImages.balancePos, onBalance, context),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, Color color, String iconPath,
      VoidCallback onTap, BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150.h,
        width: 148.w,
        decoration: BoxDecoration(
          color: AppColors.grey595959,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ThemedSvg(iconPath),
            SizedBox(height: 7.h),
            Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .displayMedium
                  ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
