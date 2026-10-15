import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/balance_session.dart';
import 'package:srp/app/features/pos/domain/entities/cash_register.dart';
import 'package:srp/app/features/pos/domain/entities/transaction.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_state.dart';

class BalanceBloc extends Bloc<BalanceEvent, BalanceState> {
  BalanceBloc() : super(BalanceInitial()) {
    on<InitializeBalanceSession>(_onInitializeBalanceSession);
    on<AddTransaction>(_onAddTransaction);
    on<UpdateMainBalance>(_onUpdateMainBalance);
    on<UpdateFilter>(_onUpdateFilter);
    on<ToggleDatePicker>(_onToggleDatePicker);
    on<UpdateDateRange>(_onUpdateDateRange);
    on<ProcessCharge>(_onProcessCharge);
    on<ProcessBankTransfer>(_onProcessBankTransfer);
    on<ProcessWithdraw>(_onProcessWithdraw);
    on<ResetBalanceSession>(_onResetBalanceSession);
  }

  void _onInitializeBalanceSession(
    InitializeBalanceSession event,
    Emitter<BalanceState> emit,
  ) {
    print('DEBUG: BalanceBloc - Initializing balance session');

    try {
      final cashRegisters = [
        const CashRegister(
          id: '1',
          name: 'Caisse 1',
          currentBalance: 1300.0,
          lastRecharge: '2024-10-22 14:30',
          lastTransfer: '2024-10-21 18:45',
        ),
        const CashRegister(
          id: '2',
          name: 'Caisse 2',
          currentBalance: 850.0,
          lastRecharge: '2024-10-22 09:15',
          lastTransfer: '2024-10-20 16:20',
        ),
        const CashRegister(
          id: '3',
          name: 'Caisse 3',
          currentBalance: 2100.0,
          lastRecharge: '2024-10-22 11:00',
          lastTransfer: '2024-10-21 20:30',
        ),
      ];

      final transactions = [
        const Transaction(
          type: 'Charge',
          amount: 100.0,
          reason: 'Initial cash fund',
          user: 'Maha',
          date: '2025-10-07 13:10',
          isPositive: true,
        ),
        const Transaction(
          type: 'Bank transfer',
          amount: 50.0,
          reason: 'Client refund',
          user: 'Racem',
          date: '2025-10-07 13:10',
          isPositive: false,
        ),
        const Transaction(
          type: 'Withdraw cash',
          amount: 200.0,
          reason: 'Cash recharge',
          user: 'Ali',
          date: '2025-10-07 18:30',
          isPositive: true,
        ),
      ];

      final session = BalanceSession(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        mainBalance: 1300.0,
        cashRegisters: cashRegisters,
        transactions: transactions,
        selectedFilter: 'All',
        isDatePickerOpen: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      emit(BalanceSessionActive(session: session));
    } catch (e) {
      emit(BalanceError(error: e.toString()));
    }
  }

  void _onAddTransaction(
    AddTransaction event,
    Emitter<BalanceState> emit,
  ) {
    if (state is! BalanceSessionActive && state is! BalanceProcessing) return;

    final currentSession = (state is BalanceSessionActive
        ? (state as BalanceSessionActive).session
        : (state as BalanceProcessing).session);

    try {
      final newTransaction = Transaction(
        type: event.type,
        amount: event.amount,
        reason: event.reason,
        user: event.user,
        date: DateTime.now().toString().substring(0, 19),
        isPositive: event.isPositive,
      );

      final updatedTransactions = [
        newTransaction,
        ...currentSession.transactions
      ];

      final updatedSession = currentSession.copyWith(
        transactions: updatedTransactions,
        updatedAt: DateTime.now(),
      );

      if (state is BalanceProcessing) {
        emit(BalanceProcessing(session: updatedSession));
      } else {
        emit(BalanceSessionActive(session: updatedSession));
      }
    } catch (e) {
      emit(BalanceTransactionFailed(
        session: currentSession,
        error: e.toString(),
      ));
    }
  }

  void _onUpdateMainBalance(
    UpdateMainBalance event,
    Emitter<BalanceState> emit,
  ) {
    if (state is! BalanceSessionActive && state is! BalanceProcessing) return;

    final currentSession = (state is BalanceSessionActive
        ? (state as BalanceSessionActive).session
        : (state as BalanceProcessing).session);

    try {
      final newBalance = event.isPositive
          ? currentSession.mainBalance + event.amount
          : currentSession.mainBalance - event.amount;

      final updatedSession = currentSession.copyWith(
        mainBalance: newBalance,
        updatedAt: DateTime.now(),
      );

      if (state is BalanceProcessing) {
        emit(BalanceProcessing(session: updatedSession));
      } else {
        emit(BalanceSessionActive(session: updatedSession));
      }
    } catch (e) {
      emit(BalanceTransactionFailed(
        session: currentSession,
        error: e.toString(),
      ));
    }
  }

  void _onUpdateFilter(
    UpdateFilter event,
    Emitter<BalanceState> emit,
  ) {
    if (state is! BalanceSessionActive) return;

    final currentSession = (state as BalanceSessionActive).session;

    final updatedSession = currentSession.copyWith(
      selectedFilter: event.filter,
      updatedAt: DateTime.now(),
    );

    emit(BalanceSessionActive(session: updatedSession));
  }

  void _onToggleDatePicker(
    ToggleDatePicker event,
    Emitter<BalanceState> emit,
  ) {
    if (state is! BalanceSessionActive) return;

    final currentSession = (state as BalanceSessionActive).session;

    final updatedSession = currentSession.copyWith(
      isDatePickerOpen: !currentSession.isDatePickerOpen,
      updatedAt: DateTime.now(),
    );

    emit(BalanceSessionActive(session: updatedSession));
  }

  void _onUpdateDateRange(
    UpdateDateRange event,
    Emitter<BalanceState> emit,
  ) {
    if (state is! BalanceSessionActive) return;

    final currentSession = (state as BalanceSessionActive).session;

    final updatedSession = currentSession.copyWith(
      selectedDateRange: event.dateRange,
      updatedAt: DateTime.now(),
    );

    emit(BalanceSessionActive(session: updatedSession));
  }

  void _onProcessCharge(
    ProcessCharge event,
    Emitter<BalanceState> emit,
  ) async {
    if (state is! BalanceSessionActive) return;

    final currentSession = (state as BalanceSessionActive).session;

    try {
      emit(BalanceProcessing(session: currentSession));

      await Future.delayed(const Duration(seconds: 2));

      final newTransaction = Transaction(
        type: 'Charge',
        amount: event.amount,
        reason: event.reason,
        user: 'Current User',
        date: DateTime.now().toString().substring(0, 19),
        isPositive: true,
      );

      final updatedTransactions = [
        newTransaction,
        ...currentSession.transactions
      ];

      final newBalance = currentSession.mainBalance + event.amount;

      final updatedSession = currentSession.copyWith(
        transactions: updatedTransactions,
        mainBalance: newBalance,
        updatedAt: DateTime.now(),
      );

      emit(BalanceTransactionCompleted(
        session: updatedSession,
        message: 'Caisse rechargée avec succès !',
      ));
    } catch (e) {
      emit(BalanceTransactionFailed(
        session: currentSession,
        error: e.toString(),
      ));
    }
  }

  void _onProcessBankTransfer(
    ProcessBankTransfer event,
    Emitter<BalanceState> emit,
  ) async {
    if (state is! BalanceSessionActive) return;

    final currentSession = (state as BalanceSessionActive).session;

    try {
      emit(BalanceProcessing(session: currentSession));

      await Future.delayed(const Duration(seconds: 2));

      final newTransaction = Transaction(
        type: 'Bank transfer',
        amount: event.amount,
        reason: 'Bank transfer',
        user: 'Current User',
        date: DateTime.now().toString().substring(0, 19),
        isPositive: false,
      );

      final updatedTransactions = [
        newTransaction,
        ...currentSession.transactions
      ];

      final newBalance = currentSession.mainBalance - event.amount;

      final updatedSession = currentSession.copyWith(
        transactions: updatedTransactions,
        mainBalance: newBalance,
        updatedAt: DateTime.now(),
      );

      emit(BalanceTransactionCompleted(
        session: updatedSession,
        message: 'Transfert vers la banque effectué !',
      ));
    } catch (e) {
      emit(BalanceTransactionFailed(
        session: currentSession,
        error: e.toString(),
      ));
    }
  }

  void _onProcessWithdraw(
    ProcessWithdraw event,
    Emitter<BalanceState> emit,
  ) async {
    if (state is! BalanceSessionActive) return;

    final currentSession = (state as BalanceSessionActive).session;

    try {
      emit(BalanceProcessing(session: currentSession));

      await Future.delayed(const Duration(seconds: 2));

      final newTransaction = Transaction(
        type: 'Withdraw cash',
        amount: event.amount,
        reason: 'Cash withdrawal',
        user: 'Current User',
        date: DateTime.now().toString().substring(0, 19),
        isPositive: true,
      );

      final updatedTransactions = [
        newTransaction,
        ...currentSession.transactions
      ];

      final newBalance = currentSession.mainBalance + event.amount;

      final updatedSession = currentSession.copyWith(
        transactions: updatedTransactions,
        mainBalance: newBalance,
        updatedAt: DateTime.now(),
      );

      emit(BalanceTransactionCompleted(
        session: updatedSession,
        message: 'Retrait effectué avec succès !',
      ));
    } catch (e) {
      emit(BalanceTransactionFailed(
        session: currentSession,
        error: e.toString(),
      ));
    }
  }

  void _onResetBalanceSession(
    ResetBalanceSession event,
    Emitter<BalanceState> emit,
  ) {
    emit(BalanceInitial());
  }
}
