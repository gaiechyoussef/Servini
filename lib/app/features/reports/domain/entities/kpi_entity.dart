import 'package:equatable/equatable.dart';

class KPIEntity extends Equatable {
  final String id;
  final String label;
  final double value;
  final double? percentageChange;
  final String? unit;
  final bool isPositiveChange;
  final String iconPath;

  const KPIEntity({
    required this.id,
    required this.label,
    required this.value,
    this.percentageChange,
    this.unit,
    this.isPositiveChange = true,
    required this.iconPath,
  });

  @override
  List<Object?> get props => [
        id,
        label,
        value,
        percentageChange,
        unit,
        isPositiveChange,
        iconPath,
      ];

  KPIEntity copyWith({
    String? id,
    String? label,
    double? value,
    double? percentageChange,
    String? unit,
    bool? isPositiveChange,
    String? iconPath,
  }) {
    return KPIEntity(
      id: id ?? this.id,
      label: label ?? this.label,
      value: value ?? this.value,
      percentageChange: percentageChange ?? this.percentageChange,
      unit: unit ?? this.unit,
      isPositiveChange: isPositiveChange ?? this.isPositiveChange,
      iconPath: iconPath ?? this.iconPath,
    );
  }
}

