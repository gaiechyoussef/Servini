import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_bloc.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_event.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_state.dart';
import 'package:srp/app/features/transaction/presentation/screens/mobile/mobile_transaction_filter_bottom_sheet.dart';
import 'package:srp/app/features/transaction/presentation/screens/mobile/mobile_transaction_details_bottom_sheet.dart';
import 'package:srp/app/features/transaction/presentation/widgets/mobile/mobile_transaction_card_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/mobile/mobile_transaction_bottom_actions.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class MobileTransactionListScreen extends StatefulWidget {
  const MobileTransactionListScreen({super.key});

  @override
  State<MobileTransactionListScreen> createState() =>
      _MobileTransactionListScreenState();
}

class _MobileTransactionListScreenState
    extends State<MobileTransactionListScreen> {
  final TextEditingController _searchController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  TransactionType? _selectedType;
  String? _selectedZone;

  @override
  void initState() {
    super.initState();
    context.read<TransactionListBloc>().add(const LoadTransactionsEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => MobileTransactionFilterBottomSheet(
        startDate: _startDate,
        endDate: _endDate,
        selectedType: _selectedType,
        selectedZone: _selectedZone,
        onApply: (startDate, endDate, type, zone) {
          setState(() {
            _startDate = startDate;
            _endDate = endDate;
            _selectedType = type;
            _selectedZone = zone;
          });
          // Apply filters to bloc
          context.read<TransactionListBloc>().add(
                FilterTransactionsEvent(
                  startDate: startDate,
                  endDate: endDate,
                  type: type,
                  zone: zone,
                ),
              );
        },
      ),
    );
  }

  void _showTransactionDetails(TransactionEntity transaction) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => MobileTransactionDetailsBottomSheet(
        transaction: transaction,
      ),
    );
  }

  List<TransactionEntity> _filterTransactions(
    List<TransactionEntity> transactions,
  ) {
    var filtered = transactions;

    if (_selectedType != null) {
      filtered = filtered.where((t) => t.type == _selectedType).toList();
    }

    if (_selectedZone != null && _selectedZone != 'all') {
      // Filter by zone if needed
    }

    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((t) {
        return t.transactionId.toLowerCase().contains(query) ||
            (t.customerName?.toLowerCase().contains(query) ?? false) ||
            t.serverName.toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return Scaffold(
          backgroundColor:
              isDarkMode ? AppColors.blackColor : AppColors.greyFBFBFB,
          body: BlocBuilder<TransactionListBloc, TransactionListState>(
            builder: (context, state) {
              if (state is TransactionListLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TransactionListError) {
                return Center(
                  child: Text(
                    Localized.of(context).error_message(state.message),
                  ),
                );
              }

              if (state is TransactionListLoaded) {
                final filteredTransactions =
                    _filterTransactions(state.transactions);

                return Column(
                  children: [
                    // Search and Filter Bar
                    _buildSearchAndFilterBar(context, isDarkMode),
                    // Transaction List
                    Expanded(
                      child: filteredTransactions.isEmpty
                          ? Center(
                              child: Text(
                                'No transactions found',
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium
                                    ?.copyWith(
                                      color: isDarkMode
                                          ? AppColors.whiteColor
                                          : AppColors.black1C1C1C,
                                    ),
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 8.h,
                              ),
                              itemCount: filteredTransactions.length,
                              itemBuilder: (context, index) {
                                final transaction = filteredTransactions[index];
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 12.h),
                                  child: MobileTransactionCardWidget(
                                    transaction: transaction,
                                    onTap: () =>
                                        _showTransactionDetails(transaction),
                                  ),
                                );
                              },
                            ),
                    ),
                    // Bottom Action Buttons
                    MobileTransactionBottomActions(
                      onPrint: () {
                        // TODO: Implement print
                      },
                      onGenerateInvoice: () {
                        // TODO: Implement generate invoice
                      },
                      onCancelTicket: () {
                        // TODO: Implement cancel ticket
                      },
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        );
      },
    );
  }

  Widget _buildSearchAndFilterBar(BuildContext context, bool isDarkMode) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44.h,
              decoration: BoxDecoration(
                color: isDarkMode ? AppColors.blackColor : AppColors.greyF9FAFB,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color:
                      isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                ),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: Localized.of(context).search_here,
                  hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDarkMode
                            ? AppColors.grey848584
                            : AppColors.blue64748B,
                      ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: isDarkMode
                        ? AppColors.grey848584
                        : AppColors.blue64748B,
                    size: 20.w,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDarkMode
                          ? AppColors.whiteColor
                          : AppColors.black1C1C1C,
                    ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: _showFilterBottomSheet,
            child: Container(
              height: 44.h,
              width: 44.w,
              decoration: BoxDecoration(
                color: isDarkMode ? AppColors.blackColor : AppColors.greyF9FAFB,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color:
                      isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                ),
              ),
              child: Icon(
                Icons.filter_list,
                color: isDarkMode ? AppColors.whiteColor : AppColors.blue64748B,
                size: 20.w,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
