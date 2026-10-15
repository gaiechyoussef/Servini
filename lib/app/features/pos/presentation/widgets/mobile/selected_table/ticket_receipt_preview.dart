import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/app/features/pos/presentation/helpers/ticket_calculations_helper.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/dashed_separator.dart';

class TicketReceiptPreview extends StatelessWidget {
  final String tableNumber;
  final List<domain.Order> orders;
  final double subtotal;
  final double taxTotal;
  final double discountTotal;
  final double totalDue;
  final int totalItems;
  final String receiptId;
  final DateTime timestamp;

  const TicketReceiptPreview({
    super.key,
    required this.tableNumber,
    required this.orders,
    required this.subtotal,
    required this.taxTotal,
    required this.discountTotal,
    required this.totalDue,
    required this.totalItems,
    required this.receiptId,
    required this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.whiteColor.withValues(alpha: 0.06),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    receiptId,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                Text(
                  'Table $tableNumber',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.whiteColor.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  'Operator: Mariam A.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.whiteColor.withValues(alpha: 0.7),
                      ),
                ),
                const Spacer(),
                Text(
                  '${DateFormat('dd/MM/yyyy').format(timestamp)}   ${DateFormat('HH:mm').format(timestamp)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.whiteColor.withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Text(
                  'Total Ticket',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const Spacer(),
                Text(
                  '${TicketCalculationsHelper.formatCurrency(totalDue)} DT',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            SizedBox(height: 14.h),
            DashedSeparator(
              color: AppColors.whiteColor.withValues(alpha: 0.25),
            ),
            SizedBox(height: 16.h),
            for (var i = 0; i < orders.length; i++) ...[
              _OrderSectionWidget(
                order: orders[i],
                index: i,
              ),
              if (i != orders.length - 1) ...[
                SizedBox(height: 16.h),
                Divider(
                  height: 0,
                  thickness: 1,
                  color: AppColors.whiteColor.withValues(alpha: 0.1),
                ),
                SizedBox(height: 16.h),
              ],
            ],
            SizedBox(height: 8.h),
            DashedSeparator(
              color: AppColors.whiteColor.withValues(alpha: 0.25),
            ),
            SizedBox(height: 18.h),
            _PaymentSectionWidget(
              totalItems: totalItems,
              subtotal: subtotal,
              taxTotal: taxTotal,
              discountTotal: discountTotal,
              totalDue: totalDue,
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSectionWidget extends StatelessWidget {
  final domain.Order order;
  final int index;

  const _OrderSectionWidget({
    required this.order,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final guestName = TicketCalculationsHelper.deriveCustomerName(
      order.id,
      fallbackIndex: index,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.orangeC02C00,
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Row(
            children: [
              Icon(Icons.check_box, size: 18.sp, color: AppColors.whiteColor),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  '$guestName (${order.items.length} item${order.items.length > 1 ? 's' : ''})',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Text(
                '${TicketCalculationsHelper.formatCurrency(order.total)} DT',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        for (int i = 0; i < order.items.length; i++) ...[
          _ItemRowWidget(item: order.items[i]),
          if (i != order.items.length - 1) ...[
            SizedBox(height: 10.h),
            Divider(
              height: 0,
              thickness: 1,
              color: AppColors.whiteColor.withValues(alpha: 0.08),
            ),
            SizedBox(height: 10.h),
          ],
        ],
      ],
    );
  }
}

class _ItemRowWidget extends StatelessWidget {
  final POSItem item;

  const _ItemRowWidget({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${item.quantity} x ${item.name}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            Text(
              '${TicketCalculationsHelper.formatCurrency(item.totalPrice)} DT',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
        if (item.extras.isNotEmpty) ...[
          SizedBox(height: 6.h),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: item.extras
                .map(
                  (extra) => Padding(
                    padding: EdgeInsets.only(bottom: 4.h, left: 12.w),
                    child: Text(
                      '• $extra',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.whiteColor.withValues(alpha: 0.7),
                            fontSize: 11.sp,
                          ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ],
    );
  }
}

class _PaymentSectionWidget extends StatelessWidget {
  final int totalItems;
  final double subtotal;
  final double taxTotal;
  final double discountTotal;
  final double totalDue;

  const _PaymentSectionWidget({
    required this.totalItems,
    required this.subtotal,
    required this.taxTotal,
    required this.discountTotal,
    required this.totalDue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '•',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            SizedBox(width: 6.w),
            Text(
              'Payment',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PaymentLineWidget(
                    'Total items ${totalItems.toString().padLeft(2, '0')}',
                  ),
                  SizedBox(height: 6.h),
                  const _PaymentLineWidget('Discount items 00'),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PaymentLineWidget(
                    'Sub Total ${TicketCalculationsHelper.formatCurrency(subtotal)} DT',
                  ),
                  SizedBox(height: 6.h),
                  _PaymentLineWidget(
                    'Total Tax ${TicketCalculationsHelper.formatCurrency(taxTotal)} DT',
                  ),
                  SizedBox(height: 6.h),
                  _PaymentLineWidget(
                    discountTotal == 0
                        ? 'Discount 0%'
                        : 'Discount ${TicketCalculationsHelper.formatCurrency(discountTotal)} DT',
                  ),
                  SizedBox(height: 6.h),
                  _PaymentLineWidget(
                    'Total Due ${TicketCalculationsHelper.formatCurrency(totalDue)} DT',
                    bold: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PaymentLineWidget extends StatelessWidget {
  final String value;
  final bool bold;

  const _PaymentLineWidget(this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.whiteColor,
            fontSize: bold ? 13.sp : 12.sp,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
    );
  }
}

