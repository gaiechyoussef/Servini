import 'package:equatable/equatable.dart';

class TaxEntity extends Equatable {
  final String name;
  final String rate;
  final bool isActive;

  const TaxEntity({
    required this.name,
    required this.rate,
    required this.isActive,
  });

  TaxEntity copyWith({
    String? name,
    String? rate,
    bool? isActive,
  }) {
    return TaxEntity(
      name: name ?? this.name,
      rate: rate ?? this.rate,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [name, rate, isActive];

  @override
  String toString() {
    return 'TaxEntity(name: $name, rate: $rate, isActive: $isActive)';
  }
}
