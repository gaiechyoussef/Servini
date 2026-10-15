import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';
import 'package:intl/intl.dart';

class MobileTransactionCardWidget extends StatelessWidget {
  final TransactionEntity transaction;
  final VoidCallback onTap;

  const MobileTransactionCardWidget({
    super.key,
    required this.transaction,
    required this.onTap,
  });

  String _getTransactionTypeLabel(TransactionType type, BuildContext context) {
    switch (type) {
      case TransactionType.dineIn:
        return Localized.of(context).dine_in;
      case TransactionType.takeAway:
        return Localized.of(context).take_away;
      case TransactionType.delivery:
        return Localized.of(context).delivery;
      case TransactionType.quickOrder:
        return Localized.of(context).quick_order;
      case TransactionType.cancellation:
        return Localized.of(context).cancellation;
    }
  }

  Color _getTransactionTypeColor(TransactionType type) {
    switch (type) {
      case TransactionType.dineIn:
        return AppColors.redB42B30;
      case TransactionType.takeAway:
        return AppColors.orangeFF9A00;
      case TransactionType.delivery:
        return AppColors.green0BC2AA;
      case TransactionType.quickOrder:
        return AppColors.redB42B30;
      case TransactionType.cancellation:
        return AppColors.grey848584;
    }
  }

  String _getPaymentMethodLabel(PaymentMethod method, BuildContext context) {
    switch (method) {
      case PaymentMethod.cash:
        return Localized.of(context).cash;
      case PaymentMethod.card:
        return Localized.of(context).card;
      case PaymentMethod.online:
        return Localized.of(context).online;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: isDarkMode ? AppColors.black1C1C1C : AppColors.greyF9F9FA,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: isDarkMode
                    ? AppColors.grey595959
                    : AppColors.blackE3E3E3,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        transaction.transactionId,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                              color: isDarkMode
                                  ? AppColors.whiteColor
                                  : AppColors.black1C1C1C,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        _getTransactionTypeLabel(transaction.type, context),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: _getTransactionTypeColor(transaction.type),
                              fontWeight: FontWeight.w600,
                              fontSize: 10.sp,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Date and Time
                Text(
                  '${DateFormat('dd/MM/yyyy').format(transaction.date)} - ${DateFormat('hh:mm a').format(transaction.date)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDarkMode
                            ? AppColors.grey848584
                            : AppColors.blue64748B,
                      ),
                ),
                SizedBox(height: 8.h),
                // Customer and Payment
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        transaction.customerName ?? transaction.serverName,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: isDarkMode
                                  ? AppColors.whiteColor
                                  : AppColors.black1C1C1C,
                            ),
                      ),
                    ),
                    Text(
                      _getPaymentMethodLabel(
                        transaction.paymentMethod,
                        context,
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isDarkMode
                                ? AppColors.grey848584
                                : AppColors.blue64748B,
                          ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Divider
                Divider(
                  color: isDarkMode
                      ? AppColors.grey595959
                      : AppColors.blackE3E3E3,
                  height: 1,
                ),
                SizedBox(height: 12.h),
                // Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isDarkMode
                                ? AppColors.grey848584
                                : AppColors.blue64748B,
                          ),
                    ),
                    Text(
                      '${transaction.totalAmount.toStringAsFixed(0)} DT',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: isDarkMode
                                ? AppColors.whiteColor
                                : AppColors.black1C1C1C,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

