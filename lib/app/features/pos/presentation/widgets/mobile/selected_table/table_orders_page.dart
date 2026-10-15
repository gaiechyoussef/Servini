import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/assist_request.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/order_status_expansion_tile_mobile.dart';
import 'package:srp/config/colors/app_colors.dart';

class TableOrdersPage extends StatefulWidget {
  const TableOrdersPage({super.key});

  @override
  State<TableOrdersPage> createState() => TableOrdersPageState();
}

class TableOrdersPageState extends State<TableOrdersPage> {
  String? _expandedTileKey; // Track which tile is expanded
  final GlobalKey _assistTileKey = GlobalKey();

  void _handleTileToggle(String tileKey) {
    setState(() {
      if (_expandedTileKey == tileKey) {
        _expandedTileKey = null; // Close if already open
      } else {
        _expandedTileKey = tileKey; // Open this tile, close others
      }
    });
  }

  void expandAssistTile() {
    setState(() {
      _expandedTileKey = 'assist';
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _assistTileKey.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        if (tableState is! TableActive || tableState.selectedTable == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final table = tableState.tables[tableState.selectedTable!];
        if (table == null) {
          return const Center(child: Text('Table not found'));
        }

        final ordersByStatus = <UIOrderStatus, List<domain.Order>>{};
        for (final order in table.orders) {
          final status = _mapOrderStatusToUIOrderStatus(order.status);
          ordersByStatus.putIfAbsent(status, () => []).add(order);
        }

        final assistState = context.read<AssistBloc>().state;
        final assistRequests = assistState is AssistActive
            ? assistState.requests.values
                .where((request) =>
                    request.tableNumber == table.number && !request.isCompleted)
                .toList()
            : <AssistRequest>[];

        return Container(
          color: AppColors.black0E0E0E,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(8.w),
            child: Column(
              children: [
                if (assistRequests.isNotEmpty)
                  Container(
                    key: _assistTileKey,
                    child: OrderStatusExpansionTileMobile(
                      title: 'Assist Requests',
                      count: assistRequests.length,
                      color: AppColors.primaryColor,
                      icon: Icons.notifications,
                      isExpanded: _expandedTileKey == 'assist',
                      onToggle: () => _handleTileToggle('assist'),
                      children:
                          _buildAssistRequestTiles(context, assistRequests),
                    ),
                  ),
                OrderStatusExpansionTileMobile(
                  title: 'New Orders',
                  count: ordersByStatus[UIOrderStatus.newOrders]?.length ?? 0,
                  color: AppColors.blue0066FF,
                  icon: Icons.send,
                  status: UIOrderStatus.newOrders,
                  isExpanded: _expandedTileKey == 'newOrders',
                  onToggle: () => _handleTileToggle('newOrders'),
                  orders: ordersByStatus[UIOrderStatus.newOrders] ?? [],
                  enableSelection: true,
                  selectionHint: 'Select the accepted orders',
                  onAcceptAll: () {
                    // TODO: Hook accept all logic.
                  },
                  onDenyOrder: (order) {
                    // TODO: Hook deny per order logic.
                  },
                  actionButtons: [
                    OrderStatusActionButton(
                      label: 'Accept',
                      backgroundColor: AppColors.blue0066FF,
                      textColor: AppColors.whiteColor,
                      icon: Icons.check_circle,
                      onPressed: () {
                        // TODO: Hook accept logic.
                      },
                    ),
                    OrderStatusActionButton(
                      label: 'Deny',
                      backgroundColor: AppColors.redB7001A,
                      textColor: AppColors.whiteColor,
                      icon: Icons.close,
                      onPressed: () {
                        // TODO: Hook deny logic.
                      },
                    ),
                  ],
                ),
                OrderStatusExpansionTileMobile(
                  title: 'Accepted',
                  count: ordersByStatus[UIOrderStatus.accepted]?.length ?? 0,
                  color: AppColors.whiteColor,
                  icon: Icons.check_circle,
                  status: UIOrderStatus.accepted,
                  isExpanded: _expandedTileKey == 'accepted',
                  onToggle: () => _handleTileToggle('accepted'),
                  orders: ordersByStatus[UIOrderStatus.accepted] ?? [],
                ),
                OrderStatusExpansionTileMobile(
                  title: 'Being prepared',
                  count: ordersByStatus[UIOrderStatus.beingPrepared]?.length ?? 0,
                  color: AppColors.orangeFF9800,
                  icon: Icons.restaurant,
                  status: UIOrderStatus.beingPrepared,
                  isExpanded: _expandedTileKey == 'beingPrepared',
                  onToggle: () => _handleTileToggle('beingPrepared'),
                  orders: ordersByStatus[UIOrderStatus.beingPrepared] ?? [],
                ),
                OrderStatusExpansionTileMobile(
                  title: 'Ready',
                  count: ordersByStatus[UIOrderStatus.ready]?.length ?? 0,
                  color: AppColors.orangeFF4500,
                  icon: Icons.restaurant_menu,
                  status: UIOrderStatus.ready,
                  isExpanded: _expandedTileKey == 'ready',
                  onToggle: () => _handleTileToggle('ready'),
                  orders: ordersByStatus[UIOrderStatus.ready] ?? [],
                  enableSelection: true,
                  selectionHint: 'Select the ready orders',
                ),
                OrderStatusExpansionTileMobile(
                  title: 'Paid orders',
                  count: ordersByStatus[UIOrderStatus.paid]?.length ?? 0,
                  color: AppColors.green3E9353,
                  icon: Icons.receipt,
                  status: UIOrderStatus.paid,
                  isExpanded: _expandedTileKey == 'paid',
                  onToggle: () => _handleTileToggle('paid'),
                  orders: ordersByStatus[UIOrderStatus.paid] ?? [],
                ),
                OrderStatusExpansionTileMobile(
                  title: 'Canceled orders',
                  count: ordersByStatus[UIOrderStatus.canceled]?.length ?? 0,
                  color: AppColors.redB7001A,
                  icon: Icons.cancel,
                  status: UIOrderStatus.canceled,
                  isExpanded: _expandedTileKey == 'canceled',
                  onToggle: () => _handleTileToggle('canceled'),
                  orders: ordersByStatus[UIOrderStatus.canceled] ?? [],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildAssistRequestTiles(
    BuildContext context,
    List<AssistRequest> assistRequests,
  ) {
    return assistRequests.map((request) {
      final timeAgo = _getTimeAgo(request.requestedAt);
      return Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.black3A3A3A,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: AppColors.primaryColor,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.primaryColor,
                  backgroundImage: const NetworkImage(
                    'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=40',
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.customerName,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        timeAgo,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color:
                                  AppColors.whiteColor.withValues(alpha: 0.6),
                              fontSize: 11.sp,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    context
                        .read<AssistBloc>()
                        .add(CompleteAssistRequest(request.id));
                  },
                  icon: Icon(
                    Icons.check_circle,
                    color: AppColors.green0BC2AA,
                    size: 24.sp,
                  ),
                ),
              ],
            ),
            if (request.note.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.black212121,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Text(
                  request.note,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.whiteColor.withValues(alpha: 0.8),
                      ),
                ),
              ),
            ],
          ],
        ),
      );
    }).toList();
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  UIOrderStatus _mapOrderStatusToUIOrderStatus(domain.OrderStatus orderStatus) {
    return OrderStatusMapper.toUI(orderStatus);
  }
}
