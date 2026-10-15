class CategoryEntity {
  final String? id;
  final String? name;
  final int? itemsCount;
  final bool? enabled;

  CategoryEntity({
    this.id,
    this.name,
    this.itemsCount,
    this.enabled,
  });

  // Factory constructor to create CategoryEntity from JSON
  factory CategoryEntity.fromJson(Map<String, dynamic> json) {
    return CategoryEntity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      itemsCount: json['itemsCount'] as int?,
      enabled: json['enabled'] as bool?,
    );
  }

  // Method to convert CategoryEntity to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'itemsCount': itemsCount,
      'enabled': enabled,
    };
  }

  // CopyWith method for immutability
  CategoryEntity copyWith({
    String? id,
    String? name,
    int? itemsCount,
    bool? enabled,
    String? categoryName,
    bool? isActive,
    String? createdAt,
    String? createdBy,
    String? currency,
    int? availableItemsNumber,
    String? categoryImage,
    String? creatorRole,
  }) {
    return CategoryEntity(
      id: id ?? this.id,
      name: name ?? categoryName ?? this.name,
      itemsCount: itemsCount ?? availableItemsNumber ?? this.itemsCount,
      enabled: enabled ?? isActive ?? this.enabled,
    );
  }

  @override
  String toString() {
    return 'CategoryEntity(name: $name, itemsCount: $itemsCount, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CategoryEntity &&
        other.id == id &&
        other.name == name &&
        other.itemsCount == itemsCount &&
        other.enabled == enabled;
  }

  @override
  int get hashCode {
    return id.hashCode ^ name.hashCode ^ itemsCount.hashCode ^ enabled.hashCode;
  }
}
