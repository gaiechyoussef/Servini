import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_bloc.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_event.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_state.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_action_button_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_info_row_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_summary_row_widget.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/generated/l10n.dart';

class TransactionDetailsScreen extends StatelessWidget {
  final String transactionId;
  final VoidCallback? onBack;

  const TransactionDetailsScreen({
    super.key,
    required this.transactionId,
    this.onBack,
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

  String _getPaymentStatusLabel(PaymentStatus status, BuildContext context) {
    switch (status) {
      case PaymentStatus.paid:
        return Localized.of(context).paid;
      case PaymentStatus.pending:
        return Localized.of(context).pending;
      case PaymentStatus.cancelled:
        return Localized.of(context).cancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TransactionDetailsBloc()
        ..add(LoadTransactionDetailsEvent(transactionId)),
      child: BlocBuilder<MainAppBloc, MainAppState>(
        builder: (context, appState) {
          final isDarkMode = appState.isDarkMode;
          return Scaffold(
            backgroundColor: isDarkMode ? AppColors.blackColor : AppColors.greyFBFBFB,
            body: BlocBuilder<TransactionDetailsBloc, TransactionDetailsState>(
          builder: (context, state) {
            if (state is TransactionDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TransactionDetailsError) {
              return Center(
                child: Text(Localized.of(context).error_message(state.message)),
              );
            }

            if (state is TransactionDetailsLoaded) {
              final transaction = state.transaction;
              final summary = state.summary;

              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back Button and Title
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (onBack != null) {
                              onBack!();
                            } else {
                              Navigator.pop(context);
                            }
                          },
                          child: Icon(
                            Icons.arrow_back,
                            size: 24.w,
                            color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          Localized.of(context).transaction_details_title,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),

                    // Transaction Summary Card
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TransactionInfoRowWidget(
                            label: Localized.of(context).transaction_id,
                            value: transaction.transactionId,
                          ),
                          SizedBox(height: 12.h),
                          TransactionInfoRowWidget(
                            label: Localized.of(context).date_time,
                            value:
                                '${DateFormat('dd/MM/yyyy').format(transaction.date)} - ${DateFormat('HH:mm').format(transaction.date)}',
                          ),
                          SizedBox(height: 12.h),
                          TransactionInfoRowWidget(
                            label: Localized.of(context).server_cashier,
                            value: transaction.serverName,
                          ),
                          SizedBox(height: 12.h),
                          TransactionInfoRowWidget(
                            label: Localized.of(context).table_type,
                            value: transaction.tableName ??
                                _getTransactionTypeLabel(
                                    transaction.type, context),
                          ),
                          if (transaction.customerName != null) ...[
                            SizedBox(height: 12.h),
                            TransactionInfoRowWidget(
                              label: Localized.of(context).client,
                              value: transaction.customerName!,
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Items Table
                    Text(
                      Localized.of(context).ordered_items_list,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                      ),
                    ),
                    SizedBox(height: 12.h),

                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                        ),
                      ),
                      child: DataTableWidget(
                        tableActions: [
                          Localized.of(context).image,
                          Localized.of(context).item,
                          Localized.of(context).quantity,
                          Localized.of(context).price_tnd,
                          Localized.of(context).vat_percent,
                          Localized.of(context).total_line,
                        ],
                        columnWidths: const {
                          0: FlexColumnWidth(1),
                          1: FlexColumnWidth(2),
                          2: FlexColumnWidth(1),
                          3: FlexColumnWidth(1),
                          4: FlexColumnWidth(1),
                          5: FlexColumnWidth(1),
                        },
                        items: transaction.items.map((item) {
                          return TableRow(
                            children: [
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: item.imageUrl != null
                                      ? Image.network(
                                          item.imageUrl!,
                                          width: 40.w,
                                          height: 40.h,
                                          fit: BoxFit.cover,
                                        )
                                      : Container(
                                          width: 40.w,
                                          height: 40.h,
                                          decoration: BoxDecoration(
                                            color: isDarkMode ? AppColors.grey595959 : AppColors.greyEBEEF1,
                                            borderRadius:
                                                BorderRadius.circular(4.r),
                                          ),
                                          child: Icon(
                                            Icons.image,
                                            size: 20.w,
                                            color: isDarkMode ? AppColors.grey848584 : AppColors.blue64748B,
                                          ),
                                        ),
                                ),
                              ),
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: Text(
                                    item.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                        ),
                                  ),
                                ),
                              ),
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: Text(
                                    item.quantity.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: Text(
                                    item.unitPrice.toStringAsFixed(3),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: Text(
                                    '${item.vatPercentage.toStringAsFixed(0)}%',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              TableCell(
                                verticalAlignment:
                                    TableCellVerticalAlignment.middle,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: Text(
                                    item.totalLine.toStringAsFixed(3),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // Payment and Summary Section
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Payment Method Card
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  Localized.of(context).payment_method,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                TransactionInfoRowWidget(
                                  label: Localized.of(context).mode,
                                  value: _getPaymentMethodLabel(
                                      transaction.paymentMethod, context),
                                ),
                                SizedBox(height: 8.h),
                                TransactionInfoRowWidget(
                                  label: Localized.of(context).amount_tnd,
                                  value: transaction.totalAmount
                                      .toStringAsFixed(3),
                                ),
                                SizedBox(height: 8.h),
                                TransactionInfoRowWidget(
                                  label: Localized.of(context).status,
                                  value: _getPaymentStatusLabel(
                                      transaction.paymentStatus, context),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),

                        // Cost Summary Card
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  Localized.of(context).cost_summary,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                TransactionSummaryRowWidget(
                                  label: Localized.of(context).basic_price,
                                  value: summary.basicPrice.toStringAsFixed(3),
                                ),
                                SizedBox(height: 8.h),
                                TransactionSummaryRowWidget(
                                  label: Localized.of(context).discount,
                                  value:
                                      '-${summary.discount.toStringAsFixed(3)}',
                                  isDiscount: true,
                                ),
                                SizedBox(height: 8.h),
                                TransactionSummaryRowWidget(
                                  label: Localized.of(context).vat,
                                  value: summary.vat.toStringAsFixed(3),
                                ),
                                SizedBox(height: 8.h),
                                Divider(
                                  color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                                ),
                                SizedBox(height: 8.h),
                                TransactionSummaryRowWidget(
                                  label:
                                      Localized.of(context).total_excluded_vat,
                                  value: summary.totalExcludedVat
                                      .toStringAsFixed(3),
                                  isBold: true,
                                ),
                                SizedBox(height: 8.h),
                                TransactionSummaryRowWidget(
                                  label:
                                      Localized.of(context).total_included_vat,
                                  value: summary.totalIncludedVat
                                      .toStringAsFixed(3),
                                  isBold: true,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),

                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TransactionActionButtonWidget(
                          icon: Icons.print,
                          label: Localized.of(context).print_duplicate,
                          color: AppColors.black1C1C1C,
                          onTap: () {
                            context.read<TransactionDetailsBloc>().add(
                                  PrintDuplicateEvent(transactionId),
                                );
                          },
                        ),
                        SizedBox(width: 16.w),
                        TransactionActionButtonWidget(
                          icon: Icons.description,
                          label: Localized.of(context).generate_invoice,
                          color: AppColors.blue0066FF,
                          onTap: () {
                            context.read<TransactionDetailsBloc>().add(
                                  GenerateInvoiceEvent(transactionId),
                                );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
            ),
          );
        },
      ),
    );
  }
}
