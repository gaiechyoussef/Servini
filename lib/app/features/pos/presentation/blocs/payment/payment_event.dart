import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object?> get props => [];
}

class InitializePaymentSession extends PaymentEvent {
  final String? tableNumber;
  final Map<String, OrderItem> orderItems;
  final bool isRefundMode;
  final List<OrderItem>? refundItems;
  final String? refundReason;

  const InitializePaymentSession({
    this.tableNumber,
    required this.orderItems,
    this.isRefundMode = false,
    this.refundItems,
    this.refundReason,
  });

  @override
  List<Object?> get props => [tableNumber, orderItems, isRefundMode, refundItems, refundReason];
}

class SelectPaymentType extends PaymentEvent {
  final PaymentType paymentType;

  const SelectPaymentType(this.paymentType);

  @override
  List<Object?> get props => [paymentType];
}

class SelectPaymentMethod extends PaymentEvent {
  final PaymentMethod paymentMethod;

  const SelectPaymentMethod(this.paymentMethod);

  @override
  List<Object?> get props => [paymentMethod];
}

class SelectSplitMode extends PaymentEvent {
  final SplitMode splitMode;

  const SelectSplitMode(this.splitMode);

  @override
  List<Object?> get props => [splitMode];
}

class UpdatePersonSelection extends PaymentEvent {
  final Map<String, bool> selectedPersons;

  const UpdatePersonSelection(this.selectedPersons);

  @override
  List<Object?> get props => [selectedPersons];
}

class AddTip extends PaymentEvent {
  final double tipAmount;

  const AddTip(this.tipAmount);

  @override
  List<Object?> get props => [tipAmount];
}

class AddDiscount extends PaymentEvent {
  final DiscountType discountType;
  final double discountAmount;
  final Map<String, double>? itemDiscounts;

  const AddDiscount({
    required this.discountType,
    required this.discountAmount,
    this.itemDiscounts,
  });

  @override
  List<Object?> get props => [discountType, discountAmount, itemDiscounts];
}

class SelectCustomer extends PaymentEvent {
  final String customerId;

  const SelectCustomer(this.customerId);

  @override
  List<Object?> get props => [customerId];
}

class SelectOffer extends PaymentEvent {
  final String offerId;

  const SelectOffer(this.offerId);

  @override
  List<Object?> get props => [offerId];
}

class SetOrderType extends PaymentEvent {
  final String orderType;

  const SetOrderType(this.orderType);

  @override
  List<Object?> get props => [orderType];
}

class ProcessPayment extends PaymentEvent {
  const ProcessPayment();
}

class CancelPayment extends PaymentEvent {
  const CancelPayment();
}

class ResetPaymentSession extends PaymentEvent {
  const ResetPaymentSession();
}