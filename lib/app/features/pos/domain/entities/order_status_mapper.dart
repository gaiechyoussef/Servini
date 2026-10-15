import 'package:srp/app/features/pos/domain/entities/order.dart';

/// UI-specific order status enum for display purposes
enum UIOrderStatus {
  newOrders,
  accepted,
  beingPrepared,
  ready,
  paid,
  canceled,
}

/// Mapper utility to convert between domain OrderStatus and UI OrderStatus
class OrderStatusMapper {
  /// Convert domain OrderStatus to UI OrderStatus
  static UIOrderStatus toUI(OrderStatus domainStatus) {
    switch (domainStatus) {
      case OrderStatus.pending:
        return UIOrderStatus.newOrders;
      case OrderStatus.confirmed:
        return UIOrderStatus.accepted;
      case OrderStatus.preparing:
        return UIOrderStatus.beingPrepared;
      case OrderStatus.ready:
        return UIOrderStatus.ready;
      case OrderStatus.served:
        return UIOrderStatus.ready;
      case OrderStatus.paid:
        return UIOrderStatus.paid;
      case OrderStatus.cancelled:
        return UIOrderStatus.canceled;
    }
  }

  /// Convert UI OrderStatus to domain OrderStatus
  static OrderStatus toDomain(UIOrderStatus uiStatus) {
    switch (uiStatus) {
      case UIOrderStatus.newOrders:
        return OrderStatus.pending;
      case UIOrderStatus.accepted:
        return OrderStatus.confirmed;
      case UIOrderStatus.beingPrepared:
        return OrderStatus.preparing;
      case UIOrderStatus.ready:
        return OrderStatus.ready;
      case UIOrderStatus.paid:
        return OrderStatus.paid;
      case UIOrderStatus.canceled:
        return OrderStatus.cancelled;
    }
  }
}

