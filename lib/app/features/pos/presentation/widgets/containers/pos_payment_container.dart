import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/pos_actions_helper.dart';
import 'package:srp/app/features/pos/presentation/helpers/ticket_calculations_helper.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_network_printer_sheet.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/pos_payment_view.dart';
import 'package:srp/config/colors/app_colors.dart';

class POSPaymentContainer extends StatelessWidget {
  const POSPaymentContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentBloc, PaymentState>(
      listener: (context, state) {
        if (state is PaymentCompleted) {
          // Check if this is a quick order and show print dialog
          final session = state.session;
          if (session.tableNumber == 'QUICK-ORDER' && session.orderType != null) {
            // Show print dialog for quick order
            _showQuickOrderPrintDialog(context, session);
          }
          context.read<POSManagerBloc>().add(const CompletePayment());
        } else if (state is PaymentFailed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Payment failed: ${state.error}'),
              backgroundColor: AppColors.redB42B30,
            ),
          );
        } else if (state is PaymentCancelled) {
          context.read<POSManagerBloc>().add(const ChangeMode('select'));
        }
      },
      builder: (context, paymentState) {
        return BlocBuilder<TableBloc, TableState>(
          builder: (context, tableState) {
            return BlocBuilder<OrderBloc, OrderState>(
              builder: (context, orderState) {
                return BlocBuilder<POSManagerBloc, POSManagerState>(
                  builder: (context, managerState) {
                    if (managerState is! POSManagerActive) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final currentOrderItems = orderState is OrderActive
                        ? orderState.items
                        : <String, OrderItem>{};

                    return POSPaymentView(
                      selectedTableForPayment:
                          managerState.selectedTableForPayment,
                      currentOrderItems: currentOrderItems,
                      tableOrders: POSActionsHelper.getTableOrders(
                          context, managerState.selectedTableForPayment ?? ''),
                      selectedMode: managerState.mode,
                      refundItems: managerState.refundItems,
                      refundReason: managerState.refundReason,
                      onOrderTypeSelected: (orderType) {
                        context
                            .read<POSManagerBloc>()
                            .add(const ChangeMode('select'));
                        context.read<OrderBloc>().add(ClearOrder());
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  void _showQuickOrderPrintDialog(BuildContext context, PaymentSession session) {
    if (session.orderType == null) return;
    
    // Generate ticket number based on order type
    final now = DateTime.now();
    final receiptId = TicketCalculationsHelper.buildQuickOrderTicketNumber(
      session.orderType!,
      now,
    );
    
    // Convert order items to orders for printing
    final orders = session.orderItems.values.map((item) {
      // Convert OrderItem to POSItem
      final posItem = POSItem(
        id: item.id,
        name: item.name,
        price: item.price,
        quantity: item.quantity,
        extras: item.extras,
        notes: item.notes,
      );
      return domain.Order(
        id: item.id,
        tableNumber: 'QUICK-ORDER',
        items: [posItem],
        status: domain.OrderStatus.paid,
        subtotal: item.totalPrice,
        tax: session.taxAmount,
        discount: session.totalDiscount,
        total: session.total,
        createdAt: now,
      );
    }).toList();
    
    // Calculate totals
    final subtotal = session.subtotal;
    final taxTotal = session.taxAmount;
    final discountTotal = session.totalDiscount;
    final totalDue = session.total;
    final totalItems = TicketCalculationsHelper.calculateTotalItems(orders);
    
    // Get payment method string
    String paymentMethod = 'Espèces';
    switch (session.paymentType) {
      case PaymentType.cash:
        paymentMethod = 'Espèces';
        break;
      case PaymentType.tpe:
        paymentMethod = 'TPE';
        break;
      case PaymentType.offre:
        paymentMethod = 'Offre';
        break;
      case PaymentType.debiteur:
        paymentMethod = 'Débiteur';
        break;
      case PaymentType.bonAchat:
        paymentMethod = "Bon d'achat";
        break;
      case PaymentType.pointsFidelite:
        paymentMethod = 'Points fidélité';
        break;
    }
    
    // Show print dialog
    TicketNetworkPrinterSheet.show(
      context: context,
      tableNumber: 'QUICK-ORDER',
      orders: orders,
      subtotal: subtotal,
      taxTotal: taxTotal,
      discountTotal: discountTotal,
      totalDue: totalDue,
      totalItems: totalItems,
      receiptId: receiptId,
      timestamp: now,
      paymentMethod: paymentMethod,
    );
  }
}
