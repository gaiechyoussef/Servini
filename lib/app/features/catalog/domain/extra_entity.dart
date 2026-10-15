class ExtraEntity {
  final String? id;
  final String? name;
  final String? description;
  final double? priceTaxed;
  final double? priceTax;
  final bool? enabled;
  bool? isActive; // Keep for backward compatibility, maps to enabled

  ExtraEntity({
    this.id,
    this.name,
    this.description,
    this.priceTaxed,
    this.priceTax,
    this.enabled,
    this.isActive,
  });

  factory ExtraEntity.fromJson(Map<String, dynamic> json) {
    return ExtraEntity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      priceTaxed: (json['priceTaxed'] as num?)?.toDouble(),
      priceTax: (json['priceTax'] as num?)?.toDouble(),
      enabled: json['enabled'] as bool?,
      isActive: json['enabled'] as bool?, // Map enabled to isActive
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'priceTaxed': priceTaxed,
      'priceTax': priceTax,
      'enabled': enabled ?? isActive,
    };
  }

  // Legacy getters for backward compatibility
  double? get priceTtc => priceTaxed;
  String? get tax => priceTax?.toString();
}
