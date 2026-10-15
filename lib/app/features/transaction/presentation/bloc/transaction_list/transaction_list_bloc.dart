import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_event.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_state.dart';

class TransactionListBloc
    extends Bloc<TransactionListEvent, TransactionListState> {
  TransactionListBloc() : super(const TransactionListInitial()) {
    on<LoadTransactionsEvent>(_onLoadTransactions);
    on<FilterByTypeEvent>(_onFilterByType);
    on<FilterByDateRangeEvent>(_onFilterByDateRange);
    on<SearchTransactionsEvent>(_onSearchTransactions);
    on<FilterByTicketEvent>(_onFilterByTicket);
    on<SelectTransactionEvent>(_onSelectTransaction);
    on<FilterTransactionsEvent>(_onFilterTransactions);
  }

  void _onLoadTransactions(
    LoadTransactionsEvent event,
    Emitter<TransactionListState> emit,
  ) {
    emit(const TransactionListLoading());

    // Mock data - replace with actual API call
    final transactions = _generateMockTransactions();

    emit(TransactionListLoaded(
      transactions: transactions,
      filteredTransactions: transactions,
    ));
  }

  void _onFilterByType(
    FilterByTypeEvent event,
    Emitter<TransactionListState> emit,
  ) {
    if (state is TransactionListLoaded) {
      final currentState = state as TransactionListLoaded;
      final filtered = _applyFilters(
        currentState.transactions,
        type: event.type,
        startDate: currentState.startDate,
        endDate: currentState.endDate,
        searchQuery: currentState.searchQuery,
        ticketZone: currentState.selectedTicketZone,
      );

      emit(currentState.copyWith(
        filteredTransactions: filtered,
        selectedType: event.type,
      ));
    }
  }

  void _onFilterByDateRange(
    FilterByDateRangeEvent event,
    Emitter<TransactionListState> emit,
  ) {
    if (state is TransactionListLoaded) {
      final currentState = state as TransactionListLoaded;
      final filtered = _applyFilters(
        currentState.transactions,
        type: currentState.selectedType,
        startDate: event.startDate,
        endDate: event.endDate,
        searchQuery: currentState.searchQuery,
        ticketZone: currentState.selectedTicketZone,
      );

      emit(currentState.copyWith(
        filteredTransactions: filtered,
        startDate: event.startDate,
        endDate: event.endDate,
      ));
    }
  }

  void _onSearchTransactions(
    SearchTransactionsEvent event,
    Emitter<TransactionListState> emit,
  ) {
    if (state is TransactionListLoaded) {
      final currentState = state as TransactionListLoaded;
      final filtered = _applyFilters(
        currentState.transactions,
        type: currentState.selectedType,
        startDate: currentState.startDate,
        endDate: currentState.endDate,
        searchQuery: event.query,
        ticketZone: currentState.selectedTicketZone,
      );

      emit(currentState.copyWith(
        filteredTransactions: filtered,
        searchQuery: event.query,
      ));
    }
  }

  void _onFilterByTicket(
    FilterByTicketEvent event,
    Emitter<TransactionListState> emit,
  ) {
    if (state is TransactionListLoaded) {
      final currentState = state as TransactionListLoaded;
      final filtered = _applyFilters(
        currentState.transactions,
        type: currentState.selectedType,
        startDate: currentState.startDate,
        endDate: currentState.endDate,
        searchQuery: currentState.searchQuery,
        ticketZone: event.ticketZone,
      );

      emit(currentState.copyWith(
        filteredTransactions: filtered,
        selectedTicketZone: event.ticketZone,
      ));
    }
  }

  void _onSelectTransaction(
    SelectTransactionEvent event,
    Emitter<TransactionListState> emit,
  ) {
    if (state is TransactionListLoaded) {
      final currentState = state as TransactionListLoaded;
      emit(currentState.copyWith(selectedTransactionId: event.transactionId));
    }
  }

  void _onFilterTransactions(
    FilterTransactionsEvent event,
    Emitter<TransactionListState> emit,
  ) {
    if (state is TransactionListLoaded) {
      final currentState = state as TransactionListLoaded;
      final filtered = _applyFilters(
        currentState.transactions,
        type: event.type,
        startDate: event.startDate,
        endDate: event.endDate,
        searchQuery: currentState.searchQuery,
        ticketZone: event.zone,
      );

      emit(currentState.copyWith(
        filteredTransactions: filtered,
        selectedType: event.type,
        startDate: event.startDate,
        endDate: event.endDate,
        selectedTicketZone: event.zone,
      ));
    }
  }

  List<TransactionEntity> _applyFilters(
    List<TransactionEntity> transactions, {
    TransactionType? type,
    DateTime? startDate,
    DateTime? endDate,
    String searchQuery = '',
    String? ticketZone,
  }) {
    var filtered = transactions;

    // Filter by type
    if (type != null) {
      filtered = filtered.where((t) => t.type == type).toList();
    }

    // Filter by date range
    if (startDate != null) {
      filtered = filtered
          .where((t) => t.date.isAfter(startDate.subtract(const Duration(days: 1))))
          .toList();
    }
    if (endDate != null) {
      filtered = filtered
          .where((t) => t.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((t) =>
              t.transactionId.toLowerCase().contains(searchQuery.toLowerCase()) ||
              (t.customerName?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false) ||
              t.serverName.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }

    // Filter by ticket zone (if implemented)
    if (ticketZone != null && ticketZone.isNotEmpty && ticketZone != 'All') {
      // This would need to be implemented based on actual data structure
    }

    return filtered;
  }

  List<TransactionEntity> _generateMockTransactions() {
    return List.generate(15, (index) {
      final types = [
        TransactionType.dineIn,
        TransactionType.takeAway,
        TransactionType.delivery,
        TransactionType.quickOrder,
      ];
      final type = types[index % types.length];

      return TransactionEntity(
        id: 'trans_$index',
        transactionId: 'T-202510329-POS1-TK-00-${(index + 1).toString().padLeft(3, '0')}',
        date: DateTime.now().subtract(Duration(hours: index)),
        serverName: 'Sami',
        tableName: type == TransactionType.dineIn ? 'Table ${index + 1}' : null,
        type: type,
        customerName: type == TransactionType.delivery || type == TransactionType.takeAway
            ? 'Customer ${index + 1}'
            : null,
        paymentMethod: PaymentMethod.cash,
        paymentStatus: PaymentStatus.paid,
        totalAmount: 85000.0,
        items: [
          TransactionItemEntity(
            id: 'item_${index}_1',
            name: 'Pizza Margherita',
            quantity: 2,
            unitPrice: 12000.0,
            vatPercentage: 7.0,
            totalLine: 24000.0,
          ),
          TransactionItemEntity(
            id: 'item_${index}_2',
            name: 'Coca-Cola 33cl',
            quantity: 1,
            unitPrice: 3000.0,
            vatPercentage: 7.0,
            totalLine: 3000.0,
          ),
        ],
      );
    });
  }
}

