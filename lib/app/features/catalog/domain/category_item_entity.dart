import 'package:srp/config/enums/catalog_entry_enum.dart';

class CategoryItem {
  bool? isActive;
  final String? itemName;
  final double? itemPrice;
  final String? itemChoices;
  final String? itemExtras;

  final String? sku;
  final String? choiceType;
  CategoryItem({
    required this.isActive,
    required this.itemName,
    required this.itemPrice,
    required this.itemChoices,
    required this.itemExtras,
    this.sku,
    this.choiceType,
  });
}

class TypeChoice {
  final String? name;
  final List<String>? choices;

  TypeChoice({
    this.name,
    this.choices,
  });

  factory TypeChoice.fromJson(Map<String, dynamic> json) {
    return TypeChoice(
      name: json['name'] as String?,
      choices: json['choices'] != null
          ? (json['choices'] as List<dynamic>)
              .map((e) => e.toString())
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'choices': choices,
    };
  }
}

class ExtraItem {
  final String? name;

  ExtraItem({
    this.name,
  });

  factory ExtraItem.fromJson(Map<String, dynamic> json) {
    return ExtraItem(
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}

class ChildItem {
  final String? name;
  final CatalogEntryEnum? type;

  ChildItem({
    this.name,
    this.type,
  });

  factory ChildItem.fromJson(Map<String, dynamic> json) {
    CatalogEntryEnum? parseType(String? typeString) {
      if (typeString == null) return null;
      try {
        return CatalogEntryEnum.values.firstWhere(
          (e) => e.name == typeString.toUpperCase(),
          orElse: () => CatalogEntryEnum.ITEM,
        );
      } catch (e) {
        return CatalogEntryEnum.ITEM;
      }
    }

    return ChildItem(
      name: json['name'] as String?,
      type: parseType(json['type'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type?.name,
    };
  }
}

class CategoryItemEntity {
  final String? id;
  final String? name;
  final String? description;
  final bool? enabled;
  final double? priceTaxed;
  final double? priceTax;
  final int? minIngredients;
  final int? maxIngredients;
  final String? sku;
  final String? image;
  final List<TypeChoice>? typeChoices;
  final List<ExtraItem>? extras;
  final CatalogEntryEnum? type;
  final List<ChildItem>? children;

  CategoryItemEntity({
    this.id,
    this.name,
    this.description,
    this.enabled,
    this.priceTaxed,
    this.priceTax,
    this.minIngredients,
    this.maxIngredients,
    this.sku,
    this.image,
    this.typeChoices,
    this.extras,
    this.type,
    this.children,
  });

  factory CategoryItemEntity.fromJson(Map<String, dynamic> json) {
    CatalogEntryEnum? parseType(String? typeString) {
      if (typeString == null) return null;
      try {
        return CatalogEntryEnum.values.firstWhere(
          (e) => e.name == typeString.toUpperCase(),
          orElse: () => CatalogEntryEnum.ITEM,
        );
      } catch (e) {
        return CatalogEntryEnum.ITEM;
      }
    }

    return CategoryItemEntity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      enabled: json['enabled'] as bool?,
      priceTaxed: (json['priceTaxed'] as num?)?.toDouble(),
      priceTax: (json['priceTax'] as num?)?.toDouble(),
      minIngredients: json['minIngredients'] as int?,
      maxIngredients: json['maxIngredients'] as int?,
      sku: json['sku'] as String?,
      image: json['image'] as String?,
      typeChoices: json['typeChoices'] != null
          ? (json['typeChoices'] as List<dynamic>)
              .map((e) => TypeChoice.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      extras: json['extras'] != null
          ? (json['extras'] as List<dynamic>)
              .map((e) => ExtraItem.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
      type: parseType(json['type'] as String?),
      children: json['children'] != null
          ? (json['children'] as List<dynamic>)
              .map((e) => ChildItem.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'enabled': enabled,
      'priceTaxed': priceTaxed,
      'priceTax': priceTax,
      'minIngredients': minIngredients,
      'maxIngredients': maxIngredients,
      'sku': sku,
      'image': image,
      'typeChoices': typeChoices?.map((e) => e.toJson()).toList(),
      'extras': extras?.map((e) => e.toJson()).toList(),
      'type': type?.name,
      'children': children?.map((e) => e.toJson()).toList(),
    };
  }
}
