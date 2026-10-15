import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_bloc.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_event.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_state.dart';
import 'package:srp/app/features/transaction/presentation/widgets/mobile/mobile_transaction_item_list_tile.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class MobileTransactionDetailsBottomSheet extends StatelessWidget {
  final TransactionEntity transaction;

  const MobileTransactionDetailsBottomSheet({
    super.key,
    required this.transaction,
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
    return BlocProvider(
      create: (context) => TransactionDetailsBloc()
        ..add(LoadTransactionDetailsEvent(transaction.id)),
      child: BlocBuilder<MainAppBloc, MainAppState>(
        builder: (context, appState) {
          final isDarkMode = appState.isDarkMode;
          return BlocBuilder<TransactionDetailsBloc, TransactionDetailsState>(
            builder: (context, state) {
              if (state is TransactionDetailsLoading) {
                return Container(
                  height: MediaQuery.of(context).size.height * 0.9,
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.blackColor
                        : AppColors.greyFBFBFB,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28.r),
                    ),
                  ),
                  child: const Center(child: CircularProgressIndicator()),
                );
              }

              if (state is TransactionDetailsLoaded) {
                final summary = state.summary;
                return Container(
                  height: MediaQuery.of(context).size.height * 0.9,
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.blackColor
                        : AppColors.greyFBFBFB,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28.r),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        // Handle bar
                        Container(
                          margin: EdgeInsets.only(top: 8.h),
                          width: 40.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: AppColors.grey848584,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                        // Header
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 16.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Transaction details',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: isDarkMode
                                          ? AppColors.whiteColor
                                          : AppColors.black1C1C1C,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: Icon(
                                  Icons.close,
                                  color: isDarkMode
                                      ? AppColors.whiteColor
                                      : AppColors.black1C1C1C,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Content
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Transaction Info
                                _buildInfoRow(
                                  context,
                                  'Transaction ID',
                                  transaction.transactionId,
                                  isDarkMode,
                                ),
                                SizedBox(height: 12.h),
                                _buildInfoRow(
                                  context,
                                  'Date & Time',
                                  '${DateFormat('dd/MM/yyyy').format(transaction.date)} - ${DateFormat('hh:mm a').format(transaction.date)}',
                                  isDarkMode,
                                ),
                                SizedBox(height: 12.h),
                                _buildInfoRow(
                                  context,
                                  'Server / Cashier',
                                  transaction.serverName,
                                  isDarkMode,
                                ),
                                SizedBox(height: 12.h),
                                _buildInfoRow(
                                  context,
                                  'Table / Type',
                                  transaction.tableName != null
                                      ? transaction.tableName!
                                      : _getTransactionTypeLabel(
                                          transaction.type,
                                          context,
                                        ),
                                  isDarkMode,
                                ),
                                SizedBox(height: 12.h),
                                if (transaction.customerName != null)
                                  _buildInfoRow(
                                    context,
                                    'Client',
                                    transaction.customerName!,
                                    isDarkMode,
                                  ),
                                if (transaction.customerName != null)
                                  SizedBox(height: 12.h),
                                SizedBox(height: 24.h),
                                // Items List
                                Text(
                                  'List of ordered items',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: isDarkMode
                                            ? AppColors.whiteColor
                                            : AppColors.black1C1C1C,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                SizedBox(height: 16.h),
                                ...state.transaction.items.map(
                                  (item) => Padding(
                                    padding: EdgeInsets.only(bottom: 12.h),
                                    child: MobileTransactionItemListTile(
                                      item: item,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 24.h),
                                // Payment Method
                                Container(
                                  padding: EdgeInsets.all(16.w),
                                  decoration: BoxDecoration(
                                    color: isDarkMode
                                        ? AppColors.black1C1C1C
                                        : AppColors.whiteColor,
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: isDarkMode
                                          ? AppColors.grey595959
                                          : AppColors.blackE3E3E3,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Payment Method',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: isDarkMode
                                                  ? AppColors.whiteColor
                                                  : AppColors.black1C1C1C,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildInfoRow(
                                        context,
                                        'Mode',
                                        _getPaymentMethodLabel(
                                          transaction.paymentMethod,
                                          context,
                                        ),
                                        isDarkMode,
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildInfoRow(
                                        context,
                                        'Amount (TND)',
                                        transaction.totalAmount
                                            .toStringAsFixed(3),
                                        isDarkMode,
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildInfoRow(
                                        context,
                                        'Status',
                                        transaction.paymentStatus.name
                                            .toUpperCase(),
                                        isDarkMode,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                // Cost Summary
                                Container(
                                  padding: EdgeInsets.all(16.w),
                                  decoration: BoxDecoration(
                                    color: isDarkMode
                                        ? AppColors.black1C1C1C
                                        : AppColors.whiteColor,
                                    borderRadius: BorderRadius.circular(12.r),
                                    border: Border.all(
                                      color: isDarkMode
                                          ? AppColors.grey595959
                                          : AppColors.blackE3E3E3,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Cost Summary',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: isDarkMode
                                                  ? AppColors.whiteColor
                                                  : AppColors.black1C1C1C,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildSummaryRow(
                                        context,
                                        'Basic price',
                                        summary.basicPrice.toStringAsFixed(3),
                                        isDarkMode,
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildSummaryRow(
                                        context,
                                        'Discount',
                                        '-${summary.discount.toStringAsFixed(3)}',
                                        isDarkMode,
                                        isDiscount: true,
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildSummaryRow(
                                        context,
                                        'VAT',
                                        summary.vat.toStringAsFixed(3),
                                        isDarkMode,
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildSummaryRow(
                                        context,
                                        'Total Excluded VAT (HT)',
                                        summary.totalExcludedVat
                                            .toStringAsFixed(3),
                                        isDarkMode,
                                        isBold: true,
                                      ),
                                      SizedBox(height: 12.h),
                                      _buildSummaryRow(
                                        context,
                                        'Total Included VAT (TTC)',
                                        summary.totalIncludedVat
                                            .toStringAsFixed(3),
                                        isDarkMode,
                                        isBold: true,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 24.h),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    bool isDarkMode,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDarkMode
                    ? AppColors.grey848584
                    : AppColors.blue64748B,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDarkMode
                    ? AppColors.whiteColor
                    : AppColors.black1C1C1C,
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value,
    bool isDarkMode, {
    bool isDiscount = false,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDarkMode
                    ? AppColors.grey848584
                    : AppColors.blue64748B,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDiscount
                    ? AppColors.redB42B30
                    : (isDarkMode
                        ? AppColors.whiteColor
                        : AppColors.black1C1C1C),
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              ),
        ),
      ],
    );
  }
}

