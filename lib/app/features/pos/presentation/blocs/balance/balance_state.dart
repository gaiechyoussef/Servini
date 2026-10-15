import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/balance_session.dart';

abstract class BalanceState extends Equatable {
  const BalanceState();

  @override
  List<Object?> get props => [];
}

class BalanceInitial extends BalanceState {}

class BalanceLoading extends BalanceState {}

class BalanceSessionActive extends BalanceState {
  final BalanceSession session;

  const BalanceSessionActive({required this.session});

  @override
  List<Object?> get props => [session];
}

class BalanceProcessing extends BalanceState {
  final BalanceSession session;

  const BalanceProcessing({required this.session});

  @override
  List<Object?> get props => [session];
}

class BalanceTransactionCompleted extends BalanceState {
  final BalanceSession session;
  final String message;

  const BalanceTransactionCompleted({
    required this.session,
    required this.message,
  });

  @override
  List<Object?> get props => [session, message];
}

class BalanceTransactionFailed extends BalanceState {
  final BalanceSession session;
  final String error;

  const BalanceTransactionFailed({
    required this.session,
    required this.error,
  });

  @override
  List<Object?> get props => [session, error];
}

class BalanceError extends BalanceState {
  final String error;

  const BalanceError({required this.error});

  @override
  List<Object?> get props => [error];
}