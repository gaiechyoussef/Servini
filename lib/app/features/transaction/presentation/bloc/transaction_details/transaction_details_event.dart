import 'package:equatable/equatable.dart';

abstract class TransactionDetailsEvent extends Equatable {
  const TransactionDetailsEvent();

  @override
  List<Object?> get props => [];
}

class LoadTransactionDetailsEvent extends TransactionDetailsEvent {
  final String transactionId;

  const LoadTransactionDetailsEvent(this.transactionId);

  @override
  List<Object?> get props => [transactionId];
}

class PrintDuplicateEvent extends TransactionDetailsEvent {
  final String transactionId;

  const PrintDuplicateEvent(this.transactionId);

  @override
  List<Object?> get props => [transactionId];
}

class GenerateInvoiceEvent extends TransactionDetailsEvent {
  final String transactionId;

  const GenerateInvoiceEvent(this.transactionId);

  @override
  List<Object?> get props => [transactionId];
}

