import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/ticket_calculations_helper.dart';
import 'package:srp/app/features/pos/presentation/services/esc_pos_ticket_printer.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_payment_selection.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_receipt_preview.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_network_printer_sheet.dart';
import 'package:srp/config/colors/app_colors.dart';

class TicketPage extends StatefulWidget {
  const TicketPage({super.key});

  @override
  State<TicketPage> createState() => _TicketPageState();
}

class _TicketPageState extends State<TicketPage> {
  final PageController _innerPageController = PageController();

  @override
  void dispose() {
    _innerPageController.dispose();
    super.dispose();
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

        final filteredOrders = table.orders
            .where(
              (order) => order.status != domain.OrderStatus.pending,
            )
            .toList()
          ..sort(
            (a, b) => TicketCalculationsHelper.statusPriority(a.status)
                .compareTo(TicketCalculationsHelper.statusPriority(b.status)),
          );

        if (filteredOrders.isEmpty) {
          return Container(
            color: AppColors.black0E0E0E,
            alignment: Alignment.center,
            child: Text(
              'No orders ready for ticket yet.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor.withValues(alpha: 0.7),
                  ),
            ),
          );
        }

        final subtotal = TicketCalculationsHelper.calculateSubtotal(filteredOrders);
        final taxTotal = TicketCalculationsHelper.calculateTax(filteredOrders);
        final discountTotal = TicketCalculationsHelper.calculateDiscount(filteredOrders);
        final totalDue = TicketCalculationsHelper.calculateTotal(filteredOrders);
        final totalItems = TicketCalculationsHelper.calculateTotalItems(filteredOrders);
        final timestamp = DateTime.now();
        final receiptId = TicketCalculationsHelper.buildReceiptIdentifier(
          table.number,
          timestamp,
        );

        return Container(
          color: AppColors.black0E0E0E,
          child: PageView(
            controller: _innerPageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
                child: Column(
                  children: [
                    TicketReceiptPreview(
                      tableNumber: table.number,
                      orders: filteredOrders,
                      subtotal: subtotal,
                      taxTotal: taxTotal,
                      discountTotal: discountTotal,
                      totalDue: totalDue,
                      totalItems: totalItems,
                      receiptId: receiptId,
                      timestamp: timestamp,
                    ),
                    SizedBox(height: 24.h),
                    _buildActionButtons(
                      context,
                      tableNumber: table.number,
                      orders: filteredOrders,
                      subtotal: subtotal,
                      taxTotal: taxTotal,
                      discountTotal: discountTotal,
                      totalDue: totalDue,
                      totalItems: totalItems,
                      receiptId: receiptId,
                      timestamp: timestamp,
                    ),
                  ],
                ),
              ),
              TicketPaymentSelection(
                tableNumber: table.number,
                orders: filteredOrders,
                subtotal: subtotal,
                taxTotal: taxTotal,
                discountTotal: discountTotal,
                totalDue: totalDue,
                totalItems: totalItems,
                receiptId: receiptId,
                timestamp: timestamp,
                onBack: () async {
                  if (!_innerPageController.hasClients) return;
                  await _innerPageController.animateToPage(
                    0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButtons(
    BuildContext context, {
    required String tableNumber,
    required List<domain.Order> orders,
    required double subtotal,
    required double taxTotal,
    required double discountTotal,
    required double totalDue,
    required int totalItems,
    required String receiptId,
    required DateTime timestamp,
  }) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => TicketNetworkPrinterSheet.show(
              context: context,
              tableNumber: tableNumber,
              orders: orders,
              subtotal: subtotal,
              taxTotal: taxTotal,
              discountTotal: discountTotal,
              totalDue: totalDue,
              totalItems: totalItems,
              receiptId: receiptId,
              timestamp: timestamp,
              paymentMethod: 'Espèces',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue0066FF,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              elevation: 0,
            ),
            child: Text(
              'Print',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: ElevatedButton(
            onPressed: () async {
              if (!_innerPageController.hasClients) return;
              await _innerPageController.animateToPage(
                1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green3E9353,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              elevation: 0,
            ),
            child: Text(
              'Pay',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
