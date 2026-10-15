class POSItem {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;
  final List<String> extras;
  final String notes;
  final int quantity;
  
  const POSItem({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.extras = const [],
    this.notes = '',
    this.quantity = 1,
  });
  
  double get totalPrice => price * quantity;
  
  POSItem copyWith({
    String? id,
    String? name,
    double? price,
    String? imageUrl,
    List<String>? extras,
    String? notes,
    int? quantity,
  }) {
    return POSItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      extras: extras ?? this.extras,
      notes: notes ?? this.notes,
      quantity: quantity ?? this.quantity,
    );
  }
}