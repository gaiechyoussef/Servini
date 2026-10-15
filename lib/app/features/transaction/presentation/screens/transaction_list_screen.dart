import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_bloc.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_event.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_state.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_action_button_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_card_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_date_picker_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_type_filter_chip_widget.dart';
import 'package:srp/app/features/transaction/presentation/widgets/zone_filter_button_widget.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class TransactionListScreen extends StatefulWidget {
  final Function(String transactionId)? onTransactionSelected;

  const TransactionListScreen({
    super.key,
    this.onTransactionSelected,
  });

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  final TextEditingController _searchController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  String? _selectedTicketZone; // Store key like 'all', 'zone_1', etc.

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
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return Scaffold(
          backgroundColor: isDarkMode ? AppColors.blackColor : AppColors.greyFBFBFB,
          body: BlocBuilder<TransactionListBloc, TransactionListState>(
        builder: (context, state) {
          if (state is TransactionListLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TransactionListError) {
            return Center(
              child: Text(Localized.of(context).error_message(state.message)),
            );
          }

          if (state is TransactionListLoaded) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filters Row
                  Row(
                    children: [
                      Text(
                        Localized.of(context).transaction_list_title,
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                        ),
                      ),
                      SizedBox(width: 24.w),
                      // Date Range Pickers
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: TransactionDatePickerWidget(
                                label: Localized.of(context).from_date,
                                date: _startDate,
                                onDateSelected: (date) {
                                  setState(() {
                                    _startDate = date;
                                  });
                                  context.read<TransactionListBloc>().add(
                                        FilterByDateRangeEvent(
                                          startDate: date,
                                          endDate: _endDate,
                                        ),
                                      );
                                },
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: TransactionDatePickerWidget(
                                label: Localized.of(context).to_date,
                                date: _endDate,
                                onDateSelected: (date) {
                                  setState(() {
                                    _endDate = date;
                                  });
                                  context.read<TransactionListBloc>().add(
                                        FilterByDateRangeEvent(
                                          startDate: _startDate,
                                          endDate: date,
                                        ),
                                      );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12.w),

                      // Search Bar
                      Expanded(
                        flex: 2,
                        child: Container(
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                            ),
                          ),
                          child: TextField(
                            controller: _searchController,
                            style: TextStyle(
                              color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                            ),
                            decoration: InputDecoration(
                              hintText: Localized.of(context).search_here,
                              hintStyle: TextStyle(
                                color: isDarkMode ? AppColors.grey848584 : AppColors.blue64748B,
                              ),
                              prefixIcon: Icon(
                                Icons.search,
                                size: 20.w,
                                color: isDarkMode ? AppColors.grey848584 : AppColors.blue64748B,
                              ),
                              border: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 12.w),
                            ),
                            onChanged: (value) {
                              context.read<TransactionListBloc>().add(
                                    SearchTransactionsEvent(value),
                                  );
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),

                      // Filter Button
                      Container(
                        height: 40.h,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        decoration: BoxDecoration(
                          color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: isDarkMode ? AppColors.grey595959 : AppColors.blackE3E3E3,
                          ),
                        ),
                        child: Center(
                          child: Row(
                            children: [
                              Text(
                                Localized.of(context).filter_by,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: isDarkMode ? AppColors.whiteColor : AppColors.black1C1C1C,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Transaction Type Filters
                  Wrap(
                    spacing: 12.w,
                    runSpacing: 12.h,
                    children: [
                      TransactionTypeFilterChipWidget(
                        label: Localized.of(context).all,
                        count: state.transactions.length,
                        isSelected: state.selectedType == null,
                        color: AppColors.blue0066FF,
                        onTap: () {
                          context.read<TransactionListBloc>().add(
                                const FilterByTypeEvent(type: null),
                              );
                        },
                      ),
                      TransactionTypeFilterChipWidget(
                        label: Localized.of(context).dine_in,
                        count: state.transactions
                            .where((t) => t.type == TransactionType.dineIn)
                            .length,
                        isSelected:
                            state.selectedType == TransactionType.dineIn,
                        color: AppColors.redE14D5A,
                        onTap: () {
                          context.read<TransactionListBloc>().add(
                                const FilterByTypeEvent(
                                    type: TransactionType.dineIn),
                              );
                        },
                      ),
                      TransactionTypeFilterChipWidget(
                        label: Localized.of(context).take_away,
                        count: state.transactions
                            .where((t) => t.type == TransactionType.takeAway)
                            .length,
                        isSelected:
                            state.selectedType == TransactionType.takeAway,
                        color: AppColors.orangeFF9A00,
                        onTap: () {
                          context.read<TransactionListBloc>().add(
                                const FilterByTypeEvent(
                                    type: TransactionType.takeAway),
                              );
                        },
                      ),
                      TransactionTypeFilterChipWidget(
                        label: Localized.of(context).delivery,
                        count: state.transactions
                            .where((t) => t.type == TransactionType.delivery)
                            .length,
                        isSelected:
                            state.selectedType == TransactionType.delivery,
                        color: AppColors.green0BC2AA,
                        onTap: () {
                          context.read<TransactionListBloc>().add(
                                const FilterByTypeEvent(
                                    type: TransactionType.delivery),
                              );
                        },
                      ),
                      TransactionTypeFilterChipWidget(
                        label: Localized.of(context).quick_order,
                        count: state.transactions
                            .where((t) => t.type == TransactionType.quickOrder)
                            .length,
                        isSelected:
                            state.selectedType == TransactionType.quickOrder,
                        color: AppColors.orangeFF6B3F,
                        onTap: () {
                          context.read<TransactionListBloc>().add(
                                const FilterByTypeEvent(
                                    type: TransactionType.quickOrder),
                              );
                        },
                      ),
                      // Zone/Ticket Filter Buttons
                      ZoneFilterButtonWidget(
                        label: Localized.of(context).all,
                        isSelected: (_selectedTicketZone ?? 'all') == 'all',
                        onTap: () {
                          setState(() {
                            _selectedTicketZone = 'all';
                          });
                          context.read<TransactionListBloc>().add(
                                const FilterByTicketEvent(ticketZone: 'All'),
                              );
                        },
                      ),
                      ZoneFilterButtonWidget(
                        label: Localized.of(context).zone_1,
                        isSelected: _selectedTicketZone == 'zone_1',
                        onTap: () {
                          setState(() {
                            _selectedTicketZone = 'zone_1';
                          });
                          context.read<TransactionListBloc>().add(
                                const FilterByTicketEvent(ticketZone: 'Zone 1'),
                              );
                        },
                      ),
                      ZoneFilterButtonWidget(
                        label: Localized.of(context).zone_2,
                        isSelected: _selectedTicketZone == 'zone_2',
                        onTap: () {
                          setState(() {
                            _selectedTicketZone = 'zone_2';
                          });
                          context.read<TransactionListBloc>().add(
                                const FilterByTicketEvent(ticketZone: 'Zone 2'),
                              );
                        },
                      ),
                      ZoneFilterButtonWidget(
                        label: Localized.of(context).retour,
                        isSelected: _selectedTicketZone == 'retour',
                        onTap: () {
                          setState(() {
                            _selectedTicketZone = 'retour';
                          });
                          context.read<TransactionListBloc>().add(
                                const FilterByTicketEvent(ticketZone: 'Retour'),
                              );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),

                  // Transaction Cards Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      crossAxisSpacing: 6.w,
                      mainAxisSpacing: 6.h,
                      childAspectRatio: 1.5,
                    ),
                    itemCount: state.filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = state.filteredTransactions[index];
                      return TransactionCardWidget(
                        transaction: transaction,
                        onTransactionSelected: widget.onTransactionSelected,
                        getTransactionTypeLabel: _getTransactionTypeLabel,
                        getPaymentMethodLabel: _getPaymentMethodLabel,
                      );
                    },
                  ),
                  SizedBox(height: 24.h),

                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TransactionActionButtonWidget(
                        icon: Icons.print,
                        label: Localized.of(context).print,
                        color: AppColors.black1C1C1C,
                        onTap: () {},
                      ),
                      SizedBox(width: 16.w),
                      TransactionActionButtonWidget(
                        icon: Icons.description,
                        label: Localized.of(context).generate_invoice,
                        color: AppColors.blue0066FF,
                        onTap: () {},
                      ),
                      SizedBox(width: 16.w),
                      TransactionActionButtonWidget(
                        icon: Icons.close,
                        label: Localized.of(context).cancel_ticket,
                        color: AppColors.redE14D5A,
                        onTap: () {},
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
    );
  }
}
