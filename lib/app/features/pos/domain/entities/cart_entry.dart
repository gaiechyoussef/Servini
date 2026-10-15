import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';

/// Represents an entry in the shopping cart
class CartEntry {
  final MenuItem item;
  final int quantity;

  const CartEntry({
    required this.item,
    required this.quantity,
  });

  CartEntry copyWith({int? quantity}) {
    return CartEntry(
      item: item,
      quantity: quantity ?? this.quantity,
    );
  }
}

