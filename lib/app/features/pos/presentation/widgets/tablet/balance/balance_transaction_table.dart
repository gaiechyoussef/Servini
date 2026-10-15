import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/transaction.dart' show Transaction;
import 'package:srp/config/colors/app_colors.dart';

class BalanceTransactionTable extends StatelessWidget {
  final List<Transaction> transactions;
  final String selectedFilter;
  final List<String> filterOptions;
  final bool isDatePickerOpen;
  final Function(String) onFilterChanged;
  final VoidCallback onDatePickerToggle;

  const BalanceTransactionTable({
    super.key,
    required this.transactions,
    required this.selectedFilter,
    required this.filterOptions,
    required this.isDatePickerOpen,
    required this.onFilterChanged,
    required this.onDatePickerToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTableHeader(context),
        Expanded(
          child: _buildTableContent(context),
        ),
      ],
    );
  }

  Widget _buildTableHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: onDatePickerToggle,
            child: Container(
              height: 50.h,
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              decoration: BoxDecoration(
                color: AppColors.black212121,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.greyE3E3E3),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '28 Dec 22 - 10 Jan 23',
                    style:
                        TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    isDatePickerOpen
                        ? Icons.arrow_drop_up
                        : Icons.arrow_drop_down,
                    color: AppColors.whiteColor,
                    size: 16.sp,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Container(
            height: 50.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.black212121,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.greyE3E3E3),
            ),
            child: DropdownButton<String>(
              value: selectedFilter,
              dropdownColor: AppColors.grey4D4D4D,
              style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
              underline: const SizedBox(),
              items: filterOptions.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  onFilterChanged(newValue);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableContent(BuildContext context) {
    final filteredTransactions = selectedFilter == 'All'
        ? transactions
        : transactions.where((t) => t.type == selectedFilter).toList();

    return SingleChildScrollView(
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(AppColors.grey4D4D4D),
        dataRowColor: MaterialStateProperty.all(AppColors.black212121),
        columns: [
          DataColumn(
            columnWidth: FixedColumnWidth(278.w),
            label: Text(
              'Type',
              style: TextStyle(
                  color: AppColors.whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            columnWidth: FixedColumnWidth(225.w),
            label: Text(
              'Amount',
              style: TextStyle(
                  color: AppColors.whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            columnWidth: FixedColumnWidth(248.w),
            label: Text(
              'Reason',
              style: TextStyle(
                  color: AppColors.whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            columnWidth: FixedColumnWidth(248.w),
            label: Text(
              'User',
              style: TextStyle(
                  color: AppColors.whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            columnWidth: FixedColumnWidth(240.w),
            label: Text(
              'Date & Charge',
              style: TextStyle(
                  color: AppColors.whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
        rows: filteredTransactions.map((transaction) {
          return DataRow(
            cells: [
              DataCell(
                Text(
                  transaction.type,
                  style: const TextStyle(color: AppColors.whiteColor),
                ),
              ),
              DataCell(
                Text(
                  '${transaction.isPositive ? '+' : '-'}${transaction.amount.toStringAsFixed(3)}',
                  style: TextStyle(
                    color: transaction.isPositive
                        ? AppColors.green4CAF50
                        : AppColors.redB42B30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              DataCell(
                Text(
                  transaction.reason,
                  style: const TextStyle(color: AppColors.whiteColor),
                ),
              ),
              DataCell(
                Text(
                  transaction.user,
                  style: const TextStyle(color: AppColors.whiteColor),
                ),
              ),
              DataCell(
                Text(
                  transaction.date,
                  style: const TextStyle(color: AppColors.whiteColor),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}