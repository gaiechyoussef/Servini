import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/balance_session.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/bank_transfer_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/charge_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/withdraw_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/balance_header.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/balance_main_display.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/balance_action_buttons.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/balance_stats_cards.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/balance/balance_transaction_table.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/utils/toast_utils.dart';

class BalanceScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const BalanceScreen({super.key, this.onBack});

  @override
  State<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends State<BalanceScreen> {
  late BalanceBloc _balanceBloc;

  @override
  void initState() {
    super.initState();
    _balanceBloc = BalanceBloc();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _balanceBloc.add(const InitializeBalanceSession());
    });
  }

  @override
  void dispose() {
    _balanceBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _balanceBloc,
      child: BlocConsumer<BalanceBloc, BalanceState>(
        listener: (context, state) {
          if (state is BalanceTransactionCompleted) {
            ToastUtils.showSuccess(context, state.message);
          } else if (state is BalanceTransactionFailed) {
            ToastUtils.showError(context, state.error);
          }
        },
        builder: (context, state) {
          if (state is BalanceInitial || state is BalanceLoading) {
            return Scaffold(
              backgroundColor: AppColors.black0E0E0E,
              body: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.blue0066FF,
                ),
              ),
            );
          }

          if (state is BalanceError) {
            return Scaffold(
              backgroundColor: AppColors.black0E0E0E,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${state.error}',
                      style: const TextStyle(color: AppColors.whiteColor),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<BalanceBloc>()
                            .add(const InitializeBalanceSession());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          BalanceSession session;
          if (state is BalanceSessionActive) {
            session = state.session;
          } else if (state is BalanceProcessing) {
            session = state.session;
          } else if (state is BalanceTransactionCompleted) {
            session = state.session;
          } else if (state is BalanceTransactionFailed) {
            session = state.session;
          } else {
            return Scaffold(
              backgroundColor: AppColors.black0E0E0E,
              body: const Center(
                child: Text(
                  'Unknown state',
                  style: TextStyle(color: AppColors.whiteColor),
                ),
              ),
            );
          }

          return Scaffold(
            backgroundColor: AppColors.black0E0E0E,
            body: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BalanceHeader(onBack: widget.onBack),
                  SizedBox(height: 24.h),
                  BalanceMainDisplay(mainBalance: session.mainBalance),
                  SizedBox(height: 24.h),
                  BalanceActionButtons(
                    onCharge: () => _openChargeModal(context),
                    onBankTransfer: () => _openBankTransferModal(context),
                    onWithdraw: () => _openWithdrawModal(context),
                  ),
                  SizedBox(height: 24.h),
                  const BalanceStatsCards(),
                  SizedBox(height: 24.h),
                  Expanded(
                    child: BalanceTransactionTable(
                      transactions: session.transactions,
                      selectedFilter: session.selectedFilter,
                      filterOptions: const [
                        'All',
                        'Charge',
                        'Bank transfer',
                        'Withdraw cash'
                      ],
                      isDatePickerOpen: session.isDatePickerOpen,
                      onFilterChanged: (String newFilter) {
                        context
                            .read<BalanceBloc>()
                            .add(UpdateFilter(filter: newFilter));
                      },
                      onDatePickerToggle: () {
                        context
                            .read<BalanceBloc>()
                            .add(const ToggleDatePicker());
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openChargeModal(BuildContext context) {
    final balanceBloc = context.read<BalanceBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: balanceBloc,
        child: ChargeModal(
          onConfirm: (amount, reason) {
            balanceBloc.add(ProcessCharge(
              amount: amount,
              reason: reason,
            ));
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _openBankTransferModal(BuildContext context) {
    final balanceBloc = context.read<BalanceBloc>();
    final currentState = balanceBloc.state;
    if (currentState is! BalanceSessionActive) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: balanceBloc,
        child: BankTransferModal(
          cashRegisters: currentState.session.cashRegisters,
          onConfirm: (registerId, amount) {
            balanceBloc.add(ProcessBankTransfer(amount: amount));
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _openWithdrawModal(BuildContext context) {
    final balanceBloc = context.read<BalanceBloc>();
    final currentState = balanceBloc.state;
    if (currentState is! BalanceSessionActive) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: balanceBloc,
        child: WithdrawModal(
          cashRegisters: currentState.session.cashRegisters,
          onConfirm: (registerId, amount) {
            balanceBloc.add(ProcessWithdraw(amount: amount));
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
