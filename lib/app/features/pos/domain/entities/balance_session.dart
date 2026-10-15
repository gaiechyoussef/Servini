import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'cash_register.dart';
import 'transaction.dart';

class BalanceSession extends Equatable {
  final String id;
  final double mainBalance;
  final List<CashRegister> cashRegisters;
  final List<Transaction> transactions;
  final String selectedFilter;
  final DateTimeRange? selectedDateRange;
  final bool isDatePickerOpen;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BalanceSession({
    required this.id,
    required this.mainBalance,
    required this.cashRegisters,
    required this.transactions,
    required this.selectedFilter,
    this.selectedDateRange,
    required this.isDatePickerOpen,
    required this.createdAt,
    required this.updatedAt,
  });

  BalanceSession copyWith({
    String? id,
    double? mainBalance,
    List<CashRegister>? cashRegisters,
    List<Transaction>? transactions,
    String? selectedFilter,
    DateTimeRange? selectedDateRange,
    bool? isDatePickerOpen,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BalanceSession(
      id: id ?? this.id,
      mainBalance: mainBalance ?? this.mainBalance,
      cashRegisters: cashRegisters ?? this.cashRegisters,
      transactions: transactions ?? this.transactions,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      selectedDateRange: selectedDateRange ?? this.selectedDateRange,
      isDatePickerOpen: isDatePickerOpen ?? this.isDatePickerOpen,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        mainBalance,
        cashRegisters,
        transactions,
        selectedFilter,
        selectedDateRange,
        isDatePickerOpen,
        createdAt,
        updatedAt,
      ];
}

enum TransactionType {
  charge,
  bankTransfer,
  withdrawCash,
}

enum TransactionReason {
  initialCashFund,
  cashRecharge,
  clientRefund,
  cashWithdrawal,
}