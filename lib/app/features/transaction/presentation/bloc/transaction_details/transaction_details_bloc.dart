import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_event.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_details/transaction_details_state.dart';

class TransactionDetailsBloc
    extends Bloc<TransactionDetailsEvent, TransactionDetailsState> {
  TransactionDetailsBloc() : super(const TransactionDetailsInitial()) {
    on<LoadTransactionDetailsEvent>(_onLoadTransactionDetails);
    on<PrintDuplicateEvent>(_onPrintDuplicate);
    on<GenerateInvoiceEvent>(_onGenerateInvoice);
  }

  void _onLoadTransactionDetails(
    LoadTransactionDetailsEvent event,
    Emitter<TransactionDetailsState> emit,
  ) {
    emit(const TransactionDetailsLoading());

    // Mock data - replace with actual API call
    final transaction = _generateMockTransaction(event.transactionId);
    final summary = _calculateSummary(transaction);

    emit(TransactionDetailsLoaded(
      transaction: transaction,
      summary: summary,
    ));
  }

  void _onPrintDuplicate(
    PrintDuplicateEvent event,
    Emitter<TransactionDetailsState> emit,
  ) {
    // Handle print duplicate action
    // This would typically trigger a print dialog or service
  }

  void _onGenerateInvoice(
    GenerateInvoiceEvent event,
    Emitter<TransactionDetailsState> emit,
  ) {
    // Handle generate invoice action
    // This would typically generate and download an invoice
  }

  TransactionEntity _generateMockTransaction(String transactionId) {
    return TransactionEntity(
      id: 'trans_1',
      transactionId: transactionId,
      date: DateTime(2025, 10, 27, 13, 10),
      serverName: 'Ines',
      tableName: null,
      type: TransactionType.takeAway,
      customerName: 'Amal Ben Youssef',
      paymentMethod: PaymentMethod.card,
      paymentStatus: PaymentStatus.paid,
      totalAmount: 42940.0,
      items: [
        TransactionItemEntity(
          id: 'item_1',
          name: 'Pizza Margherita',
          quantity: 2,
          unitPrice: 12000.0,
          vatPercentage: 7.0,
          totalLine: 24000.0,
        ),
        TransactionItemEntity(
          id: 'item_2',
          name: 'Coca-Cola 33cl',
          quantity: 1,
          unitPrice: 3000.0,
          vatPercentage: 7.0,
          totalLine: 3000.0,
        ),
        TransactionItemEntity(
          id: 'item_3',
          name: 'Salade César',
          quantity: 1,
          unitPrice: 15000.0,
          vatPercentage: 7.0,
          totalLine: 15000.0,
        ),
      ],
    );
  }

  TransactionSummaryEntity _calculateSummary(TransactionEntity transaction) {
    final basicPrice = transaction.items.fold<double>(
      0.0,
      (sum, item) => sum + (item.unitPrice * item.quantity),
    );
    final discount = 2000.0; // Mock discount
    final vat = transaction.items.fold<double>(
      0.0,
      (sum, item) => sum + (item.totalLine * item.vatPercentage / 100),
    );
    final totalExcludedVat = basicPrice - discount + vat;
    final totalIncludedVat = transaction.totalAmount;

    return TransactionSummaryEntity(
      basicPrice: basicPrice,
      discount: discount,
      vat: vat,
      totalExcludedVat: totalExcludedVat,
      totalIncludedVat: totalIncludedVat,
    );
  }
}

