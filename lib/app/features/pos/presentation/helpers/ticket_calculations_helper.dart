import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;

/// Helper class for ticket-related calculations and formatting
class TicketCalculationsHelper {
  /// Calculate total number of items across all orders
  static int calculateTotalItems(List<domain.Order> orders) {
    return orders.fold<int>(
      0,
      (previousValue, order) =>
          previousValue +
          order.items.fold<int>(
            0,
            (sum, item) => sum + item.quantity,
          ),
    );
  }

  /// Calculate subtotal across all orders
  static double calculateSubtotal(List<domain.Order> orders) {
    return orders.fold<double>(0, (sum, order) => sum + order.subtotal);
  }

  /// Calculate total tax across all orders
  static double calculateTax(List<domain.Order> orders) {
    return orders.fold<double>(0, (sum, order) => sum + order.tax);
  }

  /// Calculate total discount across all orders
  static double calculateDiscount(List<domain.Order> orders) {
    return orders.fold<double>(0, (sum, order) => sum + order.discount);
  }

  /// Calculate total amount across all orders
  static double calculateTotal(List<domain.Order> orders) {
    return orders.fold<double>(0, (sum, order) => sum + order.total);
  }

  /// Get status priority for sorting orders
  static int statusPriority(domain.OrderStatus status) {
    switch (status) {
      case domain.OrderStatus.confirmed:
        return 0;
      case domain.OrderStatus.preparing:
        return 1;
      case domain.OrderStatus.ready:
        return 2;
      case domain.OrderStatus.served:
        return 3;
      case domain.OrderStatus.paid:
        return 4;
      case domain.OrderStatus.cancelled:
        return 5;
      case domain.OrderStatus.pending:
        return -1;
    }
  }

  /// Format currency value
  static String formatCurrency(double value) =>
      value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1);

  /// Derive customer name from order ID
  static String deriveCustomerName(String orderId, {required int fallbackIndex}) {
    final match = RegExp(r'cust-([a-zA-Z0-9_-]+)').firstMatch(orderId);
    if (match != null) {
      final raw = match.group(1)!;
      return raw
          .split('-')
          .map(
            (segment) => segment.isEmpty
                ? ''
                : segment[0].toUpperCase() + segment.substring(1),
          )
          .join(' ');
    }

    const fallbackNames = [
      'Ahmed',
      'Mariam A.',
      'Karim',
      'Salma',
      'Ameni',
      'Lina',
      'Adam',
      'Youssef',
    ];
    return fallbackNames[fallbackIndex % fallbackNames.length];
  }

  /// Build receipt identifier from table number and timestamp
  static String buildReceiptIdentifier(String tableNumber, DateTime timestamp) {
    final datePart = timestamp.toString().substring(5, 7) + timestamp.toString().substring(8, 10);
    final timePart = timestamp.toString().substring(11, 13) + timestamp.toString().substring(14, 16);
    return '#T$tableNumber-$datePart$timePart';
  }

  /// Build quick order ticket number based on order type
  /// Format: T-YYYYMMDD-POS1(terminal)-DI-T00-001 for DINE-IN
  /// Format: T-YYYYMMDD-POS1-TK-00-001 for TAKEAWAY
  static String buildQuickOrderTicketNumber(String orderType, DateTime timestamp, {String terminal = 'POS1', String? terminalName, int sequenceNumber = 1}) {
    final year = timestamp.year.toString();
    final month = timestamp.month.toString().padLeft(2, '0');
    final day = timestamp.day.toString().padLeft(2, '0');
    final datePart = '$year$month$day';
    
    String orderTypeCode;
    String terminalPart;
    if (orderType.toLowerCase() == 'dine in') {
      orderTypeCode = 'DI';
      // For DINE-IN: POS1(terminal)
      terminalPart = terminalName != null ? '$terminal($terminalName)' : terminal;
    } else if (orderType.toLowerCase() == 'takeaway') {
      orderTypeCode = 'TK';
      // For TAKEAWAY: POS1
      terminalPart = terminal;
    } else {
      orderTypeCode = 'DI'; // Default to DINE-IN
      terminalPart = terminalName != null ? '$terminal($terminalName)' : terminal;
    }
    
    final sequence = sequenceNumber.toString().padLeft(3, '0');
    return 'T-$datePart-$terminalPart-$orderTypeCode-T00-$sequence';
  }

  /// Build refund ticket number
  /// Format: RET-YYYYMMDD-POS1-DI-T{TableNumber}-001
  static String buildRefundTicketNumber(String tableNumber, DateTime timestamp, {String terminal = 'POS1', int sequenceNumber = 1}) {
    final year = timestamp.year.toString();
    final month = timestamp.month.toString().padLeft(2, '0');
    final day = timestamp.day.toString().padLeft(2, '0');
    final datePart = '$year$month$day';
    
    // Extract table number (remove leading zeros if any, or format as T{number})
    final tableNum = tableNumber.replaceAll(RegExp(r'^T?0*'), '').padLeft(2, '0');
    
    final sequence = sequenceNumber.toString().padLeft(3, '0');
    return 'RET-$datePart-$terminal-DI-T$tableNum-$sequence';
  }
}

