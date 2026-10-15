import 'package:equatable/equatable.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';

abstract class TransactionDetailsState extends Equatable {
  const TransactionDetailsState();

  @override
  List<Object?> get props => [];
}

class TransactionDetailsInitial extends TransactionDetailsState {
  const TransactionDetailsInitial();
}

class TransactionDetailsLoading extends TransactionDetailsState {
  const TransactionDetailsLoading();
}

class TransactionDetailsLoaded extends TransactionDetailsState {
  final TransactionEntity transaction;
  final TransactionSummaryEntity summary;

  const TransactionDetailsLoaded({
    required this.transaction,
    required this.summary,
  });

  @override
  List<Object?> get props => [transaction, summary];
}

class TransactionDetailsError extends TransactionDetailsState {
  final String message;

  const TransactionDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

