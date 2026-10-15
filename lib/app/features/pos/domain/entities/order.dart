import 'package:srp/app/features/pos/domain/entities/pos_item.dart';

class Order {
  final String id;
  final String? tableNumber;
  final List<POSItem> items;
  final double subtotal;
  final double discount;
  final double tip;
  final double tax;
  final double total;
  final OrderStatus status;
  final DateTime createdAt;
  final String? notes;
  
  const Order({
    required this.id,
    this.tableNumber,
    required this.items,
    required this.subtotal,
    this.discount = 0.0,
    this.tip = 0.0,
    this.tax = 0.0,
    required this.total,
    this.status = OrderStatus.pending,
    required this.createdAt,
    this.notes,
  });
}

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  served,
  paid,
  cancelled,
}