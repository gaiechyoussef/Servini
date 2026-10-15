import 'package:flutter/material.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_item_card.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class POSTableStatusHelper {
  static POSItemStatus getPOSItemStatus(TableStatus status) {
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

  static Color getStatusColor(TableStatus status) {
    switch (status) {
      case TableStatus.empty:
        return AppColors.black3A3A3A;
      case TableStatus.reserved:
        return AppColors.redB42B30;
      case TableStatus.ready:
        return AppColors.orangeFF4500;
      case TableStatus.newOrder:
        return AppColors.blue0066FF;
      case TableStatus.paid:
        return AppColors.green9DB30D;
      case TableStatus.served:
        return AppColors.green00360E;
      case TableStatus.occupied:
        return AppColors.blue0066FF;
      case TableStatus.needsAttention:
        return AppColors.blue0066FF;
    }
  }

  static String getStatusLabel(TableStatus status) {
    switch (status) {
      case TableStatus.empty:
        return 'Inactif';
      case TableStatus.reserved:
        return 'Reserved';
      case TableStatus.ready:
        return 'Ready';
      case TableStatus.newOrder:
        return 'New Order';
      case TableStatus.paid:
        return 'Paid';
      case TableStatus.served:
        return 'Opened';
      case TableStatus.occupied:
        return 'New Order';
      case TableStatus.needsAttention:
        return 'New Order';
    }
  }

  static IconData getStatusIcon(TableStatus status) {
    switch (status) {
      case TableStatus.empty:
        return Icons.send_outlined;
      case TableStatus.reserved:
        return Icons.event_busy;
      case TableStatus.ready:
        return Icons.restaurant;
      case TableStatus.newOrder:
        return Icons.send;
      case TableStatus.paid:
        return Icons.receipt;
      case TableStatus.served:
        return Icons.account_balance_wallet;
      case TableStatus.occupied:
        return Icons.send;
      case TableStatus.needsAttention:
        return Icons.send;
    }
  }

  static TableStatusInfo getStatusInfo(TableStatus status) {
    return TableStatusInfo(
      status: status,
      color: getStatusColor(status),
      label: getStatusLabel(status),
      icon: getStatusIcon(status),
    );
  }

  static List<TableStatusInfo> getAllStatuses() {
    return TableStatus.values.map((status) => getStatusInfo(status)).toList();
  }
}

class TableStatusInfo {
  final TableStatus status;
  final Color color;
  final String label;
  final IconData icon;

  const TableStatusInfo({
    required this.status,
    required this.color,
    required this.label,
    required this.icon,
  });
}
