import 'package:equatable/equatable.dart';
import 'order_item.dart';

class PaymentSession extends Equatable {
  final String id;
  final String? tableNumber;
  final Map<String, OrderItem> orderItems;
  final PaymentType paymentType;
  final PaymentMethod paymentMethod;
  final SplitMode splitMode;
  final Map<String, bool> selectedPersons;
  final double discountAmount;
  final double tipAmount;
  final double taxAmount;
  final PaymentStatus status;
  final DateTime createdAt;
  final String? customerId;
  final String? offerId; 
  final Map<String, double> itemDiscounts; 
  final DiscountType? discountType;
  final String? orderType; // For quick order: "Dine In" or "Takeaway"

  const PaymentSession({
    required this.id,
    this.tableNumber,
    required this.orderItems,
    this.paymentType = PaymentType.cash,
    this.paymentMethod = PaymentMethod.all,
    this.splitMode = SplitMode.none,
    this.selectedPersons = const {},
    this.discountAmount = 0.0,
    this.tipAmount = 0.0,
    this.taxAmount = 0.0,
    this.status = PaymentStatus.pending,
    required this.createdAt,
    this.customerId,
    this.offerId,
    this.itemDiscounts = const {},
    this.discountType,
    this.orderType,
  });

  double get subtotal =>
      orderItems.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get totalDiscount {
    switch (discountType) {
      case DiscountType.amount:
        return discountAmount;
      case DiscountType.percentage:
        return subtotal * (discountAmount / 100);
      case DiscountType.onItem:
        return itemDiscounts.values
            .fold(0.0, (sum, discount) => sum + discount);
      case null:
        return 0.0;
    }
  }

  double get total => subtotal + tipAmount + taxAmount - totalDiscount;

  PaymentSession copyWith({
    String? id,
    String? tableNumber,
    Map<String, OrderItem>? orderItems,
    PaymentType? paymentType,
    PaymentMethod? paymentMethod,
    SplitMode? splitMode,
    Map<String, bool>? selectedPersons,
    double? discountAmount,
    double? tipAmount,
    double? taxAmount,
    PaymentStatus? status,
    DateTime? createdAt,
    String? customerId,
    String? offerId,
    Map<String, double>? itemDiscounts,
    DiscountType? discountType,
    String? orderType,
  }) {
    return PaymentSession(
      id: id ?? this.id,
      tableNumber: tableNumber ?? this.tableNumber,
      orderItems: orderItems ?? this.orderItems,
      paymentType: paymentType ?? this.paymentType,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      splitMode: splitMode ?? this.splitMode,
      selectedPersons: selectedPersons ?? this.selectedPersons,
      discountAmount: discountAmount ?? this.discountAmount,
      tipAmount: tipAmount ?? this.tipAmount,
      taxAmount: taxAmount ?? this.taxAmount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      customerId: customerId ?? this.customerId,
      offerId: offerId ?? this.offerId,
      itemDiscounts: itemDiscounts ?? this.itemDiscounts,
      discountType: discountType ?? this.discountType,
      orderType: orderType ?? this.orderType,
    );
  }

  @override
  List<Object?> get props => [
        id,
        tableNumber,
        orderItems,
        paymentType,
        paymentMethod,
        splitMode,
        selectedPersons,
        discountAmount,
        tipAmount,
        taxAmount,
        status,
        createdAt,
        customerId,
        offerId,
        itemDiscounts,
        discountType,
        orderType,
      ];
}

enum PaymentType { cash, tpe, offre, debiteur, bonAchat, pointsFidelite }

enum PaymentMethod { all, split }

enum SplitMode { none, perPerson, perArticle }

enum DiscountType { amount, percentage, onItem }

enum PaymentStatus { pending, processing, completed, failed, cancelled }
