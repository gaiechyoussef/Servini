enum FoodCategory {
  pizza,
  tacos,
  burger,
  pasta,
}

class OrderEntity {
  final String id;
  final String tableName;
  final String orderType; // "Sur place", "Takeaway", etc.
  final String orderNumber;
  final String orderTime;
  final int totalItems;
  final int technicalSheetsAvailable;
  final List<OrderItemEntity> items;
  OrderStatus status;
  String timeElapsed; // "10 min", "12 min", etc.
  bool isTimerActive; // Whether this order's timer is currently running
  bool isTimerComplete; // Whether the timer has finished
  int preparationTimeMinutes; // Total preparation time in minutes
  final FoodCategory category; // Food category for advanced mode
  final bool isUrgent; // Whether this order is urgent
  final String? staffAvatar; // Staff member assigned to this order

  OrderEntity({
    required this.id,
    required this.tableName,
    required this.orderType,
    required this.orderNumber,
    required this.orderTime,
    required this.totalItems,
    required this.technicalSheetsAvailable,
    required this.items,
    required this.status,
    required this.timeElapsed,
    required this.category,
    this.isTimerActive = false,
    this.isTimerComplete = false,
    this.preparationTimeMinutes = 0,
    this.isUrgent = false,
    this.staffAvatar,
  });
}

class OrderItemEntity {
  final String id;
  final String name;
  final int quantity;
  bool isCompleted;
  final String preparationTime; // "0Min", "15Min", "30Min"
  final List<String> modifiers; // "Sauce Rouge", "Spicy", "Sans Épices"
  final bool hasInfo;
  final int
      preparationTimeMinutes; // Individual item preparation time in minutes
  bool isTimerComplete; // Whether this item's timer has finished

  OrderItemEntity({
    required this.id,
    required this.name,
    required this.quantity,
    required this.isCompleted,
    required this.preparationTime,
    required this.modifiers,
    required this.hasInfo,
    required this.preparationTimeMinutes,
    this.isTimerComplete = false,
  });
}

enum OrderStatus {
  ready, // Red background
  inProgress, // Orange background
  pending, // Teal/Green background
}

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.ready:
        return 'Prêt à servir';
      case OrderStatus.inProgress:
        return 'En cours';
      case OrderStatus.pending:
        return 'En attente';
    }
  }
}
