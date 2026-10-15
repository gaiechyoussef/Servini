class IngredientEntity {
  final String? id;
  final String? name;
  final double? grossQuantity;
  final double? netQuantity;
  final String? unit;
  final double? price;

  IngredientEntity({
    this.id,
    this.name,
    this.grossQuantity,
    this.netQuantity,
    this.unit,
    this.price,
  });

  factory IngredientEntity.fromJson(Map<String, dynamic> json) {
    return IngredientEntity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      grossQuantity: json['grossQuantity'] as double?,
      netQuantity: json['netQuantity'] as double?,
      unit: json['unit'] as String?,
      price: json['price'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'grossQuantity': grossQuantity,
      'netQuantity': netQuantity,
      'unit': unit,
      'price': price,
    };
  }
}

