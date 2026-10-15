import 'package:equatable/equatable.dart';

class OrderItem extends Equatable {
  final String id;
  final String name;
  final int quantity;
  final double price;
  final List<String> extras;
  final String notes;
  final bool isPaid;

  const OrderItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    this.extras = const [],
    this.notes = '',
    this.isPaid = false, 
  });

  double get totalPrice {
    double total = price * quantity;
    total += extras.length * quantity; 
    return total;
  }

  OrderItem copyWith({
    String? id,
    String? name,
    int? quantity,
    double? price,
    List<String>? extras,
    String? notes,
    bool? isPaid,
  }) {
    return OrderItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      extras: extras ?? this.extras,
      notes: notes ?? this.notes,
      isPaid: isPaid ?? this.isPaid,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'extras': extras,
      'notes': notes,
      'isPaid': isPaid,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: json['quantity'] as int,
      price: json['price'] as double,
      extras: (json['extras'] as List<dynamic>?)?.cast<String>() ?? [],
      notes: json['notes'] as String? ?? '',
      isPaid: json['isPaid'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [id, name, quantity, price, extras, notes, isPaid];
}