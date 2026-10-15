class TechnicalSheetEntity {
  final String? id;
  final String? name;
  final String? imageUrl;
  final String? categoryPath; // e.g., "Desserts | Desserts gourmands"
  final int? subRecipesCount;
  final int? ingredientsCount;
  final bool isCategory; // true if this is a category row (highlighted)

  TechnicalSheetEntity({
    this.id,
    this.name,
    this.imageUrl,
    this.categoryPath,
    this.subRecipesCount,
    this.ingredientsCount,
    this.isCategory = false,
  });

  factory TechnicalSheetEntity.fromJson(Map<String, dynamic> json) {
    return TechnicalSheetEntity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      imageUrl: json['imageUrl'] as String?,
      categoryPath: json['categoryPath'] as String?,
      subRecipesCount: json['subRecipesCount'] as int?,
      ingredientsCount: json['ingredientsCount'] as int?,
      isCategory: json['isCategory'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'categoryPath': categoryPath,
      'subRecipesCount': subRecipesCount,
      'ingredientsCount': ingredientsCount,
      'isCategory': isCategory,
    };
  }
}

