import 'package:equatable/equatable.dart';

enum TransactionType {
  dineIn,
  takeAway,
  delivery,
  quickOrder,
  cancellation,
}

enum PaymentMethod {
  cash,
  card,
  online,
}

enum PaymentStatus {
  paid,
  pending,
  cancelled,
}

class TransactionEntity extends Equatable {
  final String id;
  final String transactionId;
  final DateTime date;
  final String serverName;
  final String? tableName;
  final TransactionType type;
  final String? customerName;
  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;
  final double totalAmount;
  final List<TransactionItemEntity> items;

  const TransactionEntity({
    required this.id,
    required this.transactionId,
    required this.date,
    required this.serverName,
    this.tableName,
    required this.type,
    this.customerName,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.totalAmount,
    required this.items,
  });

  @override
  List<Object?> get props => [
        id,
        transactionId,
        date,
        serverName,
        tableName,
        type,
        customerName,
        paymentMethod,
        paymentStatus,
        totalAmount,
        items,
      ];
}

class TransactionItemEntity extends Equatable {
  final String id;
  final String name;
  final String? imageUrl;
  final int quantity;
  final double unitPrice;
  final double vatPercentage;
  final double totalLine;

  const TransactionItemEntity({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.quantity,
    required this.unitPrice,
    required this.vatPercentage,
    required this.totalLine,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        imageUrl,
        quantity,
        unitPrice,
        vatPercentage,
        totalLine,
      ];
}

class TransactionSummaryEntity extends Equatable {
  final double basicPrice;
  final double discount;
  final double vat;
  final double totalExcludedVat;
  final double totalIncludedVat;

  const TransactionSummaryEntity({
    required this.basicPrice,
    required this.discount,
    required this.vat,
    required this.totalExcludedVat,
    required this.totalIncludedVat,
  });

  @override
  List<Object?> get props => [
        basicPrice,
        discount,
        vat,
        totalExcludedVat,
        totalIncludedVat,
      ];
}

