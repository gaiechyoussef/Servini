import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';

abstract class POSManagerEvent extends Equatable {
  const POSManagerEvent();

  @override
  List<Object?> get props => [];
}

class InitializePOS extends POSManagerEvent {
  const InitializePOS();
}

class ChangeMode extends POSManagerEvent {
  final String mode;

  const ChangeMode(this.mode);

  @override
  List<Object?> get props => [mode];
}

class SelectTableForOrder extends POSManagerEvent {
  final String tableNumber;

  const SelectTableForOrder(this.tableNumber);

  @override
  List<Object?> get props => [tableNumber];
}

class InitializePaymentFlow extends POSManagerEvent {
  final String? tableNumber;
  final Map<String, OrderItem> orderItems;
  final bool isRefundMode;
  final List<OrderItem>? refundItems;
  final String? refundReason;

  const InitializePaymentFlow({
    this.tableNumber,
    required this.orderItems,
    this.isRefundMode = false,
    this.refundItems,
    this.refundReason,
  });

  @override
  List<Object?> get props =>
      [tableNumber, orderItems, isRefundMode, refundItems, refundReason];
}

class CompletePayment extends POSManagerEvent {
  const CompletePayment();
}

class CompleteOrder extends POSManagerEvent {
  final String? tableNumber;
  final Map<String, OrderItem> items;

  const CompleteOrder({
    this.tableNumber,
    required this.items,
  });

  @override
  List<Object?> get props => [tableNumber, items];
}

class CancelOrderFlow extends POSManagerEvent {
  const CancelOrderFlow();
}

class NavigateToBalance extends POSManagerEvent {
  const NavigateToBalance();
}

class SelectQuickAction extends POSManagerEvent {
  final String action;

  const SelectQuickAction(this.action);

  @override
  List<Object?> get props => [action];
}

class ClearQuickAction extends POSManagerEvent {
  const ClearQuickAction();
}

class NavigateToSelectedTableScreen extends POSManagerEvent {
  const NavigateToSelectedTableScreen();
}

class NavigateToTableOverview extends POSManagerEvent {
  const NavigateToTableOverview();
}

class ChangeSelectedTableScreenPage extends POSManagerEvent {
  final int index;

  const ChangeSelectedTableScreenPage(this.index);

  @override
  List<Object?> get props => [index];
}
