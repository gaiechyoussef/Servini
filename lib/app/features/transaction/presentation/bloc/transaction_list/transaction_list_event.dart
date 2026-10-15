import 'package:equatable/equatable.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';

abstract class TransactionListEvent extends Equatable {
  const TransactionListEvent();

  @override
  List<Object?> get props => [];
}

class LoadTransactionsEvent extends TransactionListEvent {
  const LoadTransactionsEvent();
}

class FilterByTypeEvent extends TransactionListEvent {
  final TransactionType? type;

  const FilterByTypeEvent({this.type});

  @override
  List<Object?> get props => [type];
}

class FilterByDateRangeEvent extends TransactionListEvent {
  final DateTime? startDate;
  final DateTime? endDate;

  const FilterByDateRangeEvent({
    this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props => [startDate, endDate];
}

class SearchTransactionsEvent extends TransactionListEvent {
  final String query;

  const SearchTransactionsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterByTicketEvent extends TransactionListEvent {
  final String? ticketZone;

  const FilterByTicketEvent({this.ticketZone});

  @override
  List<Object?> get props => [ticketZone];
}

class SelectTransactionEvent extends TransactionListEvent {
  final String transactionId;

  const SelectTransactionEvent(this.transactionId);

  @override
  List<Object?> get props => [transactionId];
}

class FilterTransactionsEvent extends TransactionListEvent {
  final DateTime? startDate;
  final DateTime? endDate;
  final TransactionType? type;
  final String? zone;

  const FilterTransactionsEvent({
    this.startDate,
    this.endDate,
    this.type,
    this.zone,
  });

  @override
  List<Object?> get props => [startDate, endDate, type, zone];
}

