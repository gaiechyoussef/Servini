import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/widgets/dashed_divider_widget.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class TransactionCardWidget extends StatelessWidget {
  final TransactionEntity transaction;
  final Function(String transactionId)? onTransactionSelected;
  final String Function(TransactionType type, BuildContext context)
      getTransactionTypeLabel;
  final String Function(PaymentMethod method, BuildContext context)
      getPaymentMethodLabel;

  const TransactionCardWidget({
    super.key,
    required this.transaction,
    this.onTransactionSelected,
    required this.getTransactionTypeLabel,
    required this.getPaymentMethodLabel,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return GestureDetector(
          onTap: () {
            if (onTransactionSelected != null) {
              onTransactionSelected!(transaction.transactionId);
            }
          },
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: isDarkMode ? AppColors.black1C1C1C : AppColors.greyF9F9FA,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color:
                    isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Transaction ID
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        transaction.transactionId,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode
                                  ? AppColors.whiteColor
                                  : AppColors.black1C1C1C,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),

                // Type Badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        getTransactionTypeLabel(transaction.type, context),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 10.sp,
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),

                // Date and Time
                Text(
                  '${DateFormat('dd/MM/yyyy').format(transaction.date)} - ${DateFormat('HH:mm').format(transaction.date)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 11.sp,
                        color: isDarkMode
                            ? AppColors.grey848584
                            : AppColors.blue64748B,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(height: 4.h),

                // Server Name
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        transaction.serverName,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 11.sp,
                              color: isDarkMode
                                  ? AppColors.grey848584
                                  : AppColors.blue64748B,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    Text(
                      getPaymentMethodLabel(transaction.paymentMethod, context),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 11.sp,
                            color: isDarkMode
                                ? AppColors.grey848584
                                : AppColors.blue64748B,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),

                // Dashed Divider
                const DashedDividerWidget(),
                SizedBox(height: 12.h),

                // Total Amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      Localized.of(context).total_amount(
                          transaction.totalAmount.toStringAsFixed(0)),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode
                                ? AppColors.whiteColor
                                : AppColors.black1C1C1C,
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
