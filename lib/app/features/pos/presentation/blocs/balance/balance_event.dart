import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class BalanceEvent extends Equatable {
  const BalanceEvent();

  @override
  List<Object?> get props => [];
}

class InitializeBalanceSession extends BalanceEvent {
  const InitializeBalanceSession();
}

class AddTransaction extends BalanceEvent {
  final String type;
  final double amount;
  final String reason;
  final String user;
  final bool isPositive;

  const AddTransaction({
    required this.type,
    required this.amount,
    required this.reason,
    required this.user,
    required this.isPositive,
  });

  @override
  List<Object?> get props => [type, amount, reason, user, isPositive];
}

class UpdateMainBalance extends BalanceEvent {
  final double amount;
  final bool isPositive;

  const UpdateMainBalance({
    required this.amount,
    required this.isPositive,
  });

  @override
  List<Object?> get props => [amount, isPositive];
}

class UpdateFilter extends BalanceEvent {
  final String filter;

  const UpdateFilter({required this.filter});

  @override
  List<Object?> get props => [filter];
}

class ToggleDatePicker extends BalanceEvent {
  const ToggleDatePicker();
}

class UpdateDateRange extends BalanceEvent {
  final DateTimeRange dateRange;

  const UpdateDateRange({required this.dateRange});

  @override
  List<Object?> get props => [dateRange];
}

class ProcessCharge extends BalanceEvent {
  final double amount;
  final String reason;

  const ProcessCharge({
    required this.amount,
    required this.reason,
  });

  @override
  List<Object?> get props => [amount, reason];
}

class ProcessBankTransfer extends BalanceEvent {
  final double amount;

  const ProcessBankTransfer({required this.amount});

  @override
  List<Object?> get props => [amount];
}

class ProcessWithdraw extends BalanceEvent {
  final double amount;

  const ProcessWithdraw({required this.amount});

  @override
  List<Object?> get props => [amount];
}

class ResetBalanceSession extends BalanceEvent {
  const ResetBalanceSession();
}