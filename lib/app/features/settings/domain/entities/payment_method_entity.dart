import 'package:srp/config/enums/payment_method_enum.dart';

class PaymentMethodEntity {
  final String name;
  final String icon;
  final bool isActive;
  final PaymentMethodEnum method;
  final bool isPending;
  final String? id;

  const PaymentMethodEntity({
    required this.name,
    required this.icon,
    required this.isActive,
    required this.method,
    this.isPending = false,
    required this.id,
  });

  PaymentMethodEntity copyWith({
    String? name,
    String? icon,
    bool? isActive,
    PaymentMethodEnum? method,
    bool? isPending,
    String? id,
  }) {
    return PaymentMethodEntity(
      name: name ?? this.name,
      icon: icon ?? this.icon,
      isActive: isActive ?? this.isActive,
      method: method ?? this.method,
      isPending: isPending ?? this.isPending,
      id: id ?? this.id,
    );
  }
}
