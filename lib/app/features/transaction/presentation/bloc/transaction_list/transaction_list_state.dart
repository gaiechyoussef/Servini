import 'package:equatable/equatable.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';

abstract class TransactionListState extends Equatable {
  const TransactionListState();

  @override
  List<Object?> get props => [];
}

class TransactionListInitial extends TransactionListState {
  const TransactionListInitial();
}

class TransactionListLoading extends TransactionListState {
  const TransactionListLoading();
}

class TransactionListLoaded extends TransactionListState {
  final List<TransactionEntity> transactions;
  final List<TransactionEntity> filteredTransactions;
  final TransactionType? selectedType;
  final DateTime? startDate;
  final DateTime? endDate;
  final String searchQuery;
  final String? selectedTicketZone;
  final String? selectedTransactionId;

  const TransactionListLoaded({
    required this.transactions,
    required this.filteredTransactions,
    this.selectedType,
    this.startDate,
    this.endDate,
    this.searchQuery = '',
    this.selectedTicketZone,
    this.selectedTransactionId,
  });

  TransactionListLoaded copyWith({
    List<TransactionEntity>? transactions,
    List<TransactionEntity>? filteredTransactions,
    TransactionType? selectedType,
    DateTime? startDate,
    DateTime? endDate,
    String? searchQuery,
    String? selectedTicketZone,
    String? selectedTransactionId,
  }) {
    return TransactionListLoaded(
      transactions: transactions ?? this.transactions,
      filteredTransactions: filteredTransactions ?? this.filteredTransactions,
      selectedType: selectedType ?? this.selectedType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedTicketZone: selectedTicketZone ?? this.selectedTicketZone,
      selectedTransactionId: selectedTransactionId ?? this.selectedTransactionId,
    );
  }

  @override
  List<Object?> get props => [
        transactions,
        filteredTransactions,
        selectedType,
        startDate,
        endDate,
        searchQuery,
        selectedTicketZone,
        selectedTransactionId,
      ];
}

class TransactionListError extends TransactionListState {
  final String message;

  const TransactionListError(this.message);

  @override
  List<Object?> get props => [message];
}

