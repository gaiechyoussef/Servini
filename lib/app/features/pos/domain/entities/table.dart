import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';

class PosTable extends Equatable {
  final String id;
  final String number;
  final TableStatus status;
  final int? guestCount;
  final DateTime? occupiedAt;
  final List<Order> orders;
  final bool hasAssistRequest;
  final double? duration;
  final int? orderCount;
  final double? total;
  final String? zone;

  const PosTable({
    required this.id,
    required this.number,
    required this.status,
    this.guestCount,
    this.occupiedAt,
    this.orders = const [],
    this.hasAssistRequest = false,
    this.duration,
    this.orderCount,
    this.total,
    this.zone,
  });

  PosTable copyWith({
    String? id,
    String? number,
    TableStatus? status,
    int? guestCount,
    DateTime? occupiedAt,
    List<Order>? orders,
    bool? hasAssistRequest,
    double? duration,
    int? orderCount,
    double? total,
    String? zone,
  }) {
    return PosTable(
      id: id ?? this.id,
      number: number ?? this.number,
      status: status ?? this.status,
      guestCount: guestCount ?? this.guestCount,
      occupiedAt: occupiedAt ?? this.occupiedAt,
      orders: orders ?? this.orders,
      hasAssistRequest: hasAssistRequest ?? this.hasAssistRequest,
      duration: duration ?? this.duration,
      orderCount: orderCount ?? this.orderCount,
      total: total ?? this.total,
      zone: zone ?? this.zone,
    );
  }

  List<Order> get unpaidOrders => orders.where((o) => o.status != OrderStatus.paid).toList();
  List<Order> get paidOrders => orders.where((o) => o.status == OrderStatus.paid).toList();
  bool get hasUnpaidOrders => orders.any((o) => o.status != OrderStatus.paid);
  bool get hasPaidOrders => orders.any((o) => o.status == OrderStatus.paid);

  @override
  List<Object?> get props => [
        id,
        number,
        status,
        guestCount,
        occupiedAt,
        orders,
        hasAssistRequest,
        duration,
        orderCount,
        total,
        zone,
      ];
}

enum TableStatus {
  empty,
  occupied,
  reserved,
  ready,
  newOrder,
  paid,
  served,
  needsAttention,
}