import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_event.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/pos_reciept_preview.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/payment_content.dart';

class POSPaymentView extends StatelessWidget {
  final String? selectedTableForPayment;
  final Map<String, OrderItem> currentOrderItems;
  final List<OrderItem> tableOrders;
  final String selectedMode;
  final List<OrderItem> refundItems;
  final String refundReason;
  final Function(String) onOrderTypeSelected;

  const POSPaymentView({
    super.key,
    this.selectedTableForPayment,
    required this.currentOrderItems,
    required this.tableOrders,
    required this.selectedMode,
    required this.refundItems,
    required this.refundReason,
    required this.onOrderTypeSelected,
  });
  @override
  Widget build(BuildContext context) {
    final isQuickOrder = selectedTableForPayment == 'QUICK-ORDER';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        POSReceiptPreview(
          orderItems: isQuickOrder
              ? currentOrderItems
              : Map.fromEntries(tableOrders
                  .asMap()
                  .entries
                  .map((e) => MapEntry('item_${e.key}', e.value))),
          discountAmount: 0.0,
          tipAmount: 0.0,
          taxAmount: 0.0,
          tableNumber: isQuickOrder ? null : selectedTableForPayment,
          operatorName: 'Bacem',
          showSplitCheckboxes: false,
          selectedPersons: {},
          isQuickOrder: isQuickOrder,
          onPersonSelectionChanged: (String personName, bool isSelected) {
            final updatedPersons = <String, bool>{};
            updatedPersons[personName] = isSelected;
            context
                .read<PaymentBloc>()
                .add(UpdatePersonSelection(updatedPersons));
          },
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: PaymentContent(
            isRefundMode: selectedMode == 'refund',
            isQuickOrderMode: isQuickOrder,
            onOrderTypeSelected: onOrderTypeSelected,
            tableNumber: selectedTableForPayment,
            orderItems: isQuickOrder
                ? currentOrderItems
                : Map.fromEntries(tableOrders
                    .asMap()
                    .entries
                    .map((e) => MapEntry('item_${e.key}', e.value))),
          ),
        ),
      ],
    );
  }
}
