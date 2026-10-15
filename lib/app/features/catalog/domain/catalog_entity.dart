class CatalogEntity {
  final String? catalogName;
  final bool? isActive;
  final String? id;
  final int? itemsCount;
  CatalogEntity({
    required this.catalogName,
    required this.isActive,
    required this.id,
    required this.itemsCount,
  });

  CatalogEntity copyWith({
    String? catalogName,
    bool? isActive,
    String? id,
    int? itemsCount,
  }) {
    return CatalogEntity(
      catalogName: catalogName ?? this.catalogName,
      isActive: isActive ?? this.isActive,
      id: id ?? this.id,
      itemsCount: itemsCount ?? this.itemsCount,
    );
  }

  factory CatalogEntity.fromJson(Map<String, dynamic> json) {
    return CatalogEntity(
      id: json['id'],
      catalogName: json['name'],
      isActive: json['enabled'],
      itemsCount: json['itemsCount'],
    );
  }
}
